@isTest
private class CasePriorityServiceTest {
    @TestSetup
    private static void setupData() {
        // Create test cases for all scenarios
        List<Case> cases = new List<Case>{
            new Case(Status = 'New', Description = 'This is urgent', Priority = 'Low'),
            new Case(Status = 'New', Description = 'Routine inquiry', Priority = 'Low'),
            new Case(Status = 'New', Description = null, Priority = 'Low'),
            new Case(Status = 'Closed', Description = 'Old case', Priority = 'High')
        };
        insert cases;

        // Bulk test data: create 200 New cases with mix of Description values
        List<Case> bulkCases = new List<Case>();
        for (Integer i = 0; i < 200; i++) {
            String desc = Math.mod(i, 2) == 0 ? 'urgent issue' : 'normal issue';
            bulkCases.add(new Case(Status = 'New', Description = desc, Priority = 'Low'));
        }
        insert bulkCases;
    }

    @isTest
    private static void testNewCaseWithUrgent() {
        Case testCase = [SELECT Id, Status, Priority, Description FROM Case WHERE Description = 'This is urgent' LIMIT 1];
        testCase.Priority = 'Low'; // reset to verify change
        Test.startTest();
        CasePriorityService.processCases(new List<Case>{testCase});
        Test.stopTest();
        Case result = [SELECT Priority FROM Case WHERE Id = :testCase.Id];
        System.assertEquals('High', result.Priority, 'Priority should be High for "urgent" Description');
    }

    @isTest
    private static void testNewCaseWithoutUrgent() {
        Case testCase = [SELECT Id, Status, Priority, Description FROM Case WHERE Description = 'Routine inquiry' LIMIT 1];
        testCase.Priority = 'Low';
        Test.startTest();
        CasePriorityService.processCases(new List<Case>{testCase});
        Test.stopTest();
        Case result = [SELECT Priority FROM Case WHERE Id = :testCase.Id];
        System.assertEquals('Medium', result.Priority, 'Priority should be Medium for non-urgent Description');
    }

    @isTest
    private static void testNewCaseWithBlankDescription() {
        // Query by null Description
        Case testCase = [SELECT Id, Status, Priority, Description FROM Case WHERE Description = null LIMIT 1];
        testCase.Priority = 'Low';
        Test.startTest();
        CasePriorityService.processCases(new List<Case>{testCase});
        Test.stopTest();
        Case result = [SELECT Priority FROM Case WHERE Id = :testCase.Id];
        System.assertEquals('Medium', result.Priority, 'Priority should be Medium for blank Description');
    }

    @isTest
    private static void testClosedCaseUnchanged() {
        Case testCase = [SELECT Id, Status, Priority FROM Case WHERE Status = 'Closed' LIMIT 1];
        String beforePriority = testCase.Priority;
        Test.startTest();
        CasePriorityService.processCases(new List<Case>{testCase});
        Test.stopTest();
        Case result = [SELECT Priority FROM Case WHERE Id = :testCase.Id];
        System.assertEquals(beforePriority, result.Priority, 'Priority should remain unchanged for Closed case');
    }

    @isTest
    private static void testBulkProcessing() {
        List<Case> cases = [SELECT Id, Status, Priority, Description FROM Case WHERE Description IN ('urgent issue', 'normal issue')];
        for (Case c : cases) {
            c.Priority = 'Low';
        }
        Test.startTest();
        CasePriorityService.processCases(cases);
        Test.stopTest();
        // Validate that even-indexed cases have 'High', odd-indexed have 'Medium'
        Integer verifiedHigh = 0;
        Integer verifiedMedium = 0;
        for (Case c : [SELECT Id, Priority, Description FROM Case WHERE Id IN :cases]) {
            if (c.Description == 'urgent issue') {
                System.assertEquals('High', c.Priority, 'Bulk: "urgent issue" should be High');
                verifiedHigh++;
            } else if (c.Description == 'normal issue') {
                System.assertEquals('Medium', c.Priority, 'Bulk: "normal issue" should be Medium');
                verifiedMedium++;
            }
        }
        System.assertEquals(100, verifiedHigh, 'Should be 100 urgent cases');
        System.assertEquals(100, verifiedMedium, 'Should be 100 non-urgent cases');
    }
}
