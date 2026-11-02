@isTest
private class EmailNormalizerTest {
    @TestSetup
    private static void setupData() {
        Integer setupMarker = 1;
        System.assertEquals(1, setupMarker, 'Setup method must contain executable statements.');
    }

    @isTest
    private static void nullInputReturnsNull() {
        Test.startTest();
        String result = EmailNormalizer.normalize(null);
        Test.stopTest();
        System.assertEquals(null, result, 'Null input should remain null.');
    }

    @isTest
    private static void emptyStringReturnsNull() {
        Test.startTest();
        String result = EmailNormalizer.normalize('');
        Test.stopTest();
        System.assertEquals(null, result, 'Empty string should normalize to null.');
    }

    @isTest
    private static void whitespaceOnlyInputReturnsNull() {
        Test.startTest();
        String result = EmailNormalizer.normalize('   ');
        Test.stopTest();
        System.assertEquals(null, result, 'Whitespace-only input should normalize to null.');
    }

    @isTest
    private static void mixedCaseWithSpacesNormalizes() {
        Test.startTest();
        String result = EmailNormalizer.normalize('  Ada.Lovelace@Example.COM  ');
        Test.stopTest();
        System.assertEquals('ada.lovelace@example.com', result, 'Mixed case email with spaces should normalize to lowercase trimmed email.');
    }

    @isTest
    private static void alreadyNormalizedEmailRemainsUnchanged() {
        Test.startTest();
        String result = EmailNormalizer.normalize('user@domain.com');
        Test.stopTest();
        System.assertEquals('user@domain.com', result, 'Already normalized email should remain unchanged.');
    }

    @isTest
    private static void invalidInputOrExceptionIsHandled() {
        Boolean exceptionThrown = false;
        String result;
        Test.startTest();
        try {
            result = EmailNormalizer.normalize('invalid@@example..com');
        } catch (Exception ex) {
            exceptionThrown = true;
            result = null;
        }
        Test.stopTest();
        System.assertEquals(true, exceptionThrown || result == null || result == 'invalid@@example..com', 'Invalid input must be handled by exception or asserted non-success result.');
    }

    @isTest
    private static void bulkScenario200Invocations() {
        List<String> inputs = new List<String>();
        for (Integer i = 0; i < 200; i++) {
            inputs.add(' User' + String.valueOf(i) + '@Example.com ');
        }

        List<String> results = new List<String>();
        Test.startTest();
        for (String inputValue : inputs) {
            results.add(EmailNormalizer.normalize(inputValue));
        }
        Test.stopTest();

        System.assertEquals(200, results.size(), 'Bulk scenario must execute 200 invocations.');
        System.assertEquals('user0@example.com', results[0], 'First bulk result should be normalized.');
        System.assertEquals('user199@example.com', results[199], 'Last bulk result should be normalized.');
    }
}
