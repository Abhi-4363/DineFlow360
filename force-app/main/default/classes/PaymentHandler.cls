
public class PaymentHandler {

    public static void validatePayments(List<Payment__c> payments) {

        if (payments == null || payments.isEmpty()) {
            return;
        }

        Set<Id> foodOrderIds = new Set<Id>();
        Set<Id> currentPaymentIds = new Set<Id>();

        for (Payment__c payment : payments) {

            if (payment.Food_Order__c != null) {
                foodOrderIds.add(payment.Food_Order__c);
            }

            if (payment.Id != null) {
                currentPaymentIds.add(payment.Id);
            }
        }

        if (foodOrderIds.isEmpty()) {
            return;
        }

        Map<Id, Food_Order__c> orderMap =
            new Map<Id, Food_Order__c>([
                SELECT Id, Total_Amount__c
                FROM Food_Order__c
                WHERE Id IN :foodOrderIds
            ]);

        Map<Id, Decimal> paidTotals = new Map<Id, Decimal>();

        for (AggregateResult result : [
            SELECT Food_Order__c, SUM(Amount_Paid__c) totalPaid
            FROM Payment__c
            WHERE Food_Order__c IN :foodOrderIds
            AND Payment_Status__c = 'Successful'
            AND Id NOT IN :currentPaymentIds
            GROUP BY Food_Order__c
        ]) {
            paidTotals.put(
                (Id) result.get('Food_Order__c'),
                (Decimal) result.get('totalPaid')
            );
        }

        for (Payment__c payment : payments) {

            if (payment.Payment_Status__c != 'Successful' ||
                payment.Food_Order__c == null ||
                payment.Amount_Paid__c == null) {
                continue;
            }

            Food_Order__c relatedOrder =
                orderMap.get(payment.Food_Order__c);

            if (relatedOrder == null) {
                payment.addError(
                    'The related Food Order could not be found.'
                );
                continue;
            }

            Decimal alreadyPaid = paidTotals.containsKey(payment.Food_Order__c)
                ? paidTotals.get(payment.Food_Order__c)
                : 0;

            Decimal newPaidTotal = alreadyPaid + payment.Amount_Paid__c;

            if (newPaidTotal > relatedOrder.Total_Amount__c) {
                payment.addError(
                    'Successful payments cannot exceed the Food Order total amount.'
                );
            } else {
                paidTotals.put(payment.Food_Order__c, newPaidTotal);
            }
        }
    }
}
