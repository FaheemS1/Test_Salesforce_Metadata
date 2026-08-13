/**
 * Target coverage: ~25% (3/12 executable lines covered by CaseUtilityTest)
 * Uncovered: countOpenCases and escalateCase are never called by the test.
 */
public with sharing class CaseUtility {
    public static String getPriorityLabel(String priority) {
        if (priority == 'High') {
            return 'Urgent attention';
        }
        return 'Standard';
    }

    public static Integer countOpenCases(List<Case> cases) {
        Integer openCount = 0;
        for (Case c : cases) {
            if (!c.IsClosed) {
                openCount++;
            }
        }
        return openCount;
    }

    public static void escalateCase(Case c) {
        if (c == null) {
            return;
        }
        c.Priority = 'High';
        c.IsEscalated = true;
    }
}