public with sharing class RestaurantTableController {

    @AuraEnabled(cacheable=true)
    public static List<Restaurant_Table__c> getRestaurantTables() {
        return [
            SELECT Id, Name, Seating_Capacity__c,
                   Table_Status__c, Location__c, Active__c
            FROM Restaurant_Table__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}