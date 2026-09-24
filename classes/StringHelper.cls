public with sharing class StringHelper {
    /**
     * Returns an empty string if input is null or blank,
     * otherwise returns the input with the first letter of each word capitalized.
     *
     * @param input The input string
     * @return Capitalized string or an empty string if input is null/blank
     */
    public static String capitalizeWords(String input) {
        if (String.isBlank(input)) {
            return '';
        }
        List<String> words = input.trim().split('\\s+');
        for (Integer i = 0; i < words.size(); i++) {
            String word = words[i];
            if (!String.isBlank(word)) {
                words[i] = word.substring(0, 1).toUpperCase() +
                    (word.length() > 1 ? word.substring(1).toLowerCase() : '');
            }
        }
        return String.join(words, ' ');
    }
}
