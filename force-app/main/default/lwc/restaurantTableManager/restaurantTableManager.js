import { LightningElement, wire } from 'lwc';
import getRestaurantTables from '@salesforce/apex/RestaurantTableController.getRestaurantTables';

export default class RestaurantTableManager extends LightningElement {
    restaurantTables = [];
    error;

    @wire(getRestaurantTables)
    wiredTables({ data, error }) {
        if (data) {
            this.restaurantTables = data;
            this.error = undefined;
        } else if (error) {
            this.restaurantTables = [];
            this.error = error;
        }
    }
}