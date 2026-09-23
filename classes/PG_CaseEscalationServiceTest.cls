@isTest
private class PG_CaseEscalationServiceTest {
    @TestSetup
    private static void setupData() {
        List<Case> cases = new List<Case>();
        // 100 High priority and 100 Medium priority Cases
        for (Integer i = 0; i < 200; i++) {
            Case c = new Case();
            if (Math.mod(i, 2) == 0) {
                c.Priority = 'High';
                c.Status = 'New';
                c.Description = 'Test High priority case #' + i;
            } else {
                c.Priority = 'Medium';
                c.Status = 'New';
                c.Description = 'Test Medium priority case #' + i;
            }
            cases.add(c);
        }
        insert cases;
    }

    @isTest
    private static void testHighPriorityEscalation() {
        // Query all test Cases
        List<Case> testCases = [
            SELECT Id, Priority, Status, Description, IsClosed
            FROM Case
        ];
        // Partition by priority
        List<Case> toProcess = new List<Case>();
        for (Case c : testCases) {
            toProcess.add(c);
        }

        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(toProcess);
        Test.stopTest();

        // Re-query to verify results
        Map<Id, Case> updatedCases = new Map<Id, Case>([
            SELECT Id, Priority, Status, Description, IsClosed
            FROM Case
            WHERE Id IN :toProcess
        ]);
        String escalationNote = 'Escalated by PG_CaseEscalationService';
        for (Case c : testCases) {
            Case after = updatedCases.get(c.Id);
            if (c.Priority == 'High' && c.IsClosed == false) {
                System.assertEquals('Escalated', after.Status, 'High priority Case should be escalated');
                System.assert(after.Description != null && after.Description.contains(escalationNote),
                    'Description should contain escalation note for High priority Case');
            } else {
                System.assertEquals(c.Status, after.Status, 'Non-high priority Case should remain unchanged');
                System.assertEquals(c.Description, after.Description, 'Description should remain unchanged for non-high priority');
            }
            // Assert no custom fields and only use Id, Priority, Status, Description, IsClosed
        }
    }
}
