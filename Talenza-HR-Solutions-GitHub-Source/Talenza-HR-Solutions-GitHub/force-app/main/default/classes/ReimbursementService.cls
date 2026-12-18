public class ReimbursementService {

    public static Decimal calculateApprovedAmount(
        Decimal requestedAmount,
        Decimal approvalPercentage
    ) {
        if (requestedAmount == null || requestedAmount <= 0) {
            return 0;
        }

        if (approvalPercentage == null ||
            approvalPercentage < 0 ||
            approvalPercentage > 100) {
            return 0;
        }

        return requestedAmount * approvalPercentage / 100;
    }

    public static Boolean isValidRequest(
        Decimal requestedAmount,
        Decimal approvedAmount
    ) {
        return requestedAmount != null &&
               requestedAmount > 0 &&
               (approvedAmount == null ||
                (approvedAmount >= 0 &&
                 approvedAmount <= requestedAmount));
    }
}