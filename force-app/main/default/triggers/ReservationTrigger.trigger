
trigger ReservationTrigger on Reservation__c (
    before insert,
    before update
) {
    if (Trigger.isBefore) {
        ReservationHandler.validateReservations(Trigger.new);
    }
}
    