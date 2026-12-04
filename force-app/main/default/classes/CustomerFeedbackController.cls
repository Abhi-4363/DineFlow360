public with sharing class CustomerFeedbackController {

    @AuraEnabled(cacheable=true)
    public static List<Customer_Feedback__c> getFeedbacks() {
        return [
            SELECT Id, Name, Rating__c,
                   Comments__c, Feedback_Date__c
            FROM Customer_Feedback__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}