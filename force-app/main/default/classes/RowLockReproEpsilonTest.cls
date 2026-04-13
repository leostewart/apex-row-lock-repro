@IsTest(IsParallel=false)
private class RowLockReproEpsilonTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.epsilon@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('epsilon', 1000);
    }

    @IsTest
    static void testEpsilonOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'epsilon-%']);
    }

    @IsTest
    static void testEpsilonTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
