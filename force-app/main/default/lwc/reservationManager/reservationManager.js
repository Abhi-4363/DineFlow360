import { LightningElement, wire } from 'lwc';
import getReservations from '@salesforce/apex/ReservationController.getReservations';

export default class ReservationManager extends LightningElement {
    reservations = [];
    error;

    @wire(getReservations)
    wiredReservations({ data, error }) {
        if (data) {
            this.reservations = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.reservations = [];
        }
    }
}