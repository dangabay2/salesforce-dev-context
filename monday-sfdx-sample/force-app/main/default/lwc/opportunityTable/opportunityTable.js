import { LightningElement, wire } from 'lwc';
import getTopAccounts from '@salesforce/apex/AccountController.getTopAccounts';

const COLUMNS = [
  {label:'Name', fieldName:'Name', type:'text'},
  {label:'Rating', fieldName:'Rating', type:'text'},
  {label:'Annual Revenue', fieldName:'AnnualRevenue', type:'currency'},
  {label:'Score', fieldName:'Account_Score__c', type:'number'}
];

export default class OpportunityTable extends LightningElement {
  columns = COLUMNS;
  rows = [];

  @wire(getTopAccounts, { limitSize: 5 })
  wiredAccounts({ error, data }){
    if(data){
      this.rows = data;
    } else if(error){
      // eslint-disable-next-line no-console
      console.error(error);
    }
  }
}
