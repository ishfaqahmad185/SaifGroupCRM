using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class WhatsappSettings
    {
        public int WhatsappConfigurationId { get; set; }
        public string WhatsappAccountId { get; set; }
        public string PhoneNoId { get; set; }
        public string AccessToken { get; set; }
        public string PermanemtAccessToken { get; set; }
        public string AppId { get; set; }
        public string AppSecret { get; set; }
        public string TokenExpiredIn { get; set; }
        public string UserId { get; set; }
        public Boolean IsConfigured { get; set; }
    }
}