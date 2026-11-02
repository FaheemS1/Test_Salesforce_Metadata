@isTest
private class CRM_StageTrackingHandlerTest {
    @TestSetup
    private static void setupData() {
        Opportunity seedOpp = buildOpportunity(0, 'Prospecting');
        insert seedOpp;

        Lead seedLead = buildLead(0);
        Database.DMLOptions options = new Database.DMLOptions();
        options.DuplicateRuleHeader.allowSave = true;
        seedLead.setOptions(options);
        insert seedLead;
    }

    private static Opportunity buildOpportunity(Integer i, String stage) {
        return new Opportunity(
            Name = 'Stage Test Opportunity ' + String.valueOf(i),
            StageName = stage,
            CloseDate = Date.today().addDays(30)
        );
    }

    private static Lead buildLead(Integer i) {
        return new Lead(
            LastName = 'Stage Test Lead ' + String.valueOf(i),
            Company = 'Example Company ' + String.valueOf(i),
            Email = 'stage.lead.' + String.valueOf(i) + '@example.test'
        );
    }

    @isTest
    private static void positiveScenario1() {
        Opportunity opp = buildOpportunity(1, 'Prospecting');

        Test.startTest();
        insert opp;
        Test.stopTest();

        Opportunity insertedOpp = [
            SELECT Stage_Entered_Date__c, Deal_Status__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ];
        System.assertNotEquals(null, insertedOpp.Stage_Entered_Date__c, 'Opportunity insert sets Stage_Entered_Date__c');
        System.assertEquals('Open', insertedOpp.Deal_Status__c, 'Opportunity insert sets Deal_Status__c = Open');
    }

    @isTest
    private static void positiveScenario2() {
        Opportunity opp = buildOpportunity(2, 'Prospecting');
        insert opp;
        Datetime firstEntered = [
            SELECT Stage_Entered_Date__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ].Stage_Entered_Date__c;

        opp.StageName = 'Closed Won';

        Test.startTest();
        update opp;
        Test.stopTest();

        Opportunity updatedOpp = [
            SELECT Stage_Entered_Date__c, Deal_Status__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ];
        System.assertEquals('Won', updatedOpp.Deal_Status__c, 'Opportunity moved to Closed Won sets Deal_Status__c = Won');
        System.assertNotEquals(firstEntered, updatedOpp.Stage_Entered_Date__c, 'Opportunity moved to Closed Won updates Stage_Entered_Date__c');
    }

    @isTest
    private static void positiveScenario3() {
        Opportunity opp = buildOpportunity(3, 'Prospecting');
        insert opp;

        opp.StageName = 'Closed Lost';

        Test.startTest();
        update opp;
        Test.stopTest();

        Opportunity updatedOpp = [
            SELECT Deal_Status__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ];
        System.assertEquals('Lost', updatedOpp.Deal_Status__c, 'Opportunity moved to Closed Lost sets Deal_Status__c = Lost');
    }

    @isTest
    private static void positiveScenario4() {
        Opportunity opp = buildOpportunity(4, 'Prospecting');
        insert opp;
        Datetime firstEntered = [
            SELECT Stage_Entered_Date__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ].Stage_Entered_Date__c;

        opp.Name = opp.Name + ' Updated';

        Test.startTest();
        update opp;
        Test.stopTest();

        Opportunity updatedOpp = [
            SELECT Stage_Entered_Date__c
            FROM Opportunity
            WHERE Id = :opp.Id
        ];
        System.assertEquals(firstEntered, updatedOpp.Stage_Entered_Date__c, 'Opportunity update with unchanged StageName leaves Stage_Entered_Date__c unchanged');
    }

