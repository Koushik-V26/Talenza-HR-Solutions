trigger ReimbursementRequestTrigger on Reimbursement_Request__c (before insert, before update) {

    ReimbursementTriggerHandler.validateRequests(Trigger.new);

}