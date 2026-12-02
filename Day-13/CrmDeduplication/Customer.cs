namespace CustomerDeduplicationApp
{
    // Customer record with value-based equality
    public record Customer(
        string Name,
        string Email,
        string Phone,
        string Channel,
        int Score
    );
}