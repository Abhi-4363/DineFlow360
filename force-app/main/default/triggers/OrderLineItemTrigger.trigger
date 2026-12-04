
trigger OrderLineItemTrigger on Order_Line_Item__c (
    after insert,
    after update,
    after delete,
    after undelete
) {
    Set<Id> foodOrderIds = new Set<Id>();

    if (Trigger.isInsert || Trigger.isUpdate || Trigger.isUndelete) {
        for (Order_Line_Item__c item : Trigger.new) {
            if (item.Food_Order__c != null) {
                foodOrderIds.add(item.Food_Order__c);
            }
        }
    }

    if (Trigger.isUpdate || Trigger.isDelete) {
        for (Order_Line_Item__c item : Trigger.old) {
            if (item.Food_Order__c != null) {
                foodOrderIds.add(item.Food_Order__c);
            }
        }
    }

    if (!foodOrderIds.isEmpty()) {
        FoodOrderHandler.recalculateOrderTotals(foodOrderIds);
    }
}
