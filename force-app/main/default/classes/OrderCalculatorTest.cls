@IsTest
private class OrderCalculatorTest {
    @IsTest
    static void calculateSubtotal_returnsExpectedAmount() {
        List<OrderCalculator.LineItem> items = new List<OrderCalculator.LineItem>{
            new OrderCalculator.LineItem(100, 2),
            new OrderCalculator.LineItem(25.5, 4)
        };

        Decimal result = OrderCalculator.calculateSubtotal(items);
        System.assertEquals(302, result, 'Subtotal should be unitPrice * quantity sum.');
    }

    @IsTest
    static void calculateSubtotal_ignoresNullEntries() {
        List<OrderCalculator.LineItem> items = new List<OrderCalculator.LineItem>{
            new OrderCalculator.LineItem(50, 1),
            null,
            new OrderCalculator.LineItem(null, 3),
            new OrderCalculator.LineItem(10, null)
        };

        Decimal result = OrderCalculator.calculateSubtotal(items);
        System.assertEquals(50, result, 'Only valid line items should be included.');
    }

    @IsTest
    static void calculateSubtotal_throwsForNegativeQuantity() {
        List<OrderCalculator.LineItem> items = new List<OrderCalculator.LineItem>{
            new OrderCalculator.LineItem(100, -1)
        };

        try {
            OrderCalculator.calculateSubtotal(items);
            System.assert(false, 'Expected IllegalArgumentException for negative quantity.');
        } catch (IllegalArgumentException e) {
            System.assert(e.getMessage().contains('Quantity cannot be negative'));
        }
    }

    @IsTest
    static void applyDiscount_returnsExpectedAmount() {
        Decimal discounted = OrderCalculator.applyDiscount(200, 10);
        System.assertEquals(180, discounted, '10% discount should reduce amount to 180.');
    }

    @IsTest
    static void applyDiscount_handlesNullAmountAndPercent() {
        System.assertEquals(0, OrderCalculator.applyDiscount(null, 10));
        System.assertEquals(200, OrderCalculator.applyDiscount(200, null));
    }

    @IsTest
    static void applyDiscount_throwsForInvalidPercent() {
        try {
            OrderCalculator.applyDiscount(100, 150);
            System.assert(false, 'Expected IllegalArgumentException for invalid discount percent.');
        } catch (IllegalArgumentException e) {
            System.assert(e.getMessage().contains('between 0 and 100'));
        }
    }
}
