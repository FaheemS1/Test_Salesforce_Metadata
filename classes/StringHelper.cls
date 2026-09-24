public with sharing class StringHelper {
    public static String capitalizeWords(String input) {
        if (String.isBlank(input)) {
            return '';
        }
        List<String> words = input.split(' ', false);
        List<String> processedWords = new List<String>();
        for (String word : words) {
            if (word.length() == 0) {
                processedWords.add('');
            } else if (word.length() == 1) {
                processedWords.add(word.substring(0, 1).toUpperCase());
            } else {
                String firstChar = word.substring(0, 1).toUpperCase();
                String restChars = word.substring(1).toLowerCase();
                processedWords.add(firstChar + restChars);
            }
        }
        return String.join(processedWords, ' ');
    }
}
