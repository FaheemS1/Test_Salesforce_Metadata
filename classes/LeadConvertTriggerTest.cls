@IsTest
private class LeadConvertTriggerTest {
    private static String getConvertedStatusLabel() {
        for (LeadStatus statusRec : [
            SELECT MasterLabel
            FROM LeadStatus
            WHERE IsConverted = true
            LIMIT 1
        ]) {
            return statusRec.MasterLabel;
        }

        System.assert(false, 'No converted LeadStatus is configured in this org.');
        return null;
    }

    @IsTest
    static void testCreatesFollowUpTaskOnBulkLeadConversion() {
        List<Lead> leadsToInsert = new List<Lead>();
        for (Integer i = 0; i < 5; i++) {
            leadsToInsert.add(new Lead(
                LastName = 'Bulk Lead ' + i,
                Company = 'Acme ' + i,
                Email = 'bulk' + i + '@example.com'
            ));
        }
        insert leadsToInsert;

        String convertedStatus = getConvertedStatusLabel();
        List<Database.LeadConvert> leadConverts = new List<Database.LeadConvert>();
        for (Lead leadRec : leadsToInsert) {
            Database.LeadConvert lc = new Database.LeadConvert();
            lc.setLeadId(leadRec.Id);
            lc.setConvertedStatus(convertedStatus);
            lc.setDoNotCreateOpportunity(true);
            leadConverts.add(lc);
        }

        Test.startTest();
        List<Database.LeadConvertResult> results = Database.convertLead(leadConverts, false);
        Test.stopTest();

        for (Database.LeadConvertResult result : results) {
            System.assert(result.isSuccess(), 'Lead conversion should succeed.');
        }

        Set<Id> contactIds = new Set<Id>();
        for (Database.LeadConvertResult result : results) {
            contactIds.add(result.getContactId());
        }

        List<Task> followUpTasks = [
            SELECT Id, Subject, Priority, ActivityDate, OwnerId, WhoId
            FROM Task
            WHERE Subject = 'Follow up with new contact'
            AND WhoId IN :contactIds
        ];

        System.assertEquals(5, followUpTasks.size(), 'One follow-up task should be created per converted lead.');
        for (Task t : followUpTasks) {
            System.assertEquals('High', t.Priority);
            System.assertEquals(Date.today().addDays(3), t.ActivityDate);
            System.assertEquals(UserInfo.getUserId(), t.OwnerId);
        }
    }

    @IsTest
    static void testNoTaskCreatedForRegularLeadUpdate() {
        Lead normalLead = new Lead(
            LastName = 'No Convert',
            Company = 'No Convert Co',
            Email = 'noconvert@example.com'
        );
        insert normalLead;

        Test.startTest();
        normalLead.Title = 'Updated title only';
        update normalLead;
        Test.stopTest();

        Integer taskCount = [
            SELECT COUNT()
            FROM Task
            WHERE Subject = 'Follow up with new contact'
        ];
        System.assertEquals(0, taskCount, 'No follow-up task should be created when lead is not converted.');
    }

    @IsTest
    static void testHandlerSkipsWhenLeadAlreadyConvertedInOldMap() {
        Id runningUserId = UserInfo.getUserId();
        Lead oldLead = new Lead(
            Id = '00Q000000000001AAA',
            IsConverted = true,
            OwnerId = runningUserId
        );
        Lead newLead = new Lead(
            Id = '00Q000000000001AAA',
            IsConverted = true,
            OwnerId = runningUserId
        );

        Map<Id, Lead> oldMap = new Map<Id, Lead>{ oldLead.Id => oldLead };
        List<Lead> newList = new List<Lead>{ newLead };

        Test.startTest();
        LeadConvertTriggerHandler.handleAfterUpdate(newList, oldMap);
        Test.stopTest();

        Integer taskCount = [
            SELECT COUNT()
            FROM Task
            WHERE Subject = 'Follow up with new contact'
        ];
        System.assertEquals(0, taskCount, 'Handler should not create tasks when IsConverted did not transition.');
    }
}