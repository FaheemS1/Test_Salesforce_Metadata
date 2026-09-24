@isTest
private class GreetingUtilTest {

    @isTest
    private static void testGreetingWithNonBlankName() {
        Test.startTest();
        String result = GreetingUtil.getGreeting('Alice');
        System.assertEquals('Hello, Alice!', result, 'Greeting should match input name.');
        Test.stopTest();
    }

    @isTest
    private static void testGreetingWithNullName() {
        Test.startTest();
        String result = GreetingUtil.getGreeting(null);
        System.assertEquals('Hello, Guest!', result, 'Greeting should handle null input.');
        Test.stopTest();
    }

    @isTest
    private static void testGreetingWithBlankName() {
        Test.startTest();
        String result = GreetingUtil.getGreeting('   ');
        System.assertEquals('Hello, Guest!', result, 'Greeting should handle blank input.');
        Test.stopTest();
    }
}
