using CRMWebAPP.Models;
using BLL;
using CRM.Models;
using System.Threading.Tasks;
using System.Collections.Generic;
using System.Linq;
using System;

namespace CRMWebAPP.Helper
{
   
    public class SendNotification
    {

        NotificationRepository notificationRepository = new NotificationRepository();
        NotificationService notificationService=new NotificationService();
        public SendNotification( )
        {
          
        }

        public async Task<FirebaseResponse> NotificationSendByClient(int id, string title, string body)
        {
            List<AppNotification> appNotifications = notificationRepository.GetAllAppNotificationsByClients(id).ToList();
            return await Send(appNotifications, title, body);
        }

        public async Task<FirebaseResponse> NotificationSend(int id, string title, string body)
        {
            List<AppNotification> appNotifications = notificationRepository.GetAllAppNotifications(id).ToList();
            return await Send(appNotifications,title,body);
        }
        private async Task<FirebaseResponse> Send(List<AppNotification> appNotifications,string title,string body)
        {
            try
            {
            FirebaseResponse firebaseResponse = new FirebaseResponse();

                foreach (AppNotification appNotification in appNotifications)
                {
                    NotificationModel model = new NotificationModel();

                    model.IsAndroiodDevice = appNotification.IsAndroidDevice;
                    model.DeviceId = appNotification.DeviceToken.ToString();
                    model.Title = title;
                    model.Body = body;
                    firebaseResponse = (FirebaseResponse)await notificationService.SendNotification(model);


                }

                return firebaseResponse;


            }
            catch (Exception exp)
            {
                return (new FirebaseResponse()
                {
                    IsSuccess = false,
                    Message = exp.Message
                });



            }
        }

    }
}
