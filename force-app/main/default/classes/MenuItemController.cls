public with sharing class MenuItemController {

    @AuraEnabled(cacheable=true)
    public static List<Menu_Item__c> getMenuItems() {
        return [
            SELECT Id, Name, Item_Price__c,
                   Item_Category__c, Available__c,
                   Preparation_Time__c
            FROM Menu_Item__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}