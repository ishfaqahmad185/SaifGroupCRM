using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class Notifications
    {
        public int NotificationId { get; set; }
        public string NotificationName { get; set; }
        public string NotificationType { get; set; }
        public int ActivityBy { get; set; }
        public int ActivityOn { get; set; }
        public Boolean isRead { get; set; }
        public Boolean isAdminRead { get; set; }
        public int ClientId { get; set; }
        public string NotificationMessage { get; set; }
        public string ClientName { get; set; }
        public string AssignByUser { get; set; }
        public string AssignONUser { get; set; }
        public DateTime CreatedAt { get; set; }
        public string SysTime { get; set; }

        public Notifications()
        {
            NotificationId = -1;
            ActivityBy = -1;
            ActivityOn = -1;
            ClientId = -1;
            NotificationName = string.Empty;
            NotificationName = string.Empty;
            NotificationMessage = string.Empty;
            ClientName = string.Empty;
            AssignByUser = string.Empty;
            AssignONUser = string.Empty;
            isRead = false;
            isAdminRead = false;
        }
    }
}