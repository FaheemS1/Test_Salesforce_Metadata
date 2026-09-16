trigger LeadConvertTrigger on Lead (after update) {
    LeadConvertTriggerHandler.handleAfterUpdate(Trigger.new, Trigger.oldMap);
}