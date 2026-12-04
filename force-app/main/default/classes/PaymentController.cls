public with sharing class PaymentController {

    @AuraEnabled(cacheable=true)
    public static List<Payment__c> getPayments() {
        return [
            SELECT Id, Name, Amount_Paid__c,
                   Payment_Method__c, Payment_Status__c
            FROM Payment__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}