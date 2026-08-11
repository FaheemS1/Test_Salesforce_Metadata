/**
 * Covers formatFullName, getEmailDomain and normalizeEmail fully,
 * but never calls markDoNotCall -> expected coverage: ~75%
 */
@IsTest
private class ContactManagerTest {
    @IsTest
    static void testFormatFullName() {
        System.assertEquals('', ContactManager.formatFullName('John', null));
        System.assertEquals('Doe', ContactManager.formatFullName('', 'Doe'));
        System.assertEquals('John Doe', ContactManager.formatFullName('John', 'Doe'));
    }

    @IsTest
    static void testGetEmailDomain() {
        System.assertEquals(null, ContactManager.getEmailDomain(null));
        System.assertEquals(null, ContactManager.getEmailDomain('not-an-email'));
        System.assertEquals('example.com', ContactManager.getEmailDomain('John@Example.com'));
    }

    @IsTest
    static void testNormalizeEmail() {
        System.assertEquals(null, ContactManager.normalizeEmail(null));
        System.assertEquals('a@b.com', ContactManager.normalizeEmail('  A@B.COM  '));
    }
}