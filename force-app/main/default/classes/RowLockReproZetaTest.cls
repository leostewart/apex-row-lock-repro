@IsTest(IsParallel=false)
private class RowLockReproZetaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.zeta@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('zeta', 1000);
    }

    @IsTest
    static void testZetaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'zeta-%']);
    }

    @IsTest
    static void testZetaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
