public class RowLockReproData {
    public static void createAccounts(String prefix, Integer count) {
        List<Account> accounts = new List<Account>();

        for (Integer index = 0; index < count; index++) {
            accounts.add(new Account(Name = prefix + '-' + index));
        }

        insert accounts;
    }
}
