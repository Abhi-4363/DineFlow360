
public class FoodOrderHandler {

    public static void recalculateOrderTotals(Set<Id> foodOrderIds) {

        if (foodOrderIds == null || foodOrderIds.isEmpty()) {
            return;
        }

        Map<Id, Decimal> orderTotals = new Map<Id, Decimal>();

        for (AggregateResult result : [
            SELECT Food_Order__c,
                   SUM(orgfarm_c3f2ae7096_dev_ed_develop_my_sal__c) total
            FROM Order_Line_Item__c
            WHERE Food_Order__c IN :foodOrderIds
            GROUP BY Food_Order__c
        ]) {
            orderTotals.put(
                (Id) result.get('Food_Order__c'),
                (Decimal) result.get('total')
            );
        }

        List<Food_Order__c> ordersToUpdate = new List<Food_Order__c>();

        for (Food_Order__c orderRecord : [
            SELECT Id, Total_Amount__c, Apex_Validation_Bypass__c
            FROM Food_Order__c
            WHERE Id IN :foodOrderIds
        ]) {

            Decimal newTotal = orderTotals.containsKey(orderRecord.Id)
                ? orderTotals.get(orderRecord.Id)
                : 0;

            Boolean bypassRequired = (newTotal == 0);

            if (orderRecord.Total_Amount__c != newTotal ||
                orderRecord.Apex_Validation_Bypass__c != bypassRequired) {

                orderRecord.Total_Amount__c = newTotal;
                orderRecord.Apex_Validation_Bypass__c = bypassRequired;
                ordersToUpdate.add(orderRecord);
            }
        }

        if (!ordersToUpdate.isEmpty()) {
            update ordersToUpdate;
        }
    }
}
