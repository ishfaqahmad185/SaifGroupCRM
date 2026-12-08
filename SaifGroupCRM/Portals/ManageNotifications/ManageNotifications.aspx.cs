using BLL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CRM.Models;
using System.Web.Services;
using System.Web.Script.Services;
using ExtensionMethods;
using System.Web.UI.HtmlControls;

namespace CRM.Portals.ManageNotifications
{
    public partial class ManageNotifications : System.Web.UI.Page
    {
        NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }

              

          
                    int RoleId = Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]);
                int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                if (RoleId == 1 || RoleId == 2)
                    {
                        List<Notifications> notifications = notificationDataAccessLayer.NotificationsGetByUserId(-1).ToList();
                     
                        AddNotificationData(notifications);

                    }
                    else
                    {
                    List<Notifications> notifications = notificationDataAccessLayer.NotificationsGetByUserId(UserId).ToList();
                        AddNotificationData(notifications);

                    }

               

            }
        }

        private void AddNotificationData(List<Notifications> notifications)
        {

            RepeaterNotifications.DataSource = notifications;
            RepeaterNotifications.DataBind();

        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string ReadNotification(int followupId)
        {
            try
            {
                NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();
                int RoleId = Convert.ToInt32(HttpContext.Current.Request.Cookies["userInfo"]["RoleId"]);
                int UserId = Convert.ToInt32(HttpContext.Current.Request.Cookies["userInfo"]["UserId"]);

                if (RoleId == 1 || RoleId == 2)
                {
                    notificationDataAccessLayer.UpdateAdminNotification(followupId);
                }
                else
                {
                    notificationDataAccessLayer.UpdateNormaUserNotification(followupId);
                }

                return "true";

            }
            catch (Exception exp)
            {
                return "false";
              
            }

        }
        protected string FormatColorRow(Boolean isAdminRead,Boolean isRead)
        {
            int RoleId = Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]);
           
            if (RoleId == 1 || RoleId == 2)
            {
                if (isAdminRead == true)
                {
                    
                    return "text-black-50";
                }
                else
                {
                    return "text-black";
                }
            }
            else
            {
                if (isRead == true)
                {

                    return "text-black-50";
                }
                else
                {
                    return "text-black";
                }
            }
        }

     }
}