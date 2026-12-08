using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class CCMCSettingsModel
    {
        public int CCMCSettingsId { get; set; }
        public int Calls { get; set; }
        public int ClientRegistrations { get; set; }
        public int Meating { get; set; }
        public int Conversions { get; set; }
        public int UserId { get; set; }


        public CCMCSettingsModel()
        {
            CCMCSettingsId = 0;
            Calls = 0;
            ClientRegistrations = 0;
            Meating = 0;
            Conversions = 0;
            UserId = 0;
        }


        
    }
}