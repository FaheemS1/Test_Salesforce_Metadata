/**
 * Target coverage: 0% - intentionally has NO test class.
 */
public with sharing class InvoiceGenerator {
    public static Decimal calculateTotal(List<Decimal> lineItemAmounts) {
        Decimal total = 0;
        for (Decimal amount : lineItemAmounts) {
            if (amount != null && amount > 0) {
                total += amount;
            }
        }
        return total;
    }

    public static String generateInvoiceNumber(String prefix, Integer sequence) {
        if (String.isBlank(prefix)) {
            prefix = 'INV';
        }
        return prefix + '-' + String.valueOf(sequence).leftPad(6, '0');
    }

    public static Decimal applyTax(Decimal amount, Decimal taxRate) {
        if (amount == null || taxRate == null) {
            return 0;
        }
        return amount * (1 + taxRate / 100);
    }
}