namespace policy
{
    public class HealthPolicy : Policy, IReportable
    {
        public int Age { get; set; }

        public decimal CoverageAmount { get; set; }

        // Constructor
        public HealthPolicy(
            string number,
            string holder,
            int age,
            decimal coverage,
            PolicyStatus status = PolicyStatus.Active)
            : base(number, holder, status)
        {
            Age = age;
            CoverageAmount = coverage;
        }

        // Method overriding
        public override decimal CalculatePremium()
        {
            return (CoverageAmount * 0.02m) + (Age * 100);
        }
    }
}