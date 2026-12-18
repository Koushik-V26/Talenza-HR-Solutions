public class ReimbursementTriggerHandler {

    public static void validateRequests(
        List<Reimbursement_Request__c> requests
    ) {
        for (Reimbursement_Request__c req : requests) {
            if (req.Requested_Amount__c == null ||
                req.Requested_Amount__c <= 0) {
                req.addError('Requested amount must be greater than zero.');
            }
        }
    }
}