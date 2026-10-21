public with sharing class StringHelper {
    public static String capitalizeWords(String input) {
        if (String.isBlank(input)) {
            return '';
        }
        List<String> words = input.split(' ', false);
        for (Integer i = 0; i < words.size(); i++) {
            String word = words[i];
            if (!String.isBlank(word)) {
                if (word.length() > 1) {
                    words[i] = word.substring(0, 1).toUpperCase() + word.substring(1).toLowerCase();
                } else {
                    words[i] = word.toUpperCase();
                }
            }
        }
        // Remove empty words (e.g. when input is all spaces, or multiple spaces between words)
        List<String> nonEmptyWords = new List<String>();
        for (String word : words) {
            if (!String.isBlank(word)) {
                nonEmptyWords.add(word);
            }
        }
        return String.join(nonEmptyWords, ' ');
    }
}
