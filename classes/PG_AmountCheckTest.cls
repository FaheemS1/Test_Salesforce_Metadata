@isTest
private class PG_AmountCheckTest {
    @TestSetup
    private static void setupData() {
        // No org data required
    }

    @isTest
    private static void testNegativeAmount() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(-5);
        Test.stopTest();
        System.assertEquals(true, result, 'Should return true for negative values');
    }

    @isTest
    private static void testPositiveAmount() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(8);
        Test.stopTest();
        System.assertEquals(false, result, 'Should return false for positive values');
    }

    @isTest
    private static void testZeroAmount() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(0);
        Test.stopTest();
        System.assertEquals(false, result, 'Should return false for zero');
    }

    @isTest
    private static void testNullAmount() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(null);
        Test.stopTest();
        System.assertEquals(false, result, 'Should return false for null');
    }

    @isTest
    private static void testHighValueDecimals() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(-9999999.999);
        Boolean result2 = PG_AmountCheck.isNegative(9999999.999);
        Test.stopTest();
        System.assertEquals(true, result, 'Should return true for large negative');
        System.assertEquals(false, result2, 'Should return false for large positive');
    }

    @isTest
    private static void testMinimalDecimals() {
        Test.startTest();
        Boolean result = PG_AmountCheck.isNegative(-0.00001);
        Boolean result2 = PG_AmountCheck.isNegative(0.00001);
        Test.stopTest();
        System.assertEquals(true, result, 'Should return true for minimal negative');
        System.assertEquals(false, result2, 'Should return false for minimal positive');
    }
}
