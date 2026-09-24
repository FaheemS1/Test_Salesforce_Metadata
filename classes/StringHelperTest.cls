@isTest
private class StringHelperTest {

    @isTest
    private static void testCapitalizeWords_nullInput() {
        String result = StringHelper.capitalizeWords(null);
        System.assertEquals('', result, 'Null input should return an empty string');
    }

    @isTest
    private static void testCapitalizeWords_emptyString() {
        String result = StringHelper.capitalizeWords('');
        System.assertEquals('', result, 'Empty string should return an empty string');
    }

    @isTest
    private static void testCapitalizeWords_blankWhitespace() {
        String result = StringHelper.capitalizeWords('    ');
        // Four spaces is blank, should be treated as blank and return empty string
        System.assertEquals('', result, 'Whitespace-only string should return an empty string');
    }

    @isTest
    private static void testCapitalizeWords_singleWord() {
        String result = StringHelper.capitalizeWords('salesforce');
        System.assertEquals('Salesforce', result, 'Single word should be capitalized correctly');
    }

    @isTest
    private static void testCapitalizeWords_singleLetter() {
        String result = StringHelper.capitalizeWords('a');
        System.assertEquals('A', result, 'Single letter should be uppercased');
    }

    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String result = StringHelper.capitalizeWords('the quick brown fox');
        System.assertEquals('The Quick Brown Fox', result, 'Normal sentence not capitalized as expected');
    }

    @isTest
    private static void testCapitalizeWords_mixedCase() {
        String result = StringHelper.capitalizeWords('saLESfoRce aPex ClAsS');
        System.assertEquals('Salesforce Apex Class', result, 'Mixed case sentence not properly capitalized');
    }
}
