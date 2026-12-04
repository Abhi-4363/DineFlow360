
trigger PaymentTrigger on Payment__c (
    before insert,
    before update
) {
    if (Trigger.isBefore) {
        PaymentHandler.validatePayments(Trigger.new);
    }
}
