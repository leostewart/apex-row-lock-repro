@IsTest(IsParallel=false)
private class RowLockReproEtaTest {
    static {
        update new User(Id = UserInfo.getUserId(), Email = 'row.lock.eta@gmail.com');
    }

    @TestSetup
    static void setup() {
        RowLockReproData.createAccounts('eta', 1000);
    }

    @IsTest
    static void testEtaOne() {
        System.assertEquals(1000, [SELECT COUNT() FROM Account WHERE Name LIKE 'eta-%']);
    }

    @IsTest
    static void testEtaTwo() {
        System.assertNotEquals(null, UserInfo.getUserId());
    }
}
