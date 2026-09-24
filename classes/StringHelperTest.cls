@isTest
private class StringHelperTest {
    @isTest
    private static void testCapitalizeWords_nullInput() {
        String result = StringHelper.capitalizeWords(null);
        System.assertEquals('', result, 'Should return an empty string when input is null.');
    }

    @isTest
    private static void testCapitalizeWords_emptyString() {
        String result = StringHelper.capitalizeWords('');
        System.assertEquals('', result, 'Should return an empty string when input is the empty string.');
    }

    @isTest
    private static void testCapitalizeWords_blankWhitespace() {
        String result = StringHelper.capitalizeWords('   ');
        System.assertEquals('', result, 'Should return an empty string when input is only whitespace.');
    }

    @isTest
    private static void testCapitalizeWords_singleWord() {
        String result = StringHelper.capitalizeWords('salesforce');
        System.assertEquals('Salesforce', result, 'Should capitalize a single word.');
    }

    @isTest
    private static void testCapitalizeWords_singleLetter() {
        String result = StringHelper.capitalizeWords('a');
        System.assertEquals('A', result, 'Should capitalize a single letter.');
    }

    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String result = StringHelper.capitalizeWords('hello world from apex');
        System.assertEquals('Hello World From Apex', result, 'Should capitalize every word in the sentence.');
    }

    @isTest
    private static void testCapitalizeWords_mixedCase() {
        String result = StringHelper.capitalizeWords('hELLO wORLD');
        System.assertEquals('Hello World', result, 'Should force proper capitalization regardless of original case.');
    }
}
