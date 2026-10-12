@isTest
private class PG_PriorityCheckTest {

    @isTest
    private static void unknownDaysTest() {
        Test.startTest();
        System.assertEquals('Unknown', PG_PriorityCheck.rank(null), 'daysOpen = null should return Unknown');
        Test.stopTest();
    }

    @isTest
    private static void invalidDaysTest() {
        Test.startTest();
        System.assertEquals('Invalid', PG_PriorityCheck.rank(-1), 'daysOpen < 0 should return Invalid');
        Test.stopTest();
    }
    
    @isTest
    private static void lowDaysTest() {
        Test.startTest();
        System.assertEquals('Low', PG_PriorityCheck.rank(2), 'daysOpen < 3 should return Low');
        Test.stopTest();
    }

    @isTest
    private static void mediumDaysTest() {
        Test.startTest();
        System.assertEquals('Medium', PG_PriorityCheck.rank(4), 'daysOpen < 7 should return Medium');
        Test.stopTest();
    }

    @isTest
    private static void highDaysTest() {
        Test.startTest();
        System.assertEquals('High', PG_PriorityCheck.rank(7), 'daysOpen >= 7 should return High');
        Test.stopTest();
    }
}
