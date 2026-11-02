trigger CRM_OpportunityStageTrigger on Opportunity (before insert, before update) {
    CRM_StageTrackingHandler.applyToOpportunities(Trigger.new, Trigger.oldMap);
}
