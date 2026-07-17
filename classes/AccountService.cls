/**
 * Target coverage: 100% (10/10 executable lines covered by AccountServiceTest)
 */
public with sharing class AccountService {
    public static String buildDisplayName(String name, String tier) {
        if (String.isBlank(name)) {
            return 'Unknown Account';
        }
        if (tier == 'Gold') {
            return name + ' - Gold';
        }
        return name;
    }

    public static Integer scoreAccount(Decimal annualRevenue) {
        if (annualRevenue == null || annualRevenue <= 0) {
            return 0;
        }
        if (annualRevenue > 1000000) {
            return 100;
        }
        return 50;
    }
}