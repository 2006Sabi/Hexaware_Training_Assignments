using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Text.Json;
using System.Text.RegularExpressions;
using System.Threading.Tasks;

namespace SupportTicketSystem
{
    class Program
    {
        static async Task Main(string[] args)
        {
            string inputCsvPath = "tickets_input.csv";
            string outputJsonPath = "tickets_output.json";
            string outputCsvPath = "tickets_output.csv";

            // Task 1
            Console.WriteLine("--- TASK 1: Reading CSV and Removing Duplicates ---");
            List<Ticket> rawTickets = await ReadTicketsFromCsvAsync(inputCsvPath);

            var uniqueTickets = new HashSet<Ticket>(new TicketDuplicateComparer());
            foreach (var ticket in rawTickets.OrderBy(t => t.CreatedAt))
            {
                uniqueTickets.Add(ticket);
            }
            Console.WriteLine($"Read {rawTickets.Count} tickets. Reduced to {uniqueTickets.Count} unique tickets.\n");

            // Task 2
            Console.WriteLine("--- TASK 2: Sorting Tickets ---");
            var sortedTickets = uniqueTickets
                .OrderBy(t => t, new PriorityDescendingComparer())
                .ThenBy(t => t.CreatedAt)
                .ThenBy(t => t.TicketNumber)
                .ToList();

            foreach (var t in sortedTickets) Console.WriteLine(t);
            Console.WriteLine();

            // Task 3
            Console.WriteLine("--- TASK 3: Processing via PriorityQueue ---");
            var workQueue = new PriorityQueue<Ticket, Ticket>(new QueueTicketComparer());

            foreach (var ticket in uniqueTickets)
            {
                workQueue.Enqueue(ticket, ticket);
            }

            var finalQueueList = new List<Ticket>();
            while (workQueue.Count > 0)
            {
                var nextTicket = workQueue.Dequeue();
                finalQueueList.Add(nextTicket);
                Console.WriteLine($"Dequeued: {nextTicket}");
            }
            Console.WriteLine();

            // Task 4
            Console.WriteLine("--- TASK 4: JSON Serialization & Verification ---");
            var jsonOptions = new JsonSerializerOptions
            {
                WriteIndented = true,
                PropertyNamingPolicy = JsonNamingPolicy.CamelCase
            };

            string jsonString = JsonSerializer.Serialize(finalQueueList, jsonOptions);
            await File.WriteAllTextAsync(outputJsonPath, jsonString);
            Console.WriteLine($"Saved JSON to {outputJsonPath}.");

            string readJson = await File.ReadAllTextAsync(outputJsonPath);
            var verifiedTickets = JsonSerializer.Deserialize<List<Ticket>>(readJson, jsonOptions);
            Console.WriteLine($"Verified JSON: Successfully deserialized {verifiedTickets?.Count} tickets.\n");

            // Task 5
            Console.WriteLine("--- TASK 5: Writing to Output CSV ---");
            await WriteTicketsToCsvAsync(outputCsvPath, finalQueueList);
            Console.WriteLine($"Saved CSV to {outputCsvPath}.");
        }

        static async Task<List<Ticket>> ReadTicketsFromCsvAsync(string filePath)
        {
            var tickets = new List<Ticket>();
            using var reader = new StreamReader(filePath);

            await reader.ReadLineAsync(); // Skip header

            string? line;
            while ((line = await reader.ReadLineAsync()) != null)
            {
                if (string.IsNullOrWhiteSpace(line)) continue;

                string[] fields = Regex.Split(line, ",(?=(?:[^\"]*\"[^\"]*\")*[^\"]*$)");

                tickets.Add(new Ticket
                {
                    TicketNumber = int.Parse(fields[0]),
                    User = fields[1],
                    Priority = Enum.Parse<PriorityLevel>(fields[2]),
                    CreatedAt = DateTime.Parse(fields[3], CultureInfo.InvariantCulture),
                    Summary = fields[4].Trim('"').Replace("\"\"", "\"")
                });
            }
            return tickets;
        }

        static async Task WriteTicketsToCsvAsync(string filePath, IEnumerable<Ticket> tickets)
        {
            await using var writer = new StreamWriter(filePath);
            await writer.WriteLineAsync("TicketNumber,User,Priority,CreatedAt,Summary");

            foreach (var t in tickets)
            {
                string line = string.Join(",",
                    t.TicketNumber,
                    EscapeCsvField(t.User),
                    t.Priority,
                    t.CreatedAt.ToString("yyyy-MM-ddTHH:mm:ss"),
                    EscapeCsvField(t.Summary)
                );
                await writer.WriteLineAsync(line);
            }
        }

        static string EscapeCsvField(string field)
        {
            if (string.IsNullOrEmpty(field)) return string.Empty;

            bool mustQuote = field.Contains(',') || field.Contains('"') || field.Contains('\n') || field.Contains('\r');

            if (mustQuote)
            {
                string escaped = field.Replace("\"", "\"\"");
                return $"\"{escaped}\"";
            }

            return field;
        }
    }
}