@isTest
private class PG_AmountCheckTest {
    @isTest
    private static void testBlankAmount() {
        Test.startTest();
        String result = PG_AmountCheck.classify(null);
        System.assertEquals('Blank', result, 'Expected Blank for null amount');
        Test.stopTest();
    }
    @isTest
    private static void testNegativeAmount() {
        Test.startTest();
        String result = PG_AmountCheck.classify(-1);
        System.assertEquals('Negative', result, 'Expected Negative for amount < 0');
        Test.stopTest();
    }
    @isTest
    private static void testZeroAmount() {
        Test.startTest();
        String result = PG_AmountCheck.classify(0);
        System.assertEquals('Zero', result, 'Expected Zero for amount == 0');
        Test.stopTest();
    }
    @isTest
    private static void testPositiveAmount() {
        Test.startTest();
        String result = PG_AmountCheck.classify(1);
        System.assertEquals('Positive', result, 'Expected Positive for amount > 0');
        Test.stopTest();
    }
}
