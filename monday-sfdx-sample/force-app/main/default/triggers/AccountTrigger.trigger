trigger AccountTrigger on Account (before insert) {
    if(Trigger.isBefore && Trigger.isInsert){
        TriggerHandler.beforeInsertAccount(Trigger.new);
    }
}
