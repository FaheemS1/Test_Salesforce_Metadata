@isTest
private class StringHelperTest {
    @isTest
    private static void testCapitalizeWords_nullInput() {
        String input = null;
        String expected = '';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Null input should return empty string');
    }
    @isTest
    private static void testCapitalizeWords_emptyString() {
        String input = '';
        String expected = '';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Empty string should return empty string');
    }
    @isTest
    private static void testCapitalizeWords_blankWhitespace() {
        String input = '   ';
        String expected = '   ';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Whitespace-only input should return same string of spaces');
    }
    @isTest
    private static void testCapitalizeWords_singleWord() {
        String input = 'example';
        String expected = 'Example';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Single word should capitalize first letter, lowercase rest');
    }
    @isTest
    private static void testCapitalizeWords_singleLetter() {
        String input = 'x';
        String expected = 'X';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Single letter should be uppercased');
    }
    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String input = 'this is a test';
        String expected = 'This Is A Test';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Each word in multi-word input should be capitalized');
    }
    @isTest
    private static void testCapitalizeWords_mixedCase() {
        String input = 'sOMETIMES tHe cAse IS oDd';
        String expected = 'Sometimes The Case Is Odd';
        String actual = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, actual, 'Each word should be capitalized with rest lowercased');
    }
}
