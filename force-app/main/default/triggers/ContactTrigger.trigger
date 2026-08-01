trigger ContactTrigger on Contact (before insert) {
    if (Trigger.isBefore && Trigger.isInsert) {
        ContactTriggerHandler.validateEmail(Trigger.new);
    }
}