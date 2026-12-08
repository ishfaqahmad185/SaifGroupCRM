using System;

namespace CRM.Models
{

    public class AppNotificationRegister
    {
        public int UserId { get; set; }
        public Boolean IsAndroidDevice { get; set; }
        public string DeviceToken { get; set; }
        public string DeviceType { get; set; }
        public string Menufecture { get; set; }
        public string Model { get; set; }
        public string DeviceId { get; set; }

        public AppNotificationRegister()
        {
          
            UserId = 0;
            DeviceToken = String.Empty;
            DeviceType = String.Empty;
            Menufecture = String.Empty;
            Model = String.Empty;
            DeviceId = String.Empty;
            

        }
    }
    public class AppNotification
    {
        public int Id { get; set; }
        public int UserId { get; set; }
        public Boolean IsAndroidDevice { get; set; }
        public string DeviceToken { get; set; }
        public string DeviceType { get; set; }
        public string Menufecture { get; set; }
        public string Model { get; set; }
        public string DeviceId { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime UpdatedAt { get; set; }

        public AppNotification()
        {
            Id = 0;
            UserId = 0;
            DeviceToken=String.Empty;
            DeviceType = String.Empty;
            Menufecture = String.Empty;
            Model = String.Empty;
            DeviceId = String.Empty;
            CreatedAt = DateTime.MinValue;
            UpdatedAt = DateTime.MinValue;

        }

    }


}
