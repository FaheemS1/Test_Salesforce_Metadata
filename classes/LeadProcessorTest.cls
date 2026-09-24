/**
 * Covers qualifyLead and filterConvertible.
 */
@IsTest
private class LeadProcessorTest {
    @IsTest
    static void testQualifyLead() {
        System.assertEquals('Unqualified', LeadProcessor.qualifyLead('', 900000));
        System.assertEquals('Unqualified', LeadProcessor.qualifyLead(null, 900000));
        System.assertEquals('Hot', LeadProcessor.qualifyLead('Acme', 900000));
        System.assertEquals('Warm', LeadProcessor.qualifyLead('Acme', 100000));
        System.assertEquals('Warm', LeadProcessor.qualifyLead('Acme', null));
    }

    @IsTest
    static void testFilterConvertible() {
        List<Lead> leads = new List<Lead>{
            new Lead(LastName = 'WithEmail', Company = 'Acme', Email = 'a@example.com'),
            new Lead(LastName = 'NoEmail', Company = 'Acme')
        };
        insert leads;

        List<Lead> queried = [
            SELECT Id, IsConverted, Email FROM Lead WHERE Id IN :leads
        ];
        List<Lead> convertible = LeadProcessor.filterConvertible(queried);
        System.assertEquals(1, convertible.size());
        System.assertEquals('a@example.com', convertible[0].Email);
    }
}
