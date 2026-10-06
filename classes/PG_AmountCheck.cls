public with sharing class PG_AmountCheck {
    public static Boolean isNegative(Decimal amount) {
        return amount != null && amount < 0;
    }
}
