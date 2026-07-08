/**
 * Target coverage: ~50% (5/10 executable lines covered by LeadProcessorTest)
 * Uncovered: filterConvertible is never called by the test.
 */
public with sharing class LeadProcessor {
    public static String qualifyLead(String company, Decimal annualRevenue) {
        if (String.isBlank(company)) {
            return 'Unqualified';
        }
        if (annualRevenue != null && annualRevenue > 500000) {
            return 'Hot';
        }
        return 'Warm';
    }

    public static List<Lead> filterConvertible(List<Lead> leads) {
        List<Lead> result = new List<Lead>();
        for (Lead l : leads) {
            if (!l.IsConverted && l.Email != null) {
                result.add(l);
            }
        }
        return result;
    }
}