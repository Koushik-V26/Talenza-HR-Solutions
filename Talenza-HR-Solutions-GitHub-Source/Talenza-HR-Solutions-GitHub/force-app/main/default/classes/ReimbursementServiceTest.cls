@isTest
public class ReimbursementServiceTest {

    @isTest
    static void testApprovedAmount() {

        Decimal result =
            ReimbursementService.calculateApprovedAmount(5000, 80);

        System.assertEquals(4000, result);
    }

    @isTest
    static void testValidRequest() {

        Boolean result =
            ReimbursementService.isValidRequest(5000, 4000);

        System.assertEquals(true, result);
    }

    @isTest
    static void testInvalidRequest() {

        Boolean result =
            ReimbursementService.isValidRequest(5000, 6000);

        System.assertEquals(false, result);
    }
}