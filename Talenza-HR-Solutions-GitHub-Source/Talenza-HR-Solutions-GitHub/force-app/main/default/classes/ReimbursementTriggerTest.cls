@isTest
public class ReimbursementTriggerTest {

    @isTest
    static void testValidReimbursementRequest() {

        Employee__c emp = new Employee__c(
            Name = 'Test Employee',
            Employee_ID__c = 'TEST200',
            Employee_Email__c = 'test200@example.com'
        );

        insert emp;

        Reimbursement_Request__c req =
            new Reimbursement_Request__c(
                Employee__c = emp.Id,
                Requested_Amount__c = 5000,
                Request_Status__c = 'Draft'
            );

        Test.startTest();
        insert req;
        Test.stopTest();

        System.assertNotEquals(null, req.Id);
    }

    @isTest
    static void testInvalidReimbursementRequest() {

        Employee__c emp = new Employee__c(
            Name = 'Invalid Test Employee',
            Employee_ID__c = 'TEST201',
            Employee_Email__c = 'test201@example.com'
        );

        insert emp;

        Reimbursement_Request__c req =
            new Reimbursement_Request__c(
                Employee__c = emp.Id,
                Requested_Amount__c = 0,
                Request_Status__c = 'Draft'
            );

        Test.startTest();

        try {
            insert req;
            System.assert(false, 'Invalid request should be rejected.');
        } catch (DmlException e) {
            System.assert(
                e.getMessage().contains(
                    'Requested amount must be greater than zero.'
                )
            );
        }

        Test.stopTest();
    }

    @isTest
    static void testRunAsUser() {

        Profile p = [
            SELECT Id
            FROM Profile
            WHERE Name = 'Standard User'
            LIMIT 1
        ];

        User testUser = new User(
            FirstName = 'Test',
            LastName = 'Employee',
            Email = 'runas@example.com',
            Username = 'runas' + System.currentTimeMillis() + '@example.com',
            Alias = 'runas',
            TimeZoneSidKey = 'Asia/Kolkata',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            ProfileId = p.Id
        );

        insert testUser;

        Test.startTest();

        System.runAs(testUser) {
            System.assertEquals(
                testUser.Id,
                UserInfo.getUserId()
            );
        }

        Test.stopTest();
    }
}