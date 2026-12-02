
namespace policy
{
    public class TravelPolicy : Policy
    {
        public int TravelDays { get; set; }

        public decimal DestinationRisk { get; set; }

        // Constructor
        public TravelPolicy(
            string policyNumber,
            string policyHolder,
            int travelDays,
            decimal destinationRisk,
            PolicyStatus status = PolicyStatus.Active)
            : base(policyNumber, policyHolder, status)
        {
            TravelDays = travelDays;
            DestinationRisk = destinationRisk;
        }

        // Method Overriding
        public override decimal CalculatePremium()
        {
            return (TravelDays * 500) + DestinationRisk;
        }
    }
}
