using System;

namespace CustomerDeduplicationApp
{ 
    public class CrmException : Exception
    {
        public string Channel { get; set; }

        public CrmException(string message, string channel, Exception? innerException = null)
            : base(message, innerException)
        {
            Channel = channel;
        }
    }
     
    public class InvalidCustomerException : CrmException
    {
        public InvalidCustomerException(string message, string channel, Exception? innerException = null)
            : base(message, channel, innerException)
        {
        }
    }
     
    public class DuplicateCustomerException : CrmException
    {
        public DuplicateCustomerException(string message, string channel)
            : base(message, channel)
        {
        }
    }
}