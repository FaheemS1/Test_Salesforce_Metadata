/**
 * PeelGuard Case helpers for priority tagging and escalation.
 */
public with sharing class PG_CaseService {
    public static final String URGENT_PREFIX = '[PG-URGENT] ';

    /**
     * Returns true when the Case should be treated as urgent.
     */
    public static Boolean isUrgent(Case c) {
        return c != null && c.Priority == 'High';
    }

    /**
     * Applies the PeelGuard urgent subject prefix when Priority is High.
     */
    public static void applyUrgentSubject(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }

        for (Case c : cases) {
            if (!isUrgent(c)) {
                continue;
            }
            if (String.isBlank(c.Subject)) {
                c.Subject = URGENT_PREFIX.trim();
            } else if (!c.Subject.startsWith(URGENT_PREFIX)) {
                c.Subject = URGENT_PREFIX + c.Subject;
            }
        }
    }

    /**
     * Escalates a Case to High priority and stamps Description.
     */
    public static Case escalateCase(Id caseId, String reason) {
        if (caseId == null) {
            throw new AuraHandledException('Case Id is required.');
        }

        Case c = [
            SELECT Id, Priority, Subject, Description
            FROM Case
            WHERE Id = :caseId
            LIMIT 1
        ];

        c.Priority = 'High';
        String stamp = 'Escalated: ' + (String.isBlank(reason) ? 'No reason provided' : reason);
        c.Description = String.isBlank(c.Description)
            ? stamp
            : c.Description + '\n' + stamp;

        applyUrgentSubject(new List<Case>{ c });
        update c;
        return c;
    }

    /**
     * Returns open High-priority Cases for the given Origin filter.
     */
    public static List<Case> getOpenUrgentCases(String originFilter) {
        String soql =
            'SELECT Id, Subject, Priority, Status, Origin ' +
            'FROM Case ' +
            'WHERE Priority = \'High\' AND IsClosed = false';

        if (String.isNotBlank(originFilter)) {
            soql += ' AND Origin = :originFilter';
        }

        soql += ' ORDER BY CreatedDate DESC LIMIT 50';
        return Database.query(soql);
    }
}
