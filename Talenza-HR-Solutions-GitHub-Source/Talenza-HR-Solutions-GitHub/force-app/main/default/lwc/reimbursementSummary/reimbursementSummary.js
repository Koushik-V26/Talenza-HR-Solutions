import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getSummary from '@salesforce/apex/ReimbursementSummaryController.getSummary';

export default class ReimbursementSummary extends LightningElement {

    summary;
    error;
    isLoading = true;
    wiredResult;

    @wire(getSummary)
    wiredSummary(result) {
        this.wiredResult = result;
        const { data, error } = result;

        this.isLoading = false;

        if (data) {
            this.summary = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.summary = undefined;
        }
    }

    get hasData() {
        return this.summary && this.summary.totalRequests > 0;
    }

    get hasNoData() {
        return !this.isLoading && !this.error && !this.hasData;
    }

    async handleRefresh() {
        this.isLoading = true;

        try {
            await refreshApex(this.wiredResult);

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Reimbursement summary refreshed successfully.',
                    variant: 'success'
                })
            );
        } catch (error) {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: 'Unable to refresh reimbursement summary.',
                    variant: 'error'
                })
            );
        } finally {
            this.isLoading = false;
        }
    }
}