@isTest
private class PG_CaseEscalationServiceTest {
    @TestSetup
    private static void setupData() {
        List<Case> testCases = new List<Case>();
        // 100 High priority, 100 Medium priority
        for (Integer i = 1; i <= 200; i++) {
            Case c = new Case();
            if (i <= 100) {
                c.Priority = 'High';
                c.PG_EscalationFlag__c = false;
            } else {
                c.Priority = 'Medium';
                c.PG_EscalationFlag__c = false;
            }
            c.Subject = 'Test Case ' + i;
            testCases.add(c);
        }
        insert testCases;
    }

    @isTest
    private static void testHighPriorityCaseEscalation() {
        List<Case> highCases = [SELECT Id, Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Priority = 'High'];
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(highCases);
        Test.stopTest();
        List<Case> updatedCases = [SELECT PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Priority = 'High'];
        for (Case c : updatedCases) {
            System.assertEquals(true, c.PG_EscalationFlag__c, 'PG_EscalationFlag__c should be true for High priority Case');
            System.assertNotEquals(null, c.PG_SLADeadline__c, 'PG_SLADeadline__c should not be null for High priority Case');
        }
    }

    @isTest
    private static void testMediumPriorityCaseNotEscalated() {
        List<Case> mediumCases = [SELECT Id, Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Priority = 'Medium'];
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(mediumCases);
        Test.stopTest();
        List<Case> checkedCases = [SELECT PG_EscalationFlag__c, PG_SLADeadline__c FROM Case WHERE Priority = 'Medium'];
        for (Case c : checkedCases) {
            System.assertEquals(false, c.PG_EscalationFlag__c, 'PG_EscalationFlag__c should remain false for Medium priority Case');
        }
    }

    @isTest
    private static void testBulkEscalation() {
        List<Case> allCases = [SELECT Id, Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case];
        Test.startTest();
        PG_CaseEscalationService.escalateHighPriorityCases(allCases);
        Test.stopTest();
        Integer highCount = 0;
        Integer mediumCount = 0;
        List<Case> updatedCases = [SELECT Priority, PG_EscalationFlag__c, PG_SLADeadline__c FROM Case];
        for (Case c : updatedCases) {
            if (c.Priority == 'High') {
                highCount++;
                System.assertEquals(true, c.PG_EscalationFlag__c, 'PG_EscalationFlag__c should be true in bulk for High priority');
                System.assertNotEquals(null, c.PG_SLADeadline__c, 'PG_SLADeadline__c should not be null in bulk for High priority');
            }
            if (c.Priority == 'Medium') {
                mediumCount++;
                System.assertEquals(false, c.PG_EscalationFlag__c, 'PG_EscalationFlag__c should remain false in bulk for Medium priority');
            }
        }
        System.assertEquals(100, highCount, 'Should have 100 High priority cases');
        System.assertEquals(100, mediumCount, 'Should have 100 Medium priority cases');
    }
}
