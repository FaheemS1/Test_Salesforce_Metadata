@isTest
private class StringHelperTest {
    @isTest
    private static void testCapitalizeWords_normalSentence() {
        String input = 'hello world';
        String expected = 'Hello World';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, result, 'Should capitalize each word in a normal sentence.');
    }

    @isTest
    private static void testCapitalizeWords_singleWord() {
        String input = 'apexcode';
        String expected = 'Apexcode';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, result, 'Should capitalize a single word.');
    }

    @isTest
    private static void testCapitalizeWords_nullInput() {
        String input = null;
        String expected = '';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, result, 'Should return an empty string for null input.');
    }

    @isTest
    private static void testCapitalizeWords_blankInput() {
        String input = '   ';
        String expected = '';
        String result = StringHelper.capitalizeWords(input);
        System.assertEquals(expected, result, 'Should return an empty string for blank/whitespace input.');
    }
}
