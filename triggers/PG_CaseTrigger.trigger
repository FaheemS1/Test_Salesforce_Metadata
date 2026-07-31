trigger PG_CaseTrigger on Case (before insert, before update) {
    if (Trigger.isBefore) {
        if (Trigger.isInsert) {
            PG_CaseTriggerHandler.beforeInsert(Trigger.new);
        } else if (Trigger.isUpdate) {
            PG_CaseTriggerHandler.beforeUpdate(Trigger.new, Trigger.oldMap);
        }
    }
}
