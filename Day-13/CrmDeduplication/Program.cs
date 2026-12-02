using System;
using System.Collections.Generic;

namespace CustomerDeduplicationApp
{
    class Program
    {
        static void Main(string[] args)
        {
            Console.WriteLine("Customer Master De-duplication");
            Console.WriteLine("------------------------------");

            List<Customer> incomingCustomers = new List<Customer>
            {
                new Customer("John Doe", " JOHN@gmail.com ", "123-456-7890", "Web", 85),
                new Customer("John Doe", "john@GMAIL.com", "123 456 7890", "Mobile", 50),
                new Customer("Sarah Lee", "sarah@yahoo.com", "987-654-3210", "Store", 45),
                new Customer("John Doe", "John@Gmail.com", "1234567890", "Store", 90),
                new Customer("Bad User", "invalid-email", "555-111-2222", "Web", 10)
            };

            HashSet<Customer> masterCustomers = new HashSet<Customer>();

            foreach (Customer customer in incomingCustomers)
            {
                try
                {
                    CrmService.AddCustomer(customer, masterCustomers);
                }
                catch (CrmException ex) when (ex.Channel == "Web")
                {
                    Console.WriteLine($"Web Error : {ex.Message}");
                    if (ex.InnerException != null)
                    {
                        Console.WriteLine($"  Reason  : {ex.InnerException.Message}");
                    }
                }
                catch (DuplicateCustomerException ex)
                {
                    Console.WriteLine($"Duplicate : Skipped from {ex.Channel,-6} -> {ex.Message}");
                }
                catch (CrmException ex)
                {
                    Console.WriteLine($"CRM Error : {ex.Message}");
                }
            }

            Console.WriteLine($"\nSummary   : {incomingCustomers.Count} records received, {masterCustomers.Count} unique customers saved.\n");

            Console.WriteLine("Customer Queue Routing");
            Console.WriteLine("----------------------");

            Customer john = incomingCustomers[0];
            Customer sarah = incomingCustomers[2];

            Console.WriteLine("John      : " + CrmService.RouteCustomer(john, new[] { "Login", "Cart", "Checkout" }));
            Console.WriteLine("Sarah     : " + CrmService.RouteCustomer(sarah, new[] { "AdClick", "ViewPage" }));
            Console.WriteLine("Inactive  : " + CrmService.RouteCustomer(sarah, new string[] { }));
            Console.WriteLine("Invalid   : " + CrmService.RouteCustomer("RandomText", new string[] { }));

            Console.WriteLine("\nStack Trace Comparison (throw vs throw ex)");
            Console.WriteLine("------------------------------------------");

            try
            {
                CrmService.RethrowGoodWay();
            }
            catch (Exception ex)
            {
                Console.WriteLine("1. Using 'throw' (preserves original error location):");
                Console.WriteLine(ex.StackTrace);
            }

            try
            {
                CrmService.RethrowBadWay();
            }
            catch (Exception ex)
            {
                Console.WriteLine("\n2. Using 'throw ex' (resets stack trace and hides original error):");
                Console.WriteLine(ex.StackTrace);
            }
        }
    }
}