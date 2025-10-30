@IsTest
private class AccountControllerTest {
    @IsTest
    static void testGetTopAccounts(){
        List<Account> accts = new List<Account>();
        for(Integer i=0;i<5;i++){
            accts.add(new Account(Name='Test '+i, AnnualRevenue=1000*i));
        }
        insert accts;
        Test.startTest();
        List<Account> result = AccountController.getTopAccounts(3);
        Test.stopTest();
        System.assertEquals(3, result.size(), 'Should limit results');
        System.assert(result[0].AnnualRevenue >= result[1].AnnualRevenue);
    }
}
