namespace policy
{
    public class MotorPolicy(
        string number,
        string holder,
        decimal vehicleValue,
        decimal riskPercentage,
        PolicyStatus status = PolicyStatus.Active)
        : Policy(number, holder, status), IReportable
    {
        public decimal VehicleValue { get; set; } = vehicleValue;

        public decimal RiskPercentage { get; set; } = riskPercentage;

        public override decimal CalculatePremium()
        {
            return VehicleValue * RiskPercentage / 100;
        }
    }
}