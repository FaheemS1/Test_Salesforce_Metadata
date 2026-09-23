public with sharing class PG_CaseEscalationService {
    /**
     * Processes Cases in bulk: For each open Case (IsClosed = false) with Priority 'High',
     * sets Status to 'Escalated' and appends escalation note to Description.
     * Only uses Id, Priority, Status, Description, IsClosed fields.
     * Performs a single bulk update using CRUD/FLS enforcement: SOQL WITH USER_MODE, DML AccessLevel.USER_MODE.
     */
    public static void escalateHighPriorityCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Filter input for high-priority, open Cases with valid Id
        Set<Id> candidateCaseIds = new Set<Id>();
        for (Case c : cases) {
            if (c != null
                    && c.Priority == 'High'
                    && c.IsClosed == false
                    && c.Id != null) {
                candidateCaseIds.add(c.Id);
            }
        }
        if (candidateCaseIds.isEmpty()) {
            return;
        }
        // Query matching Cases enforcing FLS/CRUD
        List<Case> casesToUpdate = [SELECT Id, Status, Description FROM Case WHERE Id IN :candidateCaseIds WITH USER_MODE];
        for (Case c : casesToUpdate) {
            // Set Status and append escalation note to Description
            c.Status = 'Escalated';
            if (String.isBlank(c.Description)) {
                c.Description = 'Escalated by PG_CaseEscalationService';
            } else {
                c.Description += '\nEscalated by PG_CaseEscalationService';
            }
        }
        // Bulk DML with AccessLevel.USER_MODE
        if (!casesToUpdate.isEmpty()) {
            try {
                Database.update(casesToUpdate, Database.AccessLevel.USER_MODE);
            } catch (Exception ex) {
                // GAP: exception handling — implementation was not supplied; error will propagate
                // Exception is not swallowed as per requirements
                throw ex;
            }
        }
    }
}
