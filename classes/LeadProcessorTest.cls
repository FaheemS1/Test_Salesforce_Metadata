/**
 * Only exercises qualifyLead; filterConvertible is untested -> expected coverage: ~50%
 */
@IsTest
private class LeadProcessorTest {
    @IsTest
    static void testQualifyLead() {
        System.assertEquals('Unqualified', LeadProcessor.qualifyLead('', 900000));
        System.assertEquals('Hot', LeadProcessor.qualifyLead('Acme', 900000));
        System.assertEquals('Warm', LeadProcessor.qualifyLead('Acme', 100000));
    }
}