    @isTest
    private static void positiveScenario5() {
        Lead leadRec = buildLead(5);
        Database.DMLOptions options = new Database.DMLOptions();
        options.DuplicateRuleHeader.allowSave = true;
        leadRec.setOptions(options);

        Test.startTest();
        insert leadRec;
        Test.stopTest();

        Lead insertedLead = [
            SELECT Stage_Entered_Date__c, Deal_Status__c
            FROM Lead
            WHERE Id = :leadRec.Id
        ];
        System.assertNotEquals(null, insertedLead.Stage_Entered_Date__c, 'Lead insert sets Stage_Entered_Date__c');
        System.assertEquals('Open', insertedLead.Deal_Status__c, 'Lead insert sets Deal_Status__c = Open');
    }

    @isTest
    private static void positiveScenario6() {
        Lead leadRec = buildLead(6);
        Database.DMLOptions options = new Database.DMLOptions();
        options.DuplicateRuleHeader.allowSave = true;
        leadRec.setOptions(options);
        insert leadRec;
        Datetime firstEntered = [
            SELECT Stage_Entered_Date__c
            FROM Lead
            WHERE Id = :leadRec.Id
        ].Stage_Entered_Date__c;

        leadRec.Status = 'Working - Contacted';

        Test.startTest();
        update leadRec;
        Test.stopTest();

        Lead updatedLead = [
            SELECT Stage_Entered_Date__c
            FROM Lead
            WHERE Id = :leadRec.Id
        ];
        System.assertNotEquals(firstEntered, updatedLead.Stage_Entered_Date__c, 'Lead Status change updates Stage_Entered_Date__c');
    }

    @isTest
    private static void positiveScenario7() {
        Lead leadRec = buildLead(7);
        Database.DMLOptions options = new Database.DMLOptions();
        options.DuplicateRuleHeader.allowSave = true;
        leadRec.setOptions(options);
        insert leadRec;
        Datetime firstEntered = [
            SELECT Stage_Entered_Date__c
            FROM Lead
            WHERE Id = :leadRec.Id
        ].Stage_Entered_Date__c;

        leadRec.Company = leadRec.Company + ' Updated';

        Test.startTest();
        update leadRec;
        Test.stopTest();

        Lead updatedLead = [
            SELECT Stage_Entered_Date__c
            FROM Lead
            WHERE Id = :leadRec.Id
        ];
        System.assertEquals(firstEntered, updatedLead.Stage_Entered_Date__c, 'Lead update with unchanged Status leaves Stage_Entered_Date__c unchanged');
    }

    @isTest
    private static void bulkScenario1() {
        List<Opportunity> opps = new List<Opportunity>();
        for (Integer i = 0; i < 200; i++) {
            opps.add(buildOpportunity(i + 100, 'Prospecting'));
        }
        insert opps;

        for (Opportunity opp : opps) {
            opp.StageName = 'Qualification';
        }

        Integer queriesBefore;
        Integer queriesAfter;

        Test.startTest();
        queriesBefore = Limits.getQueries();
        update opps;
        queriesAfter = Limits.getQueries();
        Test.stopTest();

        List<Opportunity> updatedOpps = [
            SELECT Stage_Entered_Date__c
            FROM Opportunity
            WHERE Id IN :opps
        ];
        for (Opportunity opp : updatedOpps) {
            System.assertNotEquals(null, opp.Stage_Entered_Date__c, 'Every bulk-updated Opportunity has Stage_Entered_Date__c set');
        }
        System.assertEquals(queriesBefore, queriesAfter, 'Limits.getQueries() is unchanged by the handler call between Test.startTest and Test.stopTest');
    }

