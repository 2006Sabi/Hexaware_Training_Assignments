using System;
using System.Collections.Generic;

namespace CustomerDeduplicationApp
{
    public static class CrmService
    {
        public static void AddCustomer(Customer customer, HashSet<Customer> masterSet)
        {
            ArgumentNullException.ThrowIfNull(customer);
            ArgumentNullException.ThrowIfNull(masterSet);

            // checking if email format is valid
            try
            {
                if (!customer.Email.Contains("@"))
                {
                    throw new FormatException("Email address is missing the '@' symbol.");
                }
            }
            catch (FormatException innerEx)
            {
                throw new InvalidCustomerException(
                    $"Customer '{customer.Name}' has an invalid email.",
                    customer.Channel,
                    innerEx);
            }

            Customer cleanCustomer = customer with
            {
                Email = customer.Email.NormalizeEmail(),
                Phone = customer.Phone.MaskPhone(),
                Channel = "Master",
                Score = 0
            };

            bool isAdded = masterSet.Add(cleanCustomer);

            if (!isAdded)
            {
                throw new DuplicateCustomerException(
                    $"{cleanCustomer.Name} ({cleanCustomer.Email}) already exists.",
                    customer.Channel);
            }

            Console.WriteLine($"Added     : {cleanCustomer.Name,-10} | {cleanCustomer.Email,-16} | {cleanCustomer.Phone}");
        }

        public static string RouteCustomer(object recordObject, string[] actions)
        {
            ArgumentNullException.ThrowIfNull(actions);

            // Type pattern
            if (recordObject is not Customer customer)
            {
                return "Error Queue (Not a Customer)";
            }

            // List pattern
            string actionStatus = actions switch
            {
                [] => "Inactive",
                [.., "Checkout"] => "Buying",
                ["AdClick", ..] => "New-Lead",
                _ => "Browsing"
            };

            // Property and relational patterns
            return customer switch
            {
                { Channel: "Web", Score: >= 80 } when actionStatus == "Buying"
                    => "VIP Fast-Track Queue",

                { Score: >= 70 }
                    => "Priority Sales Queue",

                { Score: >= 30 and < 70 }
                    => $"Standard Queue ({actionStatus})",

                { Score: < 30 }
                    => "Low Priority Queue",

                _ => "General Queue"
            };
        }

        private static void CauseDatabaseError()
        {
            throw new Exception("Database connection failed.");
        }

        public static void RethrowGoodWay()
        {
            try
            {
                CauseDatabaseError();
            }
            catch (Exception)
            {
                throw;  
            }
        }

        public static void RethrowBadWay()
        {
            try
            {
                CauseDatabaseError();
            }
            catch (Exception ex)
            {
                throw ex;  
            }
        }
    }
}