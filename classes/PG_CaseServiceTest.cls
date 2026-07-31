@IsTest
private class PG_CaseServiceTest {
    @IsTest
    static void isUrgent_returnsTrueForHighPriority() {
        Case urgent = new Case(Priority = 'High');
        Case normal = new Case(Priority = 'Low');

        System.assertEquals(true, PG_CaseService.isUrgent(urgent));
        System.assertEquals(false, PG_CaseService.isUrgent(normal));
        System.assertEquals(false, PG_CaseService.isUrgent(null));
    }

    @IsTest
    static void applyUrgentSubject_prefixesHighPriorityCases() {
        List<Case> cases = new List<Case>{
            new Case(Subject = 'Fraud report', Priority = 'High'),
            new Case(Subject = 'Routine question', Priority = 'Low'),
            new Case(Subject = null, Priority = 'High')
        };

        Test.startTest();
        PG_CaseService.applyUrgentSubject(cases);
        PG_CaseService.applyUrgentSubject(null);
        PG_CaseService.applyUrgentSubject(new List<Case>());
        Test.stopTest();

        System.assert(
            cases[0].Subject.startsWith(PG_CaseService.URGENT_PREFIX),
            'High priority subject should be prefixed'
        );
        System.assertEquals('Routine question', cases[1].Subject);
        System.assertEquals(PG_CaseService.URGENT_PREFIX.trim(), cases[2].Subject);

        // Idempotent on second apply
        String oncePrefixed = cases[0].Subject;
        PG_CaseService.applyUrgentSubject(cases);
        System.assertEquals(oncePrefixed, cases[0].Subject, 'Prefix should not duplicate');
    }

    @IsTest
    static void escalateCase_setsHighPriorityAndStampsDescription() {
        Case c = new Case(
            Subject = 'Needs review',
            Status = 'New',
            Origin = 'Phone',
            Priority = 'Medium',
            Description = 'Initial notes'
        );
        insert c;

        Test.startTest();
        Case escalated = PG_CaseService.escalateCase(c.Id, 'Public trust impact');
        Test.stopTest();

        System.assertEquals('High', escalated.Priority);
        System.assert(escalated.Subject.startsWith(PG_CaseService.URGENT_PREFIX));
        System.assert(escalated.Description.contains('Escalated: Public trust impact'));
    }

    @IsTest
    static void escalateCase_requiresCaseId() {
        Boolean threw = false;

        Test.startTest();
        try {
            PG_CaseService.escalateCase(null, 'n/a');
            System.assert(false, 'Expected AuraHandledException');
        } catch (AuraHandledException e) {
            threw = true;
        }
        Test.stopTest();

        System.assertEquals(true, threw);
    }

    @IsTest
    static void getOpenUrgentCases_filtersByOrigin() {
        insert new List<Case>{
            new Case(Subject = 'Web urgent', Status = 'New', Origin = 'Web', Priority = 'High'),
            new Case(Subject = 'Phone urgent', Status = 'New', Origin = 'Phone', Priority = 'High'),
            new Case(Subject = 'Web normal', Status = 'New', Origin = 'Web', Priority = 'Low')
        };

        Test.startTest();
        List<Case> webUrgent = PG_CaseService.getOpenUrgentCases('Web');
        List<Case> allUrgent = PG_CaseService.getOpenUrgentCases(null);
        Test.stopTest();

        System.assertEquals(1, webUrgent.size());
        System.assertEquals('Web', webUrgent[0].Origin);
        System.assert(allUrgent.size() >= 2);
    }
}
