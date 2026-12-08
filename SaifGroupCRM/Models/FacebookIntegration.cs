using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class FacebookIntegration
    {
        public int FacebookIntegrationId { get; set; }
        public string FacebookPageId { get; set; }
        public string FacebookPageToken { get; set; }
        public string FacebookPageName { get; set; }
        public string FacebookUserAccessToken { get; set; }
        public string FacebookUserId { get; set; }
        public int CreatedBy { get; set; }
        public DateTime CreatedAt { get; set; }
        public Boolean SubscribeApp { get; set; }

        public FacebookIntegration()
        {
            FacebookIntegrationId = 0;
            FacebookPageId = string.Empty;
            FacebookPageToken = string.Empty;
            FacebookPageName = string.Empty;
            FacebookUserAccessToken = string.Empty;
            FacebookUserId = string.Empty;
            SubscribeApp = false;

            CreatedBy = 0;
        }
    }
}