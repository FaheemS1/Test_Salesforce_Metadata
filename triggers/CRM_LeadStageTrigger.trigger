trigger CRM_LeadStageTrigger on Lead (before insert, before update) {
    CRM_StageTrackingHandler.applyToLeads(Trigger.new, Trigger.oldMap);
}
