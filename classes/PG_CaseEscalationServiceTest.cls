@isTest
private class PG_CaseEscalationServiceTest {
    @TestSetup
    private static void setupData() {
        // Create high-priority, open case
        Case highPriorityCase = new Case(Priority = 'High', Status = 'New', Description = 'Initial high');
        insert highPriorityCase;

        // Create non-high priority case
        Case normalPriorityCase = new Case(Priority = 'Medium', Status = 'New', Description = 'Initial medium');
        insert normalPriorityCase;
    }

    @isTest
    private static void positiveScenario_HighPriorityCaseEscalated() {
        List<Case> cases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Priority = 'High' AND Status = 'New' LIMIT 1 WITH USER_MODE];
        System.assertEquals(1, cases.size());
        Case testCase = cases[0];
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(new List<Case>{testCase});
        Test.stopTest();
        Case updatedCase = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Id = :testCase.Id WITH USER_MODE];
        System.assertEquals('Escalated', updatedCase.Status, 'High priority case should be escalated');
        System.assert(updatedCase.Description != null && updatedCase.Description.contains('Escalated by PG_CaseEscalationService'), 'Description should include escalation note');
        System.assertEquals('High', updatedCase.Priority, 'Priority should remain High');
        System.assertEquals(false, updatedCase.IsClosed, 'Case should remain open');
    }

    @isTest
    private static void negativeScenario_NonHighPriorityCaseNotUpdated() {
        List<Case> cases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Priority != 'High' LIMIT 1 WITH USER_MODE];
        System.assertEquals(1, cases.size());
        Case testCase = cases[0];
        String descBefore = testCase.Description;
        String statusBefore = testCase.Status;
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(new List<Case>{testCase});
        Test.stopTest();
        Case afterCase = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Id = :testCase.Id WITH USER_MODE];
        System.assertEquals(statusBefore, afterCase.Status, 'Non-high priority case status should not change');
        System.assertEquals(descBefore, afterCase.Description, 'Non-high priority case description should not change');
        System.assertEquals(testCase.Priority, afterCase.Priority, 'Priority remains unchanged');
        System.assertEquals(testCase.IsClosed, afterCase.IsClosed, 'IsClosed remains unchanged');
    }

    @isTest
    private static void bulkScenario_200Cases() {
        List<Case> bulkCases = new List<Case>();
        for (Integer i = 0; i < 200; i++) {
            bulkCases.add(new Case(
                Priority = Math.mod(i, 2) == 0 ? 'High' : 'Medium',
                Status = 'New',
                Description = 'Bulk ' + i
            ));
        }
        insert bulkCases;

        List<Case> testCases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Status = 'New' ORDER BY CreatedDate ASC WITH USER_MODE];

        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(testCases);
        Test.stopTest();

        List<Case> afterCases = [SELECT Id, Priority, Status, Description, IsClosed FROM Case WHERE Id IN :testCases WITH USER_MODE];

        Integer escalatedCount = 0;
        for (Case c : afterCases) {
            if (c.Priority == 'High' && !c.IsClosed) {
                System.assertEquals('Escalated', c.Status, 'High priority bulk case should be escalated');
                System.assert(c.Description != null && c.Description.contains('Escalated by PG_CaseEscalationService'), 'Bulk escalation note should exist');
                escalatedCount++;
            } else {
                System.assertEquals('New', c.Status, 'Non-high priority case status should not change');
            }
        }
        System.assertEquals(100, escalatedCount, 'Exactly 100 high priority cases should be escalated out of 200');
    }
}
