using System;

namespace CustomerDeduplicationApp
{
    public static class CustomerExtensions
    {
        // cleaning email by removing spaces and converting to lowercase
        public static string NormalizeEmail(this string email)
        {
            ArgumentNullException.ThrowIfNull(email);
            return email.Trim().ToLower();
        }

        // mask  the phone number so only the last 4 digits are seen
        public static string MaskPhone(this string phone)
        {
            ArgumentNullException.ThrowIfNull(phone);

            string cleanPhone = phone.Replace("-", "").Replace(" ", "");

            if (cleanPhone.Length < 4)
            {
                return "***-***-****";
            }

            string lastFour = cleanPhone.Substring(cleanPhone.Length - 4);
            return "***-***-" + lastFour;
        }
    }
 
}