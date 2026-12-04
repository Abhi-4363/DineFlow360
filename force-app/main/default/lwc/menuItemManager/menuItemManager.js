import { LightningElement, wire } from 'lwc';
import getMenuItems from '@salesforce/apex/MenuItemController.getMenuItems';

export default class MenuItemManager extends LightningElement {
    menuItems = [];
    error;

    @wire(getMenuItems)
    wiredMenuItems({ data, error }) {
        if (data) {
            this.menuItems = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.menuItems = [];
        }
    }
}