/**
 * Intentionally skips the 'Closed Lost' branch -> expected coverage: ~90%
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
    static void testGetStageCategoryPartial() {
        // 'Closed Lost' branch is deliberately not tested
        System.assertEquals('Won', OpportunityCalculator.getStageCategory('Closed Won'));
        System.assertEquals('Open', OpportunityCalculator.getStageCategory('Prospecting'));
    }

    @IsTest
    static void testIsBigDeal() {
        System.assertEquals(true, OpportunityCalculator.isBigDeal(150000));
        System.assertEquals(false, OpportunityCalculator.isBigDeal(1000));
        System.assertEquals(false, OpportunityCalculator.isBigDeal(null));
    }
}