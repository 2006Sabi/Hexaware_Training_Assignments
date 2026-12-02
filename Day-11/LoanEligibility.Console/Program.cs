using System;

namespace LoanEligibility.ConsoleApp
{
    internal class Program
    {
        static void Main(string[] args)
        {
            #region Assignment 2
                       Console.WriteLine("Loan Eligibility Engine (6 - Evaluation Rules)\n");

                       Console.Write("Applicant Name: ");
                       string name = Console.ReadLine() ?? "Applicant";

                       Console.Write("Age: ");
                       int age = Convert.ToInt32(Console.ReadLine());

                       Console.Write("Employment Type (Salaried / Self-Employed / Unemployed): ");
                       string employmentType = (Console.ReadLine() ?? "").Trim();

                       Console.Write("Monthly Net Income: ");
                       decimal monthlyIncome = Convert.ToDecimal(Console.ReadLine());

                       Console.Write("Existing Monthly EMI: ");
                       decimal existingEMI = Convert.ToDecimal(Console.ReadLine());

                       Console.Write("Proposed New Loan EMI: ");
                       decimal proposedEMI = Convert.ToDecimal(Console.ReadLine());

                       Console.Write("Number of Active Existing Loans: ");
                       int activeLoans = int.Parse(Console.ReadLine() ?? "0");

                       Console.Write("Credit Score (300 - 900): ");
                       int creditScore = int.Parse(Console.ReadLine() ?? "0");

                       Console.WriteLine("\nEvaluating Rules");

                       bool isEligible = false;
                       string decision = "";
                       string approvedTier = "None";

                       // Rule 1:Age Band (21 - 60)
                       if (age >= 21 && age <= 60)
                       {
                           // Rule 2:Employment Type
                           if (employmentType.Equals("Salaried", StringComparison.OrdinalIgnoreCase) ||
                               employmentType.Equals("Self-Employed", StringComparison.OrdinalIgnoreCase))
                           {
                               // Rule 3:Existing-Loan Limit
                               int maxAllowedLoans = employmentType.Equals("Salaried", StringComparison.OrdinalIgnoreCase) ? 3 : 2;

                               if (activeLoans <= maxAllowedLoans)
                               {
                                   // Rule 4:Income-to-EMI Ratio
                                   decimal totalEmi = existingEMI + proposedEMI;
                                   decimal emiRatio = monthlyIncome > 0 ? (totalEmi / monthlyIncome) * 100 : 100;

                                   if (monthlyIncome > 0 && emiRatio <= 50m)
                                   {
                                       // Rule 5:Credit-Score Band
                                       if (creditScore >= 750)
                                       {
                                           // Rule 6:Final Decision (Tier 1)
                                           isEligible = true;
                                           decision = "Approved";
                                           approvedTier = "Tier 1";
                                       }
                                       else if (creditScore >= 650 && creditScore < 750)
                                       {
                                           // Rule 6:Final Decision (Tier 2 nested check)
                                           if (emiRatio <= 40m)
                                           {
                                               isEligible = true;
                                               decision = "Approved";
                                               approvedTier = "Tier 2";
                                           }
                                           else
                                           {
                                               isEligible = false;
                                               decision = "Rejected (Rule 6: EMI ratio exceeds 40% for 650-749 credit score)";
                                           }
                                       }
                                       else
                                       {
                                           isEligible = false;
                                           decision = "Rejected (Rule 5: Credit score below 650)";
                                       }
                                   }
                                   else
                                   {
                                       isEligible = false;
                                       decision = "Rejected (Rule 4: Total EMI ratio exceeds 50% of income)";
                                   }
                               }
                               else
                               {
                                   isEligible = false;
                                   decision = $"Rejected (Rule 3: Exceeds max {maxAllowedLoans} active loans)";
                               }
                           }
                           else
                           {
                               isEligible = false;
                               decision = "Rejected (Rule 2: Ineligible employment type)";
                           }
                       }
                       else
                       {
                           isEligible = false;
                           decision = "Rejected (Rule 1: Age must be between 21 and 60)";
                       }

                       Console.WriteLine($"\nApplicant Name : {name}");
                       Console.WriteLine($"Eligible       : {isEligible}");
                       Console.WriteLine($"Status         : {decision}");
                       Console.WriteLine($"Approved Tier  : {approvedTier}"); 
            #endregion

            #region Assignment 3
            /*           Console.WriteLine("Credit Scl̥ore Band to Loan Product Mapper\n");

                       Console.Write("Enter Credit Score (300 - 900): ");
                       int creditScore = Convert.ToInt32(Console.ReadLine());

                       decimal interestRate = 0m;
                       string loanProduct = "";

                       switch (creditScore)
                       {
                           case >= 800 and <= 900:
                               interestRate = 8.25m;
                               loanProduct = "Elite Platinum Loan";
                               break;

                           case >= 750 and < 800:
                               interestRate = 9.50m;
                               loanProduct = "Prime Personal Loan";
                               break;

                           case >= 700 and < 750:
                               interestRate = 11.25m;
                               loanProduct = "Standard Advantage Loan";
                               break;

                           case >= 650 and < 700:
                               interestRate = 13.00m;
                               loanProduct = "Starter Secured/Co-Signed Loan";
                               break;

                           case >= 300 and < 650:
                               interestRate = 0m;
                               loanProduct = "Ineligible - Score Below Minimum Threshold";
                               break;

                           default:
                               interestRate = 0m;
                               loanProduct = "Invalid Credit Score (Must be between 300 and 900)";
                               break;
                       }

                       Console.WriteLine("\n--- Mapping Result ---");
                       Console.WriteLine($"Credit Score  : {creditScore}");
                       Console.WriteLine($"Loan Product  : {loanProduct}");
                       Console.WriteLine($"Interest Rate : {(interestRate > 0 ? $"{interestRate}% p.a." : "N/A")}"); */
            #endregion

            #region Assignment 4
            /*            Console.WriteLine("Batch Loan Application Processor\n");

                        int totalApplications = 10;
                        int dailyApprovalLimit = 4;
                        int approvedCount = 0;

                        string[] names =
                        {
                            "Arun", "Priya", "Rohan", "Sneha", "Vikram", "Meena", "Guru", "Sharan", "Divya", "Karthick"
                        };
                        int[] ages = { 25, 18, 22, 28, 35, 40, -2, 31, 27, 33 };
                        int[] creditScores = { 780, 720, 640, 690, 800, 750, 710, 670, 730, 760 };
                        decimal[] incomes = { 60000m, 45000m, 30000m, 40000m, 80000m, 70000m, 50000m, 35000m, 55000m, 65000m };
                        decimal[] totalEmis = { 20000m, 15000m, 25000m, 18000m, 22000m, 20000m, 16000m, 19000m, 21000m, 23000m };
                        string[] approvedApplicants = new string[dailyApprovalLimit];

                        Console.WriteLine($"Daily Approval Limit: {dailyApprovalLimit}\n");
                        for (int i = 0; i < totalApplications; i++)
                        {
                            // Skip invalid records using 'continue'
                            if (ages[i] < 21 || ages[i] > 60 || incomes[i] <= 0 || creditScores[i] < 300 || creditScores[i] > 900)
                            {
                                Console.WriteLine($"Applicant {i + 1}: {names[i]} - Skipped (Invalid record)");
                                continue;
                            }

                            // Evaluate valid records
                            decimal emiRatio = (totalEmis[i] / incomes[i]) * 100;
                            if (creditScores[i] >= 650 && emiRatio <= 50m)
                            {
                                approvedApplicants[approvedCount] = $"{names[i]} (Tier {(creditScores[i] >= 750 ? "1" : "2")})";
                                approvedCount++;
                                Console.WriteLine($"Applicant {i + 1}: {names[i]} - Approved (Tier {(creditScores[i] >= 750 ? "1" : "2")})");
                                if (approvedCount >= dailyApprovalLimit)
                                {
                                    Console.WriteLine("\nDaily approval limit reached. Stopping batch processing.");
                                    break;
                                }
                            }
                            else
                            {
                                Console.WriteLine($"Applicant {i + 1}: {names[i]} - Rejected (Eligibility criteria not met)");
                            }
                        }

                        //foreach loop: Display the list of approved applicants
                        Console.WriteLine($"\nBatch Summary: {approvedCount} applicants approved today:");
                        foreach (string approvedName in approvedApplicants)
                        {
                            if (approvedName != null)
                            {
                                Console.WriteLine($"- {approvedName}");
                            }
                        } */
            #endregion

            #region Assignment 5
 /*           Console.WriteLine("Loan Eligibility Decision Table\n");
            string?[] names = { "Arun", null, "Rohan", "Sneha", "Vikram", "Meena", "Guru" };
            int[] ages = { 28, 32, -5, 19, 45, 36, 30 };
            int[] creditScores = { 780, 710, 750, 680, 950, 620, 740 };
            decimal[] incomes = { 60000m, 0m, 50000m, 40000m, 80000m, 45000m, 55000m };
            decimal[] totalEmis = { 20000m, 10000m, 15000m, 12000m, 25000m, 30000m, 18000m };
            Console.WriteLine(new string('-', 95));
            Console.WriteLine($"| {"ID",-3} | {"Applicant",-12} | {"Age",-5} | {"Score",-6} | {"Income",10} | {"EMI %",7} | {"Decision",-10} | {"Remarks",-18} |");
            Console.WriteLine(new string('-', 95));

            for (int i = 0; i < names.Length; i++)
            {
                string applicantName = string.IsNullOrWhiteSpace(names[i]) ? "Unknown" : names[i]!;
                int age = ages[i];
                int score = creditScores[i];
                decimal income = incomes[i];
                decimal emi = totalEmis[i];

                string decision;
                string remarks;
                string emiDisplay;

                // 1: Negative or out-of-range age
                if (age < 0)
                {
                    decision = "INVALID";
                    remarks = "Negative age";
                    emiDisplay = "N/A";
                }
                else if (age < 21 || age > 60)
                {
                    decision = "REJECTED";
                    remarks = "Age outside 21-60";
                    emiDisplay = income > 0 ? $"{(emi / income) * 100:F1}%" : "N/A";
                }
                // 2: Zero or negative income (prevents DivideByZeroException)
                else if (income <= 0)
                {
                    decision = "INVALID";
                    remarks = "Zero/invalid income";
                    emiDisplay = "N/A";
                }
                // 3: Credit score out of valid range (300 - 900)
                else if (score < 300 || score > 900)
                {
                    decision = "INVALID";
                    remarks = "Score out of range";
                    emiDisplay = $"{(emi / income) * 100:F1}%";
                }
                // Standard Eligibility Rules
                else
                {
                    decimal emiRatio = (emi / income) * 100;
                    emiDisplay = $"{emiRatio:F1}%";

                    if (score >= 750 && emiRatio <= 50m)
                    {
                        decision = "APPROVED";
                        remarks = "Tier 1 (Prime)";
                    }
                    else if (score >= 650 && emiRatio <= 40m)
                    {
                        decision = "APPROVED";
                        remarks = "Tier 2 (Standard)";
                    }
                    else
                    {
                        decision = "REJECTED";
                        remarks = score < 650 ? "Low credit score" : "High EMI ratio";
                    }
                }
                // Print Formatted Table Row using String Interpolation
                Console.WriteLine($"| {i + 1,-3} | {applicantName,-12} | {age,-5} | {score,-6} | {income,10:N0} | {emiDisplay,7} | {decision,-10} | {remarks,-18} |");
            }
            Console.WriteLine(new string('-', 95)); */
              #endregion
        }
    }
}