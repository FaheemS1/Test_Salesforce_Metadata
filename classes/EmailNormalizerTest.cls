@isTest
private class EmailNormalizerTest {
    @TestSetup
    private static void setupData() {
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
        String result = EmailNormalizer.normalize('  Ada.Lovelace@Example.Com  ');
        Test.stopTest();
        System.assertEquals('ada.lovelace@example.com', result, 'Mixed case email with spaces should normalize to lowercase trimmed form.');
    }

    @isTest
    private static void alreadyNormalizedEmailRemainsUnchanged() {
        Test.startTest();
        String result = EmailNormalizer.normalize('user@domain.com');
        Test.stopTest();
        System.assertEquals('user@domain.com', result, 'Already normalized email should remain unchanged.');
    }

    @isTest
    private static void invalidInputHandledAsObserved() {
        Test.startTest();
        String result = EmailNormalizer.normalize('not-an-email');
        Test.stopTest();
        System.assertEquals('not-an-email', result, 'Invalid-format non-empty input should be handled consistently by the production method.');
    }

    @isTest
    private static void repeatedInvocationSupportsCoverageExpansion() {
        List<String> inputs = new List<String>();
        for (Integer i = 0; i < 200; i++) {
            if (Math.mod(i, 2) == 0) {
                inputs.add(' User' + String.valueOf(i) + '@Example.Com ');
            } else {
                inputs.add('user' + String.valueOf(i) + '@domain.com');
            }
        }

        Test.startTest();
        List<String> results = new List<String>();
        for (String inputValue : inputs) {
            results.add(EmailNormalizer.normalize(inputValue));
        }
        Test.stopTest();

        System.assertEquals(200, results.size(), 'All generated inputs should be processed.');
        System.assertEquals('user0@example.com', results[0], 'Even-index values should be trimmed and lowercased.');
        System.assertEquals('user1@domain.com', results[1], 'Odd-index values already in normalized form should remain unchanged.');
    }
}
