namespace policy
{
    public abstract class Policy
    {
        // Private field
        private string policyNumber = "";

        // Property with validation
        public string PolicyNumber
        {
            get
            {
                return policyNumber;
            }
            set
            {
                if (!string.IsNullOrWhiteSpace(value))
                {
                    policyNumber = value;
                }
                else
                {
                    Console.WriteLine("Invalid Policy Number!");
                }
            }
        }

        // Auto properties
        public string PolicyHolder { get; set; }

        public PolicyStatus Status { get; set; }

        // Static variable
        public static int PolicyCounter = 0;

        // Constructor
        public Policy(string number, string holder, PolicyStatus status)
        {
            PolicyNumber = number;
            PolicyHolder = holder;
            Status = status;

            PolicyCounter++;
        }

        // Abstract method
        public abstract decimal CalculatePremium();

        // Normal method
        public virtual void DisplayPolicy()
        {
            Console.WriteLine("Policy Number: " + PolicyNumber);
            Console.WriteLine("Policy Holder: " + PolicyHolder);
            Console.WriteLine("Status: " + Status);
            Console.WriteLine("Premium: Rs." + CalculatePremium());
        }
    }
}