@IsTest
private class PG_CaseTriggerTest {
    @IsTest
    static void beforeInsert_tagsHighPriorityAndWebIntake() {
        Case c = new Case(
            Subject = 'Anonymous tip',
            Status = 'New',
            Origin = 'Web',
            Priority = 'High'
        );

        Test.startTest();
        insert c;
        Test.stopTest();

        Case inserted = [
            SELECT Subject, Description, Priority, Origin
            FROM Case
            WHERE Id = :c.Id
        ];

        System.assert(
            inserted.Subject.startsWith(PG_CaseService.URGENT_PREFIX),
            'Trigger should prefix High priority Subject'
        );
        System.assert(
            inserted.Description != null && inserted.Description.contains('PG intake channel: Web'),
            'Trigger should stamp Web intake'
        );
    }

    @IsTest
    static void beforeUpdate_appliesUrgentPrefixWhenPriorityBecomesHigh() {
        Case c = new Case(
            Subject = 'Follow up',
            Status = 'New',
            Origin = 'Phone',
            Priority = 'Low'
        );
        insert c;

        Test.startTest();
        c.Priority = 'High';
        c.Origin = 'Web';
        update c;
        Test.stopTest();

        Case updated = [
            SELECT Subject, Description, Priority, Origin
            FROM Case
            WHERE Id = :c.Id
        ];

        System.assert(updated.Subject.startsWith(PG_CaseService.URGENT_PREFIX));
        System.assert(updated.Description.contains('PG intake channel: Web'));
    }

    @IsTest
    static void beforeInsert_skipsNonUrgentNonWebCases() {
        Case c = new Case(
            Subject = 'General inquiry',
            Status = 'New',
            Origin = 'Phone',
            Priority = 'Low',
            Description = 'No stamp expected'
        );

        Test.startTest();
        insert c;
        Test.stopTest();

        Case inserted = [SELECT Subject, Description FROM Case WHERE Id = :c.Id];
        System.assertEquals('General inquiry', inserted.Subject);
        System.assertEquals('No stamp expected', inserted.Description);
    }
}
