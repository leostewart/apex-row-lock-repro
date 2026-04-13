@IsTest(IsParallel=false)
private class RowLockReproGammaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.gamma@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('gamma', 1000);
    }

    @IsTest
    static void testGammaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'gamma-%']);
    }

    @IsTest
    static void testGammaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
