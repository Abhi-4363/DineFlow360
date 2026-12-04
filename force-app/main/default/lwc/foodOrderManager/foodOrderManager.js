import { LightningElement, wire } from 'lwc';
import getFoodOrders from '@salesforce/apex/FoodOrderController.getFoodOrders';

export default class FoodOrderManager extends LightningElement {
    foodOrders = [];
    error;

    @wire(getFoodOrders)
    wiredOrders({ data, error }) {
        if (data) {
            this.foodOrders = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.foodOrders = [];
        }
    }
}