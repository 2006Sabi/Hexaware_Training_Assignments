using System;
using System.Collections.Generic;

namespace policy
{
    internal class Program
    {
        static void Main(string[] args)
        {
            int choice = 0;

            do
            {
                Console.WriteLine("\nINSURANCE POLICY MANAGEMENT SYSTEM");
                Console.WriteLine("1. Task 1 - Policy Hierarchy");
                Console.WriteLine("2. Task 2 - Validation and Static");
                Console.WriteLine("3. Task 3 - List and Polymorphism");
                Console.WriteLine("4. Task 4 - Interface and Report");
                Console.WriteLine("5. Task 5 - Home Policy and OCP");
                Console.WriteLine("0. Exit");

                Console.Write("\nEnter your choice: ");
                string? input = Console.ReadLine();

                if (int.TryParse(input, out choice))
                {
                    switch (choice)
                    {
                        case 1:
                            Task1();
                            break;
                        case 2:
                            Task2();
                            break;
                        case 3:
                            Task3();
                            break;
                        case 4:
                            Task4();
                            break;
                        case 5:
                            Task5();
                            break;
                        case 0:
                            Console.WriteLine("Application Closed.");
                            break;
                        default:
                            Console.WriteLine("Invalid Choice!");
                            break;
                    }
                }
                else
                {
                    Console.WriteLine("Enter a valid number!");
                    choice = -1;
                }
            } while (choice != 0);
        }

        // TASK 1 - POLICY HIERARCHY
        static void Task1()
        {
            Console.WriteLine("\n--- TASK 1: POLICY HIERARCHY ---");

            Policy motor = new MotorPolicy("M101", "Arun", 800000, 3);
            Policy health = new HealthPolicy("H101", "Priya", 25, 500000);
            Policy travel = new TravelPolicy("T101", "Rahul", 10, 1000);

            motor.DisplayPolicy();
            Console.WriteLine("------------------------");
            health.DisplayPolicy();
            Console.WriteLine("------------------------");
            travel.DisplayPolicy();
        }

        // TASK 2 - VALIDATION AND STATIC
        static void Task2()
        {
            Console.WriteLine("\n--- TASK 2: VALIDATION AND STATIC ---");

            Policy policy = new MotorPolicy("M201", "Kumar", 600000, 2);

            Console.WriteLine("Before invalid update:");
            Console.WriteLine("Policy Number: " + policy.PolicyNumber);

            Console.WriteLine("\nTrying to assign empty Policy Number:");
            policy.PolicyNumber = "";

            Console.WriteLine("\nAfter validation:");
            Console.WriteLine("Policy Number: " + policy.PolicyNumber);

            Console.WriteLine("\nTotal Policies Created: " + Policy.PolicyCounter);
        }

        // TASK 3 - LIST AND POLYMORPHISM
        static void Task3()
        {
            Console.WriteLine("\n--- TASK 3: LIST AND POLYMORPHISM ---");

            List<Policy> policies = new List<Policy>
            {
                new MotorPolicy("M101", "Arun", 800000, 3),
                new MotorPolicy("M102", "Priya", 1000000, 4),
                new HealthPolicy("H101", "Kavin", 25, 500000),
                new HealthPolicy("H102", "Divya", 35, 700000),
                new TravelPolicy("T101", "Rahul", 10, 1000),
                new TravelPolicy("T102", "Meena", 15, 2000),
                new MotorPolicy("M103", "Ravi", 900000, 3),
                new HealthPolicy("H103", "Anu", 30, 600000)
            };

            foreach (Policy policy in policies)
            {
                Console.WriteLine("\n------------------------");
                policy.DisplayPolicy();
            }

            Console.WriteLine("\nTotal Policies in List: " + policies.Count);
        }

        // TASK 4 - INTERFACE AND REPORT
        static void Task4()
        {
            Console.WriteLine("\n--- TASK 4: INTERFACE REPORT ---");

            MotorPolicy motor = new MotorPolicy("M301", "Arun", 800000, 3);
            HealthPolicy health = new HealthPolicy("H301", "Priya", 25, 500000);

            IReportable motorReport = motor;
            IReportable healthReport = health;

            motorReport.GenerateReport();
            healthReport.GenerateReport();
        }

        // TASK 5 - HOME POLICY AND OCP
        static void Task5()
        {
            Console.WriteLine("\n--- TASK 5: HOME POLICY AND OCP ---");

            HomePolicy home = new HomePolicy("HM101", "Ramesh", 5000000, 2000);
            home.DisplayPolicy();

            Console.WriteLine("\nHome Policy Added Successfully!");
            Console.WriteLine("\nOpen/Closed Principle:");
            Console.WriteLine("New HomePolicy was added without modifying existing policy classes.");
        }
    }
}   