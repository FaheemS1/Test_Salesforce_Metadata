/**
 * Covers weighted amount, all stage categories including Closed Lost, and big-deal checks.
 */
@IsTest
private class OpportunityCalculatorTest {
    @IsTest
    static void testCalculateWeightedAmount() {
        System.assertEquals(0, OpportunityCalculator.calculateWeightedAmount(null, 50));
        System.assertEquals(0, OpportunityCalculator.calculateWeightedAmount(1000, null));
        System.assertEquals(500, OpportunityCalculator.calculateWeightedAmount(1000, 50));
    }

    @IsTest
    static void testGetStageCategory() {
        System.assertEquals('Won', OpportunityCalculator.getStageCategory('Closed Won'));
        System.assertEquals('Lost', OpportunityCalculator.getStageCategory('Closed Lost'));
        System.assertEquals('Open', OpportunityCalculator.getStageCategory('Prospecting'));
    }

    @IsTest
    static void testIsBigDeal() {
        System.assertEquals(true, OpportunityCalculator.isBigDeal(150000));
        System.assertEquals(true, OpportunityCalculator.isBigDeal(100000));
        System.assertEquals(false, OpportunityCalculator.isBigDeal(1000));
        System.assertEquals(false, OpportunityCalculator.isBigDeal(null));
    }
}
