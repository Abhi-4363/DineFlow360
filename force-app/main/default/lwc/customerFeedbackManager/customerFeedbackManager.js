import { LightningElement, wire } from 'lwc';
import getFeedbacks from '@salesforce/apex/CustomerFeedbackController.getFeedbacks';

export default class CustomerFeedbackManager extends LightningElement {
    feedbacks = [];
    error;

    @wire(getFeedbacks)
    wiredFeedbacks({ data, error }) {
        if (data) {
            this.feedbacks = data;
            this.error = undefined;
        } else if (error) {
            this.feedbacks = [];
            this.error = error;
        }
    }
}