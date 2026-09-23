@isTest
private class PG_CaseEscalationServiceTest {
    @TestSetup
    private static void setupData() {
        // Create mixed Cases: half high priority open, half other priority/closed
        List<Case> casesToInsert = new List<Case>();
        Integer halfCount = 100;
        for (Integer i=0; i<halfCount; i++) {
            casesToInsert.add(new Case(
                Priority = 'High',
                Status = 'New',
                Description = 'Case ' + i
            ));
        }
        for (Integer i=0; i<halfCount; i++) {
            casesToInsert.add(new Case(
                Priority = (i % 2 == 0) ? 'Medium' : 'Low',
                Status = 'New',
                Description = 'Case ' + (i + halfCount)
            ));
        }
        // Add a few already closed high-priority Cases — should not be escalated
        casesToInsert.add(new Case(
            Priority = 'High',
            Status = 'Closed',
            Description = 'Already closed high-priority case'
        ));
        insert casesToInsert;
    }

    @isTest
    private static void positiveScenario1() {
        // Query all Cases created in @TestSetup
        List<Case> testCases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case];
        List<Case> inputCases = new List<Case>();
        // Make a shallow clone, simulating input as if from controller or trigger
        for (Case c : testCases) {
            inputCases.add(new Case(
                Id = c.Id,
                Priority = c.Priority,
                Status = c.Status,
                Description = c.Description,
                IsClosed = c.IsClosed
            ));
        }
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(inputCases);
        Test.stopTest();
        // Requery and assert
        List<Case> postUpdateCases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case];
        for (Case c : postUpdateCases) {
            if (c.Priority == 'High' && c.IsClosed == false) {
                System.assertEquals('Escalated', c.Status, 'High priority open Case must be escalated');
                System.assert(
                    c.Description != null &&
                    c.Description.contains('Escalated by PG_CaseEscalationService'),
                    'Description must contain escalation note'
                );
            } else {
                // Non-high-priority or closed Cases should not be updated to 'Escalated'
                System.assertNotEquals('Escalated', c.Status, 'Non-high or closed Case must not be escalated');
            }
        }
    }
}
