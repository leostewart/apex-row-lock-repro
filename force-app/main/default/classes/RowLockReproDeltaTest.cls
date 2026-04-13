@IsTest(IsParallel=false)
private class RowLockReproDeltaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.delta@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('delta', 1000);
    }

    @IsTest
    static void testDeltaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'delta-%']);
    }

    @IsTest
    static void testDeltaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
