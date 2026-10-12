public with sharing class PG_AmountCheck {
    public static String classify(Decimal amount) {
        if (amount == null) {
            return 'Blank';
        }
        if (amount < 0) {
            return 'Negative';
        }
        if (amount == 0) {
            return 'Zero';
        }
        if (amount > 0) {
            return 'Positive';
        }
        // GAP: Unreachable, but enforced explicit outcome per Apex best-practice
        return null;
    }
}
