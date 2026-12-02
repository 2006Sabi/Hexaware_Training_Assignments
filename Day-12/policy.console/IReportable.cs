namespace policy
{
    public interface IReportable
    { 
        void GenerateReport()
        {
            Console.WriteLine("Insurance Report Generated Successfully!");
        }
    }
}