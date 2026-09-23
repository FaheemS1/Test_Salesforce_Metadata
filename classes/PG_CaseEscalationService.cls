public with sharing class PG_CaseEscalationService {
    public static void escalateHighPriorityCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Collect Case IDs to re-query for fields with FLS enforcement
        Set<Id> caseIds = new Set<Id>();
        for (Case c : cases) {
            if (c != null && c.Id != null) {
                caseIds.add(c.Id);
            }
        }
        if (caseIds.isEmpty()) {
            return;
        }
        // Re-query Cases with required fields and FLS/CRUD enforced
        List<Case> queriedCases = [SELECT Id, Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Id IN :caseIds WITH USER_MODE];
        List<Case> casesToUpdate = new List<Case>();
        for (Case c : queriedCases) {
            if (c.Priority == 'High') {
                c.PG_EscalationFlag__c = true;
                c.PG_SLADeadline__c = System.now().addHours(4);
                casesToUpdate.add(c);
            }
        }
        if (!casesToUpdate.isEmpty()) {
            // Enforce FLS on update
            SObjectAccessDecision accessDecision = Security.stripInaccessible(AccessType.UPDATABLE, casesToUpdate);
            List<Case> updatableCases = (List<Case>)accessDecision.getRecords();
            if (!updatableCases.isEmpty()) {
                Database.update(updatableCases, AccessLevel.USER_MODE);
            }
        }
    }
}
