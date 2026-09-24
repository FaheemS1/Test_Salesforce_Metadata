public with sharing class StringHelper {
    public static String capitalizeWords(String input) {
        if (String.isBlank(input)) {
            return '';
        }
        List<String> words = input.split(' ');
        List<String> capitalizedWords = new List<String>();
        for (String word : words) {
            if (String.isBlank(word)) {
                capitalizedWords.add('');
                continue;
            }
            String firstChar = word.substring(0, 1).toUpperCase();
            String remainder = word.length() > 1 ? word.substring(1).toLowerCase() : '';
            capitalizedWords.add(firstChar + remainder);
        }
        return String.join(capitalizedWords, ' ');
    }
}
