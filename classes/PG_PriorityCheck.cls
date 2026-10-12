public with sharing class PG_PriorityCheck {
    /**
     * Deterministically classifies review priority based on integer daysOpen.
     * @param daysOpen number of days case has been open
     * @return review priority ('Unknown', 'Invalid', 'Low', 'Medium', or 'High')
     */
    public static String rank(Integer daysOpen) {
        if (daysOpen == null) {
            return 'Unknown';
        } else if (daysOpen < 0) {
            return 'Invalid';
        } else if (daysOpen < 3) {
            return 'Low';
        } else if (daysOpen < 7) {
            return 'Medium';
        } else {
            return 'High';
        }
    }
}
