public with sharing class ReservationController {

    @AuraEnabled(cacheable=true)
    public static List<Reservation__c> getReservations() {
        return [
            SELECT Id, Name, Reservation_Date_Time__c,
                   Guest_Count__c, Reservation_Status__c
            FROM Reservation__c
            ORDER BY CreatedDate DESC
            LIMIT 100
        ];
    }
}