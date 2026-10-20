public with sharing class PG_CaseEscalationService {
    public static void escalateHighPriorityCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Collect Ids of incoming Cases for efficient querying
        Set<Id> caseIds = new Set<Id>();
        for (Case c : cases) {
            if (c.Id != null) {
                caseIds.add(c.Id);
            }
        }
        if (caseIds.isEmpty()) {
            return;
        }
        // Query only Id, Priority, PG_EscalationFlag__c, and PG_SLADeadline__c, enforcing FLS and user-mode SOQL
        List<Case> existingCases = [SELECT Id, Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Id IN :caseIds WITH USER_MODE];
        List<Case> casesToUpdate = new List<Case>();
        for (Case rec : existingCases) {
            if (rec.Priority == 'High') {
                rec.PG_EscalationFlag__c = true;
                rec.PG_SLADeadline__c = System.now().addHours(4);
                casesToUpdate.add(rec);
            }
        }
        if (!casesToUpdate.isEmpty()) {
            // Enforce FLS for update with AccessType.UPDATABLE
            List<Case> updatable = (List<Case>) Security.stripInaccessible(AccessType.UPDATABLE, casesToUpdate).getRecords();
            if (!updatable.isEmpty()) {
                Database.update(updatable, AccessLevel.USER_MODE);
            }
        }
    }
}
