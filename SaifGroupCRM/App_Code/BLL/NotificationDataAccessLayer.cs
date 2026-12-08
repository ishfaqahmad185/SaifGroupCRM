using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using ExtensionMethods;

namespace BLL
{
   
    public class NotificationDataAccessLayer
    {
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        private DataTable datatable = new DataTable();

        public NotificationDataAccessLayer()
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
            try
            {
                List<Notifications> listNotifications = new List<Notifications>();
                DataTable dataTable = new DataTable();
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spNotifications_GetByUserId";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@UserId", UserId));


                dataTable = powerDAL.Fetch(dataTable);
                if (dataTable == null)
                {
                    return new List<Notifications>();
                }
                else
                {
                    foreach(DataRow dataRow in dataTable.Rows)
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
            catch
            {
                throw;
            }
        }

        public bool UpdateAdminNotification(int  notificationId)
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

        public bool UpdateNormaUserNotification(int  notificationId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNotificatons_UpdateNormaUserNotification";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@NotificationId", notificationId));
            

            return powerDAL.Execute();
        }
    }
}