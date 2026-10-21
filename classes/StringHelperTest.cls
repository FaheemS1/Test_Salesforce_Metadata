@isTest
private class StringHelperTest {

    @isTest
    private static void testCapitalizeWords_nullInput() {
        String result = StringHelper.capitalizeWords(null);
        System.assertEquals('', result, 'Expected "" when input is null');
    }

    @isTest
    private static void testCapitalizeWords_emptyString() {
        String result = StringHelper.capitalizeWords('');
        System.assertEquals('', result, 'Expected "" when input is empty string');
    }

    @isTest
    private static void testCapitalizeWords_blankWhitespace() {
        String result = StringHelper.capitalizeWords(' ');
        System.assertEquals('', result, 'Expected "" when input is blank whitespace');
    }

    @isTest
    private static void testCapitalizeWords_singleWord() {
        String result = StringHelper.capitalizeWords('apexcode');
        System.assertEquals('Apexcode', result, 'Expected "Apexcode" when input is "apexcode"');
    }

    @isTest
    private static void testCapitalizeWords_singleLetter() {
        String result = StringHelper.capitalizeWords('a');
        System.assertEquals('A', result, 'Expected "A" when input is "a"');
    }

    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String result = StringHelper.capitalizeWords('hello world');
        System.assertEquals('Hello World', result, 'Expected "Hello World" when input is "hello world"');
    }

    @isTest
    private static void testCapitalizeWords_mixedCase() {
        String result = StringHelper.capitalizeWords('hELLo WoRLD');
        System.assertEquals('Hello World', result, 'Expected "Hello World" when input is "hELLo WoRLD"');
    }
}
