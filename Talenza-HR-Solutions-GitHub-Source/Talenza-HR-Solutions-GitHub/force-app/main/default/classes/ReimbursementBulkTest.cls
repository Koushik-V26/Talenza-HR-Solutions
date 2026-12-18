@isTest
public class ReimbursementBulkTest {

    @isTest
    static void testBulkReimbursementRequests() {

        Employee__c emp =
            ReimbursementTestDataFactory.createEmployee(300);

        List<Reimbursement_Request__c> requests =
            new List<Reimbursement_Request__c>();

        for (Integer i = 1; i <= 200; i++) {
            requests.add(
                new Reimbursement_Request__c(
                    Employee__c = emp.Id,
                    Requested_Amount__c = 5000,
                    Request_Status__c = 'Draft'
                )
            );
        }

        Test.startTest();
        insert requests;
        Test.stopTest();

        System.assertEquals(200, requests.size());

        System.assertEquals(
            200,
            [SELECT COUNT() FROM Reimbursement_Request__c
             WHERE Employee__c = :emp.Id]
        );
    }
}