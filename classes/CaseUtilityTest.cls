/**
 * Covers getPriorityLabel, countOpenCases, and escalateCase.
 */
@IsTest
private class CaseUtilityTest {
    @IsTest
    static void testGetPriorityLabel() {
        System.assertEquals('Urgent attention', CaseUtility.getPriorityLabel('High'));
        System.assertEquals('Standard', CaseUtility.getPriorityLabel('Low'));
    }

    @IsTest
    static void testCountOpenCases() {
        List<Case> cases = new List<Case>{
            new Case(Subject = 'Open 1', Status = 'New'),
            new Case(Subject = 'Open 2', Status = 'Working'),
            new Case(Subject = 'Closed', Status = 'Closed')
        };
        insert cases;

        List<Case> queried = [
            SELECT Id, IsClosed FROM Case WHERE Id IN :cases
        ];
        System.assertEquals(2, CaseUtility.countOpenCases(queried));
        System.assertEquals(0, CaseUtility.countOpenCases(new List<Case>()));
    }

    @IsTest
    static void testEscalateCase() {
        CaseUtility.escalateCase(null);

        Case c = new Case(Subject = 'Escalate me', Status = 'New', Priority = 'Low');
        CaseUtility.escalateCase(c);
        System.assertEquals('High', c.Priority);
        System.assertEquals(true, c.IsEscalated);
    }
}
