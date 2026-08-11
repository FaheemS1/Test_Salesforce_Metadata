/**
 * Only exercises getPriorityLabel -> expected coverage: ~25%
 */
@IsTest
private class CaseUtilityTest {
    @IsTest
    static void testGetPriorityLabel() {
        System.assertEquals('Urgent attention', CaseUtility.getPriorityLabel('High'));
        System.assertEquals('Standard', CaseUtility.getPriorityLabel('Low'));
    }
}