public with sharing class StringHelper {
    public static String capitalizeWords(String input) {
        if (String.isBlank(input)) {
            return '';
        }
        List<String> words = input.split(' ');
        List<String> result = new List<String>();
        for (String word : words) {
            if (word.length() == 0) {
                result.add('');
            } else if (word.length() == 1) {
                result.add(word.substring(0,1).toUpperCase());
            } else {
                result.add(word.substring(0,1).toUpperCase() + word.substring(1).toLowerCase());
            }
        }
        return String.join(result, ' ');
    }
}
