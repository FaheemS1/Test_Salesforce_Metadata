@isTest
private class EmailNormalizerTest {
    @TestSetup
    private static void setupData() {
    }

    @isTest
    private static void testNormalize_nullInput() {
        Test.startTest();
        String result = EmailNormalizer.normalize(null);
        Test.stopTest();
        System.assertEquals(null, result, 'Expected null when email is null.');
    }

    @isTest
    private static void testNormalize_emptyString() {
        Test.startTest();
        String result = EmailNormalizer.normalize('');
        Test.stopTest();
        System.assertEquals(null, result, 'Expected null when email is empty.');
    }

    @isTest
    private static void testNormalize_whitespaceOnly() {
        Test.startTest();
        String result = EmailNormalizer.normalize('   ');
        Test.stopTest();
        System.assertEquals(null, result, 'Expected null when email contains only whitespace.');
    }

    @isTest
    private static void testNormalize_mixedCaseAndSpaces() {
        Test.startTest();
        String result = EmailNormalizer.normalize('  Ada.Lovelace@Example.COM  ');
        Test.stopTest();
        System.assertEquals('ada.lovelace@example.com', result, 'Expected trimmed lowercase email output.');
    }

    @isTest
    private static void testNormalize_alreadyNormalized() {
        Test.startTest();
        String result = EmailNormalizer.normalize('user@domain.com');
        Test.stopTest();
        System.assertEquals('user@domain.com', result, 'Expected unchanged normalized email output.');
    }
}
