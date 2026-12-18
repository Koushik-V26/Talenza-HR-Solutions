public with sharing class ReimbursementSummaryController {

    public class Summary {
        @AuraEnabled public Integer totalRequests;
        @AuraEnabled public Decimal totalRequested;
        @AuraEnabled public Decimal totalApproved;
    }

    @AuraEnabled(cacheable=true)
    public static Summary getSummary() {

        AggregateResult result = [
            SELECT COUNT(Id) total,
                   SUM(Requested_Amount__c) requested,
                   SUM(Approved_Amount__c) approved
            FROM Reimbursement_Request__c
        ];

        Summary data = new Summary();

        data.totalRequests = (Integer) result.get('total');
        data.totalRequested =
            (Decimal) result.get('requested');
        data.totalApproved =
            (Decimal) result.get('approved');

        return data;
    }
}