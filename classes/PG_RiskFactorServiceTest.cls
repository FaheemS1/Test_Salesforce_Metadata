@IsTest
private class PG_RiskFactorServiceTest {
    private static Case createTestCase() {
        Case testCase = new Case(
            Subject = 'PG Risk Factor Test Case',
            Status = 'New',
            Origin = 'Web',
            PG_Category__c = 'Fraud'
        );
        insert testCase;
        return testCase;
    }

    @IsTest
    static void createRiskFactor_insertsRecord() {
        Case testCase = createTestCase();

        Test.startTest();
        PG_RiskFactor__c result = PG_RiskFactorService.createRiskFactor(
            testCase.Id,
            'Materiality',
            75.50,
            'AI detected material risk'
        );
        Test.stopTest();

        System.assertNotEquals(null, result.Id, 'Risk factor should be inserted');
        System.assertEquals(testCase.Id, result.Case__c);
        System.assertEquals('Materiality', result.FactorKey__c);
        System.assertEquals(75.50, result.AIScore__c);
        System.assertEquals(false, result.Reviewed__c);
        System.assertEquals(false, result.Edited__c);
    }

    @IsTest
    static void createRiskFactor_requiresCaseId() {
        Boolean threwException = false;

        Test.startTest();
        try {
            PG_RiskFactorService.createRiskFactor(null, 'Materiality', 10, 'n/a');
            System.assert(false, 'Expected AuraHandledException');
        } catch (AuraHandledException e) {
            threwException = true;
        }
        Test.stopTest();

        System.assertEquals(true, threwException, 'Expected AuraHandledException');
    }

    @IsTest
    static void markAsReviewed_updatesAnalystFields() {
        Case testCase = createTestCase();
        PG_RiskFactor__c riskFactor = PG_RiskFactorService.createRiskFactor(
            testCase.Id,
            'Credibility',
            60,
            'AI explanation'
        );

        Test.startTest();
        PG_RiskFactor__c reviewed = PG_RiskFactorService.markAsReviewed(
            riskFactor.Id,
            80,
            'Analyst override explanation',
            UserInfo.getUserId(),
            UserInfo.getName()
        );
        Test.stopTest();

        System.assertEquals(true, reviewed.Reviewed__c);
        System.assertNotEquals(null, reviewed.ReviewedAt__c);
        System.assertEquals(80, reviewed.AnalystScore__c);
        System.assertEquals('Analyst override explanation', reviewed.AnalystExplanation__c);
        System.assertEquals(UserInfo.getUserId(), reviewed.AnalystById__c);
        System.assertEquals(UserInfo.getName(), reviewed.AnalystByName__c);
        System.assertEquals(true, reviewed.Edited__c);
    }

    @IsTest
    static void markAsReviewed_requiresRiskFactorId() {
        Boolean threwException = false;

        Test.startTest();
        try {
            PG_RiskFactorService.markAsReviewed(null, 50, 'n/a', 'id', 'name');
            System.assert(false, 'Expected AuraHandledException');
        } catch (AuraHandledException e) {
            threwException = true;
        }
        Test.stopTest();

        System.assertEquals(true, threwException, 'Expected AuraHandledException');
    }

    @IsTest
    static void getRiskFactorsByCase_returnsOrderedList() {
        Case testCase = createTestCase();
        PG_RiskFactorService.createRiskFactor(testCase.Id, 'Systemic', 40, 'a');
        PG_RiskFactorService.createRiskFactor(testCase.Id, 'Credibility', 55, 'b');

        Test.startTest();
        List<PG_RiskFactor__c> results = PG_RiskFactorService.getRiskFactorsByCase(testCase.Id);
        List<PG_RiskFactor__c> emptyResults = PG_RiskFactorService.getRiskFactorsByCase(null);
        Test.stopTest();

        System.assertEquals(2, results.size());
        System.assertEquals('Credibility', results[0].FactorKey__c);
        System.assertEquals('Systemic', results[1].FactorKey__c);
        System.assertEquals(0, emptyResults.size());
    }
}
