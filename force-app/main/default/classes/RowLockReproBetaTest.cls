@IsTest(IsParallel=false)
private class RowLockReproBetaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.beta@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('beta', 1000);
    }

    @IsTest
    static void testBetaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'beta-%']);
    }

    @IsTest
    static void testBetaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
