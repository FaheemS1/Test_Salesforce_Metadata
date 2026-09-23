public with sharing class PG_CaseEscalationService {
    public static void escalateHighPriorityCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Filter input cases for High priority and open (IsClosed == false)
        List<Case> highPriorityCasesToUpdate = new List<Case>();
        for (Case c : cases) {
            if (c != null && c.Priority == 'High' && c.IsClosed == false) {
                // Prepare updated Case
                Case updatedCase = new Case(
                    Id = c.Id,
                    Status = 'Escalated',
                    Description = 
                        (c.Description == null ? '' : c.Description + ' ')
                        + 'Escalated by PG_CaseEscalationService'
                );
                highPriorityCasesToUpdate.add(updatedCase);
            }
        }
        if (!highPriorityCasesToUpdate.isEmpty()) {
            // Enforce FLS/CRUD on update
            // Use AccessLevel.USER_MODE (requires apiVersion 57.0+) and WITH USER_MODE on SOQL (requires apiVersion 57.0+)
            Database.update(highPriorityCasesToUpdate, AccessLevel.USER_MODE);
        }
    }
}
