/**
 * Service helpers for PG_RiskFactor__c create and review operations.
 */
public with sharing class PG_RiskFactorService {
    /**
     * Creates a risk factor for the given Case.
     */
    public static PG_RiskFactor__c createRiskFactor(
        Id caseId,
        String factorKey,
        Decimal aiScore,
        String aiExplanation
    ) {
        if (caseId == null) {
            throw new AuraHandledException('Case Id is required.');
        }

        PG_RiskFactor__c riskFactor = new PG_RiskFactor__c(
            Case__c = caseId,
            FactorKey__c = factorKey,
            AIScore__c = aiScore,
            AIExplanation__c = aiExplanation,
            Reviewed__c = false,
            Edited__c = false
        );
        insert riskFactor;
        return riskFactor;
    }

    /**
     * Marks a risk factor as reviewed by an analyst.
     */
    public static PG_RiskFactor__c markAsReviewed(
        Id riskFactorId,
        Decimal analystScore,
        String analystExplanation,
        String analystById,
        String analystByName
    ) {
        if (riskFactorId == null) {
            throw new AuraHandledException('Risk Factor Id is required.');
        }

        PG_RiskFactor__c riskFactor = [
            SELECT Id, Reviewed__c, ReviewedAt__c, AnalystScore__c,
                   AnalystExplanation__c, AnalystById__c, AnalystByName__c, Edited__c
            FROM PG_RiskFactor__c
            WHERE Id = :riskFactorId
            LIMIT 1
        ];

        Boolean scoreChanged =
            riskFactor.AnalystScore__c != analystScore ||
            riskFactor.AnalystExplanation__c != analystExplanation;

        riskFactor.AnalystScore__c = analystScore;
        riskFactor.AnalystExplanation__c = analystExplanation;
        riskFactor.AnalystById__c = analystById;
        riskFactor.AnalystByName__c = analystByName;
        riskFactor.Reviewed__c = true;
        riskFactor.ReviewedAt__c = System.now();
        riskFactor.Edited__c = scoreChanged;

        update riskFactor;
        return riskFactor;
    }

    /**
     * Returns risk factors for a Case ordered by Factor Key.
     */
    public static List<PG_RiskFactor__c> getRiskFactorsByCase(Id caseId) {
        if (caseId == null) {
            return new List<PG_RiskFactor__c>();
        }

        return [
            SELECT Id, Name, FactorKey__c, AIScore__c, AnalystScore__c,
                   Reviewed__c, ReviewedAt__c, Edited__c
            FROM PG_RiskFactor__c
            WHERE Case__c = :caseId
            ORDER BY FactorKey__c
        ];
    }
}
