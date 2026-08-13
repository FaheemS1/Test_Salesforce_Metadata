/**
 * Target coverage: ~75% (9/12 executable lines covered by ContactManagerTest)
 * Uncovered: markDoNotCall is never called by the test.
 */
public with sharing class ContactManager {
    public static String formatFullName(String firstName, String lastName) {
        if (String.isBlank(lastName)) {
            return '';
        }
        if (String.isBlank(firstName)) {
            return lastName;
        }
        return firstName + ' ' + lastName;
    }

    public static String getEmailDomain(String email) {
        if (String.isBlank(email) || !email.contains('@')) {
            return null;
        }
        return email.toLowerCase().substringAfter('@');
    }

    public static String normalizeEmail(String email) {
        return email == null ? null : email.trim().toLowerCase();
    }

    public static void markDoNotCall(List<Contact> contacts) {
        for (Contact c : contacts) {
            c.DoNotCall = true;
        }
        update contacts;
    }
}