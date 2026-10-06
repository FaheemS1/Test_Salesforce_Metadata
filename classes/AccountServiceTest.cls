/**
 * Covers every branch of AccountService -> expected coverage: 100%
 */
@IsTest
private class AccountServiceTest {
    @IsTest
    static void testBuildDisplayNameAllBranches() {
        System.assertEquals('Unknown Account', AccountService.buildDisplayName(null, 'Gold'));
        System.assertEquals('Unknown Account', AccountService.buildDisplayName('', null));
        System.assertEquals('Acme - Gold', AccountService.buildDisplayName('Acme', 'Gold'));
        System.assertEquals('Acme', AccountService.buildDisplayName('Acme', 'Silver'));
    }

    @IsTest
    static void testScoreAccountAllBranches() {
        System.assertEquals(0, AccountService.scoreAccount(null));
        System.assertEquals(0, AccountService.scoreAccount(-5));
        System.assertEquals(100, AccountService.scoreAccount(2000000));
        System.assertEquals(50, AccountService.scoreAccount(500000));
    }
}