@IsTest(IsParallel=false)
private class RowLockReproAlphaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.alpha@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('alpha', 1000);
    }

    @IsTest
    static void testAlphaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'alpha-%']);
    }

    @IsTest
    static void testAlphaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