    @isTest
    private static void negativeScenario1() {
        Lead badLead = new Lead(
            LastName = 'Missing Email Lead',
            Company = 'Example Company'
        );
        Database.DMLOptions options = new Database.DMLOptions();
        options.DuplicateRuleHeader.allowSave = true;
        badLead.setOptions(options);

        try {
            Test.startTest();
            insert badLead;
            Test.stopTest();
            System.assertEquals(1, 0, 'Expected DmlException for missing Email');
        } catch (DmlException e) {
            Test.stopTest();
            System.assert(e.getMessage().contains('Email is required'), 'Lead missing Email message contains Email is required');
            System.assertEquals(StatusCode.FIELD_CUSTOM_VALIDATION_EXCEPTION, e.getDmlType(0), 'Lead missing Email uses FIELD_CUSTOM_VALIDATION_EXCEPTION');
        }

        Integer leadCount = [
            SELECT Count()
            FROM Lead
            WHERE LastName = 'Missing Email Lead'
        ];
        System.assertEquals(0, leadCount, 'Lead count for the missing Email LastName is 0');
    }

    @isTest
    private static void negativeScenario2() {
        Opportunity badOpp = new Opportunity(
            Name = 'Missing CloseDate Opportunity',
            StageName = 'Prospecting'
        );

        try {
            Test.startTest();
            insert badOpp;
            Test.stopTest();
            System.assertEquals(1, 0, 'Expected DmlException for missing CloseDate');
        } catch (DmlException e) {
            Test.stopTest();
            System.assertEquals(StatusCode.REQUIRED_FIELD_MISSING, e.getDmlType(0), 'Opportunity missing CloseDate uses REQUIRED_FIELD_MISSING');
        }

        Integer oppCount = [
            SELECT Count()
            FROM Opportunity
            WHERE Name = 'Missing CloseDate Opportunity'
        ];
        System.assertEquals(0, oppCount, 'Opportunity count for the missing CloseDate Name is 0');
    }

    @isTest
    private static void negativeScenario3() {
        List<Opportunity> opps = new List<Opportunity>{
            buildOpportunity(300, 'Prospecting'),
            new Opportunity(
                Name = 'Invalid Partial Failure Opportunity',
                StageName = 'Prospecting'
            )
        };

        Test.startTest();
        Database.SaveResult[] results = Database.insert(opps, false);
        Test.stopTest();

        System.assertEquals(true, results[0].isSuccess(), 'Valid Opportunity insert succeeds');
        System.assertEquals(false, results[1].isSuccess(), 'Invalid Opportunity insert fails');
        System.assertEquals(StatusCode.REQUIRED_FIELD_MISSING, results[1].getErrors()[0].getStatusCode(), 'Invalid Opportunity failure status is REQUIRED_FIELD_MISSING');

        Opportunity validOpp = [
            SELECT Stage_Entered_Date__c
            FROM Opportunity
            WHERE Id = :results[0].getId()
        ];
        System.assertNotEquals(null, validOpp.Stage_Entered_Date__c, 'Valid record has Stage_Entered_Date__c set');
    }

    @isTest
    private static void edgeCase1() {
        Boolean threw = false;
        try {
            Test.startTest();
            CRM_StageTrackingHandler.applyToOpportunities(null, null);
            CRM_StageTrackingHandler.applyToLeads(null, null);
            CRM_StageTrackingHandler.applyToOpportunities(new List<Opportunity>(), new Map<Id, Opportunity>());
            CRM_StageTrackingHandler.applyToLeads(new List<Lead>(), new Map<Id, Lead>());
            Test.stopTest();
        } catch (Exception e) {
            Test.stopTest();
            threw = true;
            System.assertNotEquals(null, e.getMessage(), 'Catch block contains an assertion for null and empty input');
        }
        System.assertEquals(false, threw, 'Null and empty input does not throw');
    }

    @isTest
    private static void edgeCase2() {
        Opportunity inMemoryOpp = new Opportunity(
            Name = 'Null StageName Opportunity',
            CloseDate = Date.today().addDays(15),
            StageName = null
        );
        List<Opportunity> opps = new List<Opportunity>{ inMemoryOpp };

        Test.startTest();
        CRM_StageTrackingHandler.applyToOpportunities(opps, null);
        Test.stopTest();

        System.assertEquals('Open', inMemoryOpp.Deal_Status__c, 'Null StageName is handled as Open with no exception');
    }
}
