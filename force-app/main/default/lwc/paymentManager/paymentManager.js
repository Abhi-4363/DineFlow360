import { LightningElement, wire } from 'lwc';
import getPayments from '@salesforce/apex/PaymentController.getPayments';

export default class PaymentManager extends LightningElement {
    payments = [];
    error;

    @wire(getPayments)
    wiredPayments({ data, error }) {
        if (data) {
            this.payments = data;
            this.error = undefined;
        } else if (error) {
            this.payments = [];
            this.error = error;
        }
    }
}