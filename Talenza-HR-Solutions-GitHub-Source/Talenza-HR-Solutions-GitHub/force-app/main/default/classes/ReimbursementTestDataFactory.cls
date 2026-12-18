@isTest
public class ReimbursementTestDataFactory {

    public static Employee__c createEmployee(Integer indexValue) {

        Employee__c emp = new Employee__c(
            Name = 'Test Employee ' + indexValue,
            Employee_ID__c = 'EMPTEST' + indexValue,
            Employee_Email__c = 'test' + indexValue + '@example.com'
        );

        insert emp;
        return emp;
    }

    public static Reimbursement_Request__c createRequest(
        Id employeeId,
        Decimal amount
    ) {
        Reimbursement_Request__c req =
            new Reimbursement_Request__c(
                Employee__c = employeeId,
                Requested_Amount__c = amount,
                Request_Status__c = 'Draft'
            );

        insert req;
        return req;
    }
}