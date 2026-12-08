using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class WhatsAppChat
    {
        public int ChatId { get; set; }
        public int ChatUser { get; set; }
        public string ChatText { get; set; }
        public string UserName { get; set; }
        public Boolean isClient { get; set; }
        public DateTime ChatDate { get; set; }
        public string SysDate { get; set; }
        public int ClientId { get; set; }
        public string ClientName { get; set; }
        public string WhatsAppMessageId { get; set; }
        public string ChatDay { get; set; }
    }

}