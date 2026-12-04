
public class ReservationHandler {

    public static void validateReservations(
        List<Reservation__c> reservations
    ) {

        if (reservations == null || reservations.isEmpty()) {
            return;
        }

        Set<Id> tableIds = new Set<Id>();

        for (Reservation__c reservation : reservations) {
            if (reservation.Restaurant_Table__c != null) {
                tableIds.add(reservation.Restaurant_Table__c);
            }
        }

        if (tableIds.isEmpty()) {
            return;
        }

        Map<Id, Restaurant_Table__c> tableMap =
            new Map<Id, Restaurant_Table__c>([
                SELECT Id, Active__c, Seating_Capacity__c
                FROM Restaurant_Table__c
                WHERE Id IN :tableIds
            ]);

        for (Reservation__c reservation : reservations) {

            if (reservation.Restaurant_Table__c == null) {
                continue;
            }

            Restaurant_Table__c tableRecord =
                tableMap.get(reservation.Restaurant_Table__c);

            if (tableRecord == null) {
                reservation.addError(
                    'The selected restaurant table could not be found.'
                );
                continue;
            }

            if (tableRecord.Active__c == false) {
                reservation.addError(
                    'This restaurant table is inactive and cannot be reserved.'
                );
                continue;
            }

            if (reservation.Guest_Count__c != null &&
                tableRecord.Seating_Capacity__c != null &&
                reservation.Guest_Count__c >
                tableRecord.Seating_Capacity__c) {

                reservation.addError(
                    'Guest count cannot exceed the selected table seating capacity.'
                );
            }
        }
    }
}
