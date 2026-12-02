
using System;

namespace policy
{
	public class HomePolicy : Policy
	{
		public decimal PropertyValue { get; set; }

		public decimal SecurityCharges { get; set; }

		public HomePolicy(
			string number,
			string holder,
			decimal propertyValue,
			decimal charges,
			PolicyStatus status = PolicyStatus.Active)
			: base(number, holder, status)
		{
			PropertyValue = propertyValue;
			SecurityCharges = charges;
		}

		public override decimal CalculatePremium()
		{
			return (PropertyValue * 0.01m) + SecurityCharges;
		}

		public override void DisplayPolicy()
		{
			base.DisplayPolicy();

			Console.WriteLine($"Property Value : {PropertyValue}");
			Console.WriteLine($"Security Charges: {SecurityCharges}");
			Console.WriteLine($"Total Premium  : {CalculatePremium()}");
		}
	}
}
