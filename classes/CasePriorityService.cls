public with sharing class CasePriorityService {
    /**
     * Processes a list of Case records to update Priority field:
     * - If Status is 'New' and Description contains 'urgent': Priority = 'High'
     * - If Status is 'New' and Description does not contain 'urgent' or Description is blank: Priority = 'Medium'
     * - If Status is not 'New': do not change Priority
     *
     * Handles null values, does not perform SOQL/DML in loops,
     * ensures bulk safety, and enforces CRUD/FLS.
     *
     * @param cases List of Case records to process (insert or update context)
     */
    public static void processCases(List<Case> cases) {
        if (cases == null || cases.isEmpty()) {
            return;
        }
        // Enforce FLS and filter only writable records
        List<Case> writableCases = (List<Case>) Security.stripInaccessible(AccessType.UPDATABLE, cases).getRecords();
        List<Case> toUpdate = new List<Case>();
        for (Case c : writableCases) {
            if (c == null) continue;
            // Only process when Status is 'New'
            if (c.Status == 'New') {
                if (c.Description != null && c.Description.toLowerCase().contains('urgent')) {
                    if (c.Priority != 'High') {
                        c.Priority = 'High';
                        toUpdate.add(c);
                    }
                } else {
                    if (c.Priority != 'Medium') {
                        c.Priority = 'Medium';
                        toUpdate.add(c);
                    }
                }
            }
            // If Status is not 'New', do not change Priority
        }
        if (!toUpdate.isEmpty()) {
            update toUpdate;
        }
    }
}
