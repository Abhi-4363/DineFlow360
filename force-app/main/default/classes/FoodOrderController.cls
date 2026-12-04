public with sharing class FoodOrderController {

    @AuraEnabled(cacheable=true)
    public static List<Food_Order__c> getFoodOrders() {
        return [
            SELECT Id, Name, Order_Status__c,
                   Order_Type__c, Total_Amount__c
            FROM Food_Order__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}