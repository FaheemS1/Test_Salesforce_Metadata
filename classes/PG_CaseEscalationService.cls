public with sharing class PG_CaseEscalationService {
    public static void escalateHighPriorityCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Enforce FLS for read
        List<Case> accessibleCases = (List<Case>) Security.stripInaccessible(AccessType.READABLE, cases);
        List<Case> casesToUpdate = new List<Case>();
        for (Case c : accessibleCases) {
            // Only process non-closed High-priority Cases
            if (c.Priority == 'High' && c.IsClosed == false) {
                // Enforce FLS for update on each changed field
                Boolean statusUpdateOk = Schema.sObjectType.Case.fields.Status.isUpdateable();
                Boolean descUpdateOk = Schema.sObjectType.Case.fields.Description.isUpdateable();
                Case updateCase = new Case(Id = c.Id);
                if (statusUpdateOk) {
                    updateCase.Status = 'Escalated';
                }
                if (descUpdateOk) {
                    String note = 'Escalated by PG_CaseEscalationService';
                    if (String.isNotBlank(c.Description) && !c.Description.endsWith(note)) {
                        updateCase.Description = c.Description + '\n' + note;
                    } else if (String.isBlank(c.Description)) {
                        updateCase.Description = note;
                    } else {
                        updateCase.Description = c.Description;
                    }
                }
                casesToUpdate.add(updateCase);
            }
        }
        if (!casesToUpdate.isEmpty()) {
            try {
                // Enforce FLS for update
                List<Case> updateableCases = (List<Case>) Security.stripInaccessible(AccessType.UPDATABLE, casesToUpdate);
                // Single bulk DML operation, no DML in loops
                update updateableCases;
            } catch (Exception e) {
                // GAP: exception handling — must not be swallowed; implementation is not supplied in requirement. Rethrowing.
                throw e;
            }
        }
    }
}
