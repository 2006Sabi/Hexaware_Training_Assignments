using System;
using System.Collections.Generic;
using System.Text.Json.Serialization;

namespace SupportTicketSystem
{
    public enum PriorityLevel
    {
        Low = 1,
        Medium = 2,
        High = 3,
        Critical = 4
    }

    public class Ticket
    {
        public int TicketNumber { get; set; }
        public string User { get; set; } = string.Empty;

        [JsonConverter(typeof(JsonStringEnumConverter))]
        public PriorityLevel Priority { get; set; }
        public DateTime CreatedAt { get; set; }
        public string Summary { get; set; } = string.Empty;

        public override string ToString() =>
            $"#{TicketNumber} [{Priority}] {CreatedAt:HH:mm} - {User}: {Summary}";
    }

    public class TicketDuplicateComparer : IEqualityComparer<Ticket>
    {
        public bool Equals(Ticket? x, Ticket? y)
        {
            if (ReferenceEquals(x, y)) return true;
            if (x is null || y is null) return false;
            return string.Equals(x.User, y.User, StringComparison.OrdinalIgnoreCase) &&
                   string.Equals(x.Summary, y.Summary, StringComparison.OrdinalIgnoreCase);
        }

        public int GetHashCode(Ticket obj)
        {
            return HashCode.Combine(
                obj.User.ToLowerInvariant(),
                obj.Summary.ToLowerInvariant()
            );
        }
    }

    public class PriorityDescendingComparer : IComparer<Ticket>
    {
        public int Compare(Ticket? x, Ticket? y)
        {
            if (x is null || y is null) return 0;
            return y.Priority.CompareTo(x.Priority);
        }
    }

    public class QueueTicketComparer : IComparer<Ticket>
    {
        public int Compare(Ticket? x, Ticket? y)
        {
            if (x is null || y is null) return 0;

            int priorityComparison = y.Priority.CompareTo(x.Priority);
            if (priorityComparison != 0) return priorityComparison;

            int dateComparison = x.CreatedAt.CompareTo(y.CreatedAt);
            if (dateComparison != 0) return dateComparison;

            return x.TicketNumber.CompareTo(y.TicketNumber);
        }
    }
}