public with sharing class TriggerHandler {
    public static void beforeInsertAccount(List<Account> newList){
        for(Account acc : newList){
            if(acc.Account_Score__c == null){
                acc.Account_Score__c = 50;
            }
        }
    }
}
