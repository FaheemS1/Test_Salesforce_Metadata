@IsTest
private class InvoiceGeneratorTest {
    @IsTest
    static void testCalculateTotal() {
        System.assertEquals(0, InvoiceGenerator.calculateTotal(new List<Decimal>()));
        System.assertEquals(
            150,
            InvoiceGenerator.calculateTotal(new List<Decimal>{ 100, null, -5, 50 })
        );
    }

    @IsTest
    static void testGenerateInvoiceNumber() {
        System.assertEquals('INV-000001', InvoiceGenerator.generateInvoiceNumber(null, 1));
        System.assertEquals('INV-000042', InvoiceGenerator.generateInvoiceNumber('', 42));
        System.assertEquals('ACME-000007', InvoiceGenerator.generateInvoiceNumber('ACME', 7));
    }

    @IsTest
    static void testApplyTax() {
        System.assertEquals(0, InvoiceGenerator.applyTax(null, 10));
        System.assertEquals(0, InvoiceGenerator.applyTax(100, null));
        System.assertEquals(110, InvoiceGenerator.applyTax(100, 10));
    }
}
