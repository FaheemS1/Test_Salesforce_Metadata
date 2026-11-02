public with sharing class CRM_StageTrackingHandler {
    private static final String STAGE_CLOSED_WON = 'Closed Won';
    private static final String STAGE_CLOSED_LOST = 'Closed Lost';
    private static final String STATUS_OPEN = 'Open';
    private static final String STATUS_WON = 'Won';
    private static final String STATUS_LOST = 'Lost';
    private static final String STATUS_CONVERTED = 'Converted';

    public static void applyToOpportunities(List<Opportunity> newList, Map<Id, Opportunity> oldMap) {
        if (newList == null || newList.isEmpty()) {
            return;
        }

        Datetime enteredAt = System.now();
        for (Opportunity newRec : newList) {
            Opportunity oldRec = oldMap == null ? null : oldMap.get(newRec.Id);
            if (!opportunityStageChanged(newRec, oldRec)) {
                continue;
            }

            newRec.Stage_Entered_Date__c = enteredAt;
            newRec.Deal_Status__c = dealStatusForStage(newRec.StageName);
        }
    }

    public static void applyToLeads(List<Lead> newList, Map<Id, Lead> oldMap) {
        if (newList == null || newList.isEmpty()) {
            return;
        }

        Datetime enteredAt = System.now();
        for (Lead newRec : newList) {
            Lead oldRec = oldMap == null ? null : oldMap.get(newRec.Id);
            if (!leadStageChanged(newRec, oldRec)) {
                continue;
            }

            newRec.Stage_Entered_Date__c = enteredAt;
            newRec.Deal_Status__c = newRec.IsConverted ? STATUS_CONVERTED : STATUS_OPEN;
        }
    }

    private static Boolean opportunityStageChanged(Opportunity newRec, Opportunity oldRec) {
        if (newRec == null) {
            return false;
        }
        if (oldRec == null) {
            return true;
        }
        return oldRec.StageName != newRec.StageName;
    }

    private static Boolean leadStageChanged(Lead newRec, Lead oldRec) {
        if (newRec == null) {
            return false;
        }
        if (oldRec == null) {
            return true;
        }
        if (oldRec.Status != newRec.Status) {
            return true;
        }
        return !oldRec.IsConverted && newRec.IsConverted;
    }

    private static String dealStatusForStage(String stageName) {
        if (stageName == STAGE_CLOSED_WON) {
            return STATUS_WON;
        }
        if (stageName == STAGE_CLOSED_LOST) {
            return STATUS_LOST;
        }
        return STATUS_OPEN;
    }
}
