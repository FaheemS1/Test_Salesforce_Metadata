@isTest
private class StringHelperTest {

    @isTest
    private static void testCapitalizeWords_nullInput() {
        String input = null;
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('', result, 'Null input should return empty string.');
    }

    @isTest
    private static void testCapitalizeWords_emptyString() {
        String input = '';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('', result, 'Empty string input should return empty string.');
    }

    @isTest
    private static void testCapitalizeWords_blankWhitespace() {
        String input = '   ';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('   ', result, 'Blank whitespace should return same whitespace (equal number of spaces).');
    }

    @isTest
    private static void testCapitalizeWords_singleWord() {
        String input = 'apex';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('Apex', result, 'Single word should be capitalized.');
    }

    @isTest
    private static void testCapitalizeWords_singleLetter() {
        String input = 'g';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('G', result, 'Single letter should be uppercased.');
    }

    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String input = 'hello salesforce world';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('Hello Salesforce World', result, 'Each word should be capitalized in normal sentence.');
    }

    @isTest
    private static void testCapitalizeWords_mixedCase() {
        String input = 'hElLo SaLeSfOrCe wOrLd';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals('Hello Salesforce World', result, 'Mixed case words should be normalized to capitalized.');
    }
}
