public with sharing class LeadConvertTriggerHandler {
    public static void handleAfterUpdate(List<Lead> newLeads, Map<Id, Lead> oldLeadMap) {
        if (newLeads == null || newLeads.isEmpty() || oldLeadMap == null) {
            return;
        }

        List<Lead> justConvertedLeads = new List<Lead>();
        Set<Id> ownerIds = new Set<Id>();

        for (Lead updatedLead : newLeads) {
            Lead oldLead = oldLeadMap.get(updatedLead.Id);
            if (oldLead == null) {
                continue;
            }

            if (updatedLead.IsConverted && !oldLead.IsConverted) {
                justConvertedLeads.add(updatedLead);
                if (updatedLead.OwnerId != null) {
                    ownerIds.add(updatedLead.OwnerId);
                }
            }
        }

        if (justConvertedLeads.isEmpty()) {
            return;
        }

        Set<Id> validUserOwnerIds = new Set<Id>();
        if (!ownerIds.isEmpty()) {
            for (User owner : [
                SELECT Id
                FROM User
                WHERE Id IN :ownerIds
            ]) {
                validUserOwnerIds.add(owner.Id);
            }
        }

        List<Task> tasksToInsert = new List<Task>();
        Date dueDate = Date.today().addDays(3);
        for (Lead convertedLead : justConvertedLeads) {
            if (!validUserOwnerIds.contains(convertedLead.OwnerId)) {
                continue;
            }

            Task followUpTask = new Task(
                OwnerId = convertedLead.OwnerId,
                Subject = 'Follow up with new contact',
                Priority = 'High',
                Status = 'Not Started',
                ActivityDate = dueDate
            );

            if (convertedLead.ConvertedContactId != null) {
                followUpTask.WhoId = convertedLead.ConvertedContactId;
            }

            tasksToInsert.add(followUpTask);
        }

        if (!tasksToInsert.isEmpty()) {
            insert tasksToInsert;
        }
    }
}