/**
 * Trigger handler for PeelGuard Case automation.
 */
public with sharing class PG_CaseTriggerHandler {
    public static void beforeInsert(List<Case> newCases) {
        PG_CaseService.applyUrgentSubject(newCases);
        stampWebIntake(newCases, null);
    }

    public static void beforeUpdate(List<Case> newCases, Map<Id, Case> oldMap) {
        PG_CaseService.applyUrgentSubject(newCases);
        stampWebIntake(newCases, oldMap);
    }

    /**
     * Adds a one-time intake stamp when Origin is Web.
     */
    private static void stampWebIntake(List<Case> newCases, Map<Id, Case> oldMap) {
        for (Case c : newCases) {
            if (c.Origin != 'Web') {
                continue;
            }

            Boolean originChangedToWeb =
                oldMap == null ||
                (oldMap.containsKey(c.Id) && oldMap.get(c.Id).Origin != 'Web');

            if (!originChangedToWeb) {
                continue;
            }

            String stamp = 'PG intake channel: Web';
            if (String.isBlank(c.Description)) {
                c.Description = stamp;
            } else if (!c.Description.contains(stamp)) {
                c.Description = c.Description + '\n' + stamp;
            }
        }
    }
}
