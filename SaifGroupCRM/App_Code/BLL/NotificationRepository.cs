using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using ExtensionMethods;
using CRMWebAPP.Models;

namespace BLL
{

    public class NotificationRepository 
    {
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        private DataTable datatable = new DataTable();


        public NotificationRepository()
        {

        }

        public bool InsertNotification(Notifications notifications)
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spNotificatons_Insert";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@NotificationName", notifications.NotificationName));
                powerDAL.AddParameter(new SqlParameter("@NotificationType", notifications.NotificationType));
                powerDAL.AddParameter(new SqlParameter("@ActivityBy", notifications.ActivityBy));
                powerDAL.AddParameter(new SqlParameter("@ActivityOn", notifications.ActivityOn));
                powerDAL.AddParameter(new SqlParameter("@ClientId", notifications.ClientId));
                powerDAL.AddParameter(new SqlParameter("@NotificationMessage", notifications.NotificationMessage));

                 
            return powerDAL.Execute();



        }


        public IEnumerable<Notifications> NotificationsGetByUserId(int UserId)
        {
           
                List<Notifications> listNotifications = new List<Notifications>();
                DataTable dataTable = new DataTable();

                powerDAL.ClearParameters();
                powerDAL.RequestText = "spNotifications_GetByUserId";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@UserId", UserId));


                dataTable= powerDAL.Fetch(datatable);
              
             
                if (dataTable == null)
                {
                    return new List<Notifications>();
                }
                else
                {
                    foreach (DataRow dataRow in dataTable.Rows)
                    {
                        Notifications notifications = new Notifications();

                        notifications.NotificationId = Convert.ToInt32(dataRow["NotificationId"]);
                        notifications.ActivityBy = Convert.ToInt32(dataRow["ActivityBy"]);
                        notifications.ActivityOn = Convert.ToInt32(dataRow["ActivityOn"]);
                        notifications.ClientId = Convert.ToInt32(dataRow["ClientId"]);
                        notifications.CreatedAt = Convert.ToDateTime(dataRow["CreatedAt"]);
                        notifications.isRead = Convert.ToBoolean(dataRow["isRead"]);
                        notifications.isAdminRead = Convert.ToBoolean(dataRow["isAdminRead"]);
                        notifications.NotificationName = dataRow["NotificationName"].ToString();
                        notifications.NotificationType = dataRow["NotificationType"].ToString();
                        notifications.NotificationMessage = dataRow["NotificationMessage"].ToString();
                        notifications.ClientName = dataRow["ClientName"].ToString();
                        notifications.AssignByUser = dataRow["AssignByUser"].ToString();
                        notifications.AssignONUser = dataRow["AssignONUser"].ToString();
                        listNotifications.Add(notifications);

                    }

                    return listNotifications;
                }


            
        }

        public bool UpdateAdminNotification(int notificationId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNotificatons_UpdateAdminNotification";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@NotificationId", notificationId));
          
            return powerDAL.Execute();

        }

        public bool MarkAllAsReadAdmin()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNotificatons_MarkAllAsReadAdmin";
            powerDAL.RequestType = CommandType.StoredProcedure;

            return powerDAL.Execute();

        }

        public bool MarkAllAsReadNormalUser(int UserId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNotificatons_MarkAllAsReadNormalUser";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            return powerDAL.Execute();

           
        }

        public bool UpdateNormaUserNotification(int notificationId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNotificatons_UpdateNormaUserNotification";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@NotificationId", notificationId));

            return powerDAL.Execute();



        }

        public void InsertAppDevice(AppNotificationRegister appNotification)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAppDeviceInfo_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@DeviceToken", appNotification.DeviceToken));
            powerDAL.AddParameter(new SqlParameter("@UserId", appNotification.UserId));
            powerDAL.AddParameter(new SqlParameter("@DeviceType", appNotification.DeviceType));
            powerDAL.AddParameter(new SqlParameter("@IsAndroidDevice", appNotification.IsAndroidDevice));
            powerDAL.AddParameter(new SqlParameter("@Menufecture", appNotification.Menufecture));
            powerDAL.AddParameter(new SqlParameter("@Model", appNotification.Model));
            powerDAL.AddParameter(new SqlParameter("@DeviceId", appNotification.DeviceId));

             powerDAL.Execute();

        }

        public IEnumerable<AppNotification> GetAllAppNotificationsByClients(int ClientId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAppDeviceInfo_GetByClientId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));

            datatable = powerDAL.Fetch(datatable);

            return GetAllApp(datatable);
        }

        public IEnumerable<AppNotification> GetAllAppNotifications(int userId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAppDeviceInfo_GetByUserId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));

            datatable = powerDAL.Fetch(datatable);

            return GetAllApp(datatable);
        }

        private IEnumerable<AppNotification> GetAllApp(DataTable dataTable)
        {
           List<AppNotification> appNotifications = new List<AppNotification>();

            
            if (dataTable == null)
            {
                return new List<AppNotification>();
            }
            else
            {
                foreach (DataRow dataRow in dataTable.Rows)
                {
                    AppNotification appNotification = new AppNotification();

                    appNotification.Id = Convert.ToInt32(dataRow["Id"]);
                    appNotification.UserId = Convert.ToInt32(dataRow["UserId"]);
                    appNotification.DeviceType = dataRow["DeviceType"].ToString();
                    appNotification.Menufecture = dataRow["Menufecture"].ToString();
                    appNotification.Model = dataRow["Model"].ToString();
                    appNotification.DeviceToken = dataRow["DeviceToken"].ToString();
                    appNotification.DeviceId = dataRow["DeviceId"].ToString();
                    appNotification.IsAndroidDevice = Convert.ToBoolean(dataRow["IsAndroidDevice"]);
                    appNotifications.Add(appNotification);
                }
                return appNotifications;
            }
        }

        public void AppDeviceDelete(AppNotificationRegister appNotification)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAppDeviceInfo_Delete";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@DeviceToken", appNotification.DeviceToken));
            powerDAL.AddParameter(new SqlParameter("@UserId", appNotification.UserId));
            powerDAL.AddParameter(new SqlParameter("@DeviceType", appNotification.DeviceType));
            powerDAL.AddParameter(new SqlParameter("@IsAndroidDevice", appNotification.IsAndroidDevice));
            powerDAL.AddParameter(new SqlParameter("@Menufecture", appNotification.Menufecture));
            powerDAL.AddParameter(new SqlParameter("@Model", appNotification.Model));
            powerDAL.AddParameter(new SqlParameter("@DeviceId", appNotification.DeviceId));

            powerDAL.Execute();
         
        }
    }
}