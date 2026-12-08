using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class ConfigStatuses
    {
        public int StatusId { get; set; }
        public String StatusName { get; set; }
        public String StatusDescriptions { get; set; }
        public int UserId { get; set; }

        public ConfigStatuses()
        {
            StatusId = 0;
            UserId = 0;
            StatusName = String.Empty;
            StatusDescriptions = String.Empty;
        }
    }
}