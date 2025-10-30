public with sharing class AccountController {
    @AuraEnabled(cacheable=true)
    public static List<Account> getTopAccounts(Integer limitSize) {
        Integer l = (limitSize == null || limitSize <= 0) ? 10 : limitSize;
        return [
            SELECT Id, Name, Rating, AnnualRevenue, Account_Score__c
            FROM Account
            ORDER BY AnnualRevenue DESC
            LIMIT :l
        ];
    }
}
