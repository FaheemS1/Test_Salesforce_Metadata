/**
 * Target coverage: ~90% (9/10 executable lines covered by OpportunityCalculatorTest)
 * Uncovered: the 'Closed Lost' branch in getStageCategory.
 */
public with sharing class OpportunityCalculator {
    public static Decimal calculateWeightedAmount(Decimal amount, Decimal probability) {
        if (amount == null || probability == null) {
            return 0;
        }
        return amount * (probability / 100);
    }

    public static String getStageCategory(String stageName) {
        if (stageName == 'Closed Won') {
            return 'Won';
        }
        if (stageName == 'Closed Lost') {
            return 'Lost';
        }
        return 'Open';
    }

    public static Boolean isBigDeal(Decimal amount) {
        Decimal threshold = 100000;
        return amount != null && amount >= threshold;
    }
}