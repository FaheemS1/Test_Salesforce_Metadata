public with sharing class OrderCalculator {
    public class LineItem {
        @AuraEnabled public Decimal unitPrice;
        @AuraEnabled public Integer quantity;

        public LineItem(Decimal unitPrice, Integer quantity) {
            this.unitPrice = unitPrice;
            this.quantity = quantity;
        }
    }

    public static Decimal calculateSubtotal(List<LineItem> items) {
        Decimal subtotal = 0;
        if (items == null || items.isEmpty()) {
            return subtotal;
        }

        for (LineItem item : items) {
            if (item == null || item.unitPrice == null || item.quantity == null) {
                continue;
            }
            if (item.quantity < 0) {
                throw new IllegalArgumentException('Quantity cannot be negative.');
            }
            subtotal += item.unitPrice * item.quantity;
        }
        return subtotal;
    }

    public static Decimal applyDiscount(Decimal amount, Decimal discountPercent) {
        if (amount == null) {
            return 0;
        }
        if (discountPercent == null) {
            discountPercent = 0;
        }
        if (discountPercent < 0 || discountPercent > 100) {
            throw new IllegalArgumentException('Discount percent must be between 0 and 100.');
        }

        Decimal discountAmount = amount * (discountPercent / 100);
        return amount - discountAmount;
    }
}
