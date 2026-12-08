using _Helper;
using BLL;
using CRM.Model;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using CRM.Models;
using System.Text;
using System.Web.Services;
using System.Web.Script.Services;

namespace CRM.Master
{
    public partial class MasterPage : System.Web.UI.MasterPage
    {
        TeamRepository teamRepository = new TeamRepository();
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

                Team team = new Team();

                if (!(Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]) == 1 || Convert.ToBoolean(Request.Cookies["userInfo"]["IsSuperUser"])))
                {
                    liSttings.Visible = false;
                }
                if (!(Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]) == 1))
                {
                    liStatus.Visible = false;
                }
                int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                if (UserId > 0)
                {
                    team = teamRepository.ManageTeamGetById(UserId);
                    if (team.TeamId > 0)
                    {
                        TxtUserName.InnerText = team.FirstName + " " + team.LastName;
                        string TextName = team.FirstName.ToString().Substring(0, 1) + team.LastName.ToString().Substring(0, 1);
                        System.Drawing.Image image = DrawText(TextName, "Bookman Old Style", Color.White, Color.DarkGreen);
                       
                    }
                    else
                    {
                        Response.Redirect("~/Auth/Login.aspx");
                    }
                    int RoleId = Convert.ToInt32(HttpContext.Current.Request.Cookies["userInfo"]["RoleId"]);

                    if (RoleId == 5)
                    {


                        liTeam.Visible = false;
                        liProject.Visible = false;
                        liIntegrations.Visible = false;
                        liFacebookPageIntegrations.Visible = false;


                    }
                    else if (RoleId == 1)
                    {


                    }
                    else
                    {


                        liProject.Visible = false;
                        liIntegrations.Visible = false; 
                        liFacebookPageIntegrations.Visible = false;

                    }

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }

            }

        }


        

        private string AddNotificationData(List<Notifications> notifications, bool admin)
        {
            string html = "";
            StringBuilder sb = new StringBuilder();
            if (admin)
            {
                foreach (var item in notifications)
                {
                    string followupType = "";
                    if (item.NotificationType.ToLower() == "client")
                    {
                        followupType = "ClientClick(" + item.NotificationId + ")";
                    }
                    else
                    {
                        followupType = "FollowupClickClick(" + item.NotificationId + ")";

                    }
                    if (item.isAdminRead)
                    {
                        html += "<li class='notification-message' >";
                        html += "<a onclick='" + followupType + "'>";
                        html += "<div class='media'>";

                        html += "<div class='media-body'>";
                        html += "<p class='noti-details text-wrap'>" + item.NotificationMessage.Replace("#Client#", item.ClientName).Replace("#ActivityOn#", (item.ActivityOn == Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]) ? "You" : item.AssignONUser)).Replace("#ActivityBy#", item.AssignByUser) + " </p>";
                        html += "<p class='noti-time'><span class='notification-time'>" + ActivityTime(item.CreatedAt).ToString() + "</span></p>";
                        html += "</div></div></a></li>";
                    }
                    else
                    {
                        html += "<li class='notification-message' >";
                        html += "<a onclick='" + followupType + "'>";
                        html += "<div class='media'>";

                        html += "<div class='media-body'>";
                        html += "<p class='noti-details text-wrap'><span class='noti-title'>" + item.NotificationMessage.Replace("#Client#", item.ClientName).Replace("#ActivityOn#", (item.ActivityOn == Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]) ? "You" : item.AssignONUser)).Replace("#ActivityBy#", item.AssignByUser) + "</span>  </p>";
                        html += "<p class='noti-time'><span class='notification-time'>" + ActivityTime(item.CreatedAt).ToString() + "</span></p>";
                        html += "</div></div></a></li>";

                    }
                }

                return html;

            }
            else
            {
                foreach (var item in notifications)
                {
                    string followupType = "";
                    if (item.NotificationType.ToLower() == "client")
                    {
                        followupType = "ClientClick(" + item.NotificationId + ")";
                    }
                    else
                    {
                        followupType = "FollowupClickClick(" + item.NotificationId + ")";

                    }
                    if (item.isRead)
                    {
                        html += "<li class='notification-message' >";
                        html += "<a onclick='" + followupType + "'>";
                        html += "<div class='media'>";

                        html += "<div class='media-body'>";
                        html += "<p class='noti-details'>" + item.NotificationMessage.Replace("#Client#", item.ClientName).Replace("#ActivityOn#", (item.ActivityOn == Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]) ? "You" : item.AssignONUser)).Replace("#ActivityBy#", item.AssignByUser) + " </p>";
                        html += "<p class='noti-time'><span class='notification-time'>" + ActivityTime(item.CreatedAt).ToString() + "</span></p>";
                        html += "</div></div></a></li>";
                    }
                    else
                    {
                        html += "<li class='notification-message' >";
                        html += "<asp:Link onclick='" + followupType + "'>";
                        html += "<div class='media'>";

                        html += "<div class='media-body'>";
                        html += "<p class='noti-details'><span class='noti-title '>" + item.NotificationMessage.Replace("#Client#", item.ClientName).Replace("#ActivityOn#", (item.ActivityOn == Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]) ? "You" : item.AssignONUser)).Replace("#ActivityBy#", item.AssignByUser) + "</span>  </p>";
                        html += "<p class='noti-time'><span class='notification-time'>" + ActivityTime(item.CreatedAt).ToString() + "</span></p>";
                        html += "</div></div></a></li>";

                    }
                }
               return html;

            }



        }

        private string ActivityTime(DateTime dateTime)
        {
            TimeSpan span = DateTime.Now.Subtract(dateTime);
            string datespan = "";
            if (span.TotalDays > 0)
            {
                int rounded = (int)Math.Round(span.TotalDays);
                datespan = rounded.ToString() + " days ago";
            }
            else if (span.TotalHours > 0)
            {
                int rounded = (int)Math.Round(span.TotalHours);

                datespan = rounded.ToString() + " hours ago";
            }
            else if (span.TotalMinutes > 0)
            {
                int rounded = (int)Math.Round(span.TotalMinutes);

                datespan = rounded.ToString() + " mints ago";
            }
            else
            {
                datespan = "added now";
            }
            return datespan;
        }

        private byte[] turnImageToByteArray(System.Drawing.Image img)
        {
            MemoryStream ms = new MemoryStream();
            img.Save(ms, System.Drawing.Imaging.ImageFormat.Bmp);
            return ms.ToArray();
        }
        private System.Drawing.Image DrawText(String text, string fontName, Color textColor, Color backColor)
        {
            //create a new image of the right size
            System.Drawing.Image img = new Bitmap(80, 80);

            Graphics drawing = Graphics.FromImage(img);
            Font font = new Font(fontName, 28);
            //paint the background
            drawing.Clear(backColor);

            //create a brush for the text
            Brush textBrush = new SolidBrush(textColor);

            drawing.DrawString(text, font, textBrush, 5, 15);

            drawing.Save();

            textBrush.Dispose();
            drawing.Dispose();

            return img;

        }

        protected void btnLogOut_Click(object sender, EventArgs e)
        {
            try
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {
                    reqCookies.Expires = DateTime.Now.AddDays(-1);
                }
                Response.Cookies.Add(reqCookies);



                Response.Redirect("~/Auth/Login.aspx");
            }
            catch (Exception exp)
            {


            }
        }



        protected void BtnChangePasswordNew_Click(object sender, EventArgs e)
        {
            try
            {
                string oldPassword = txtOldPassword11.Text.Trim();
                string NewPassword = TxtNewPassword.Text.Trim();
                int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                if (UserId > 0)
                {
                    Team team = teamRepository.ManageTeamGetById(UserId);

                    Status sts = Hashing.ValidatePassword(oldPassword, team.Password);
                    if (sts.Success)
                    {
                        string Password = Hashing.HashPassword(NewPassword);
                        bool check = teamRepository.UpdateTeamPassword(UserId, Password);
                        ucMsgChangePassword.ShowSuccessfullMessage("Password Change SuccessFully");



                    }
                    else
                    {
                        ucMsgChangePassword.ShowErrorMessage("You Provide Invalid Old Password ");

                    }
                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");

                }
            }
            catch (Exception exp)
            {
                ucMsgChangePassword.ShowErrorMessage(exp.Message);


            }



        }

        [WebMethod]

        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetNotification()
        {
            MasterPage masterPage=new MasterPage();
            int RoleId = Convert.ToInt32(HttpContext.Current.Request.Cookies["userInfo"]["RoleId"]);
            int UserId = Convert.ToInt32(HttpContext.Current.Request.Cookies["userInfo"]["UserId"]);

            NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();    
                 
            if (RoleId == 1 || RoleId == 2)
            {
                List<Notifications> notifications = notificationDataAccessLayer.NotificationsGetByUserId(-1).ToList();
                //if (notifications.FindAll(m => m.isAdminRead == false).Count() > 0)
                //{

                //    NotificationCount.InnerText = notifications.FindAll(m => m.isAdminRead == false).Count().ToString();
                //    spnMobileNotification.InnerText = notifications.FindAll(m => m.isAdminRead == false).Count().ToString();
                //}
                //else
                //{
                //    NotificationCount.Visible = false;
                //    spnMobileNotification.Visible = false;
                //}
                return masterPage.AddNotificationData(notifications, true);

            }
            else
            {
                List<Notifications> notifications = notificationDataAccessLayer.NotificationsGetByUserId(UserId).ToList();
                //if (notifications.FindAll(m => m.isRead == false).Count() > 0)
                //{

                //    NotificationCount.InnerText = notifications.FindAll(m => m.isAdminRead == false).Count().ToString();
                //    spnMobileNotification.InnerText = notifications.FindAll(m => m.isAdminRead == false).Count().ToString();
                //}
                //else
                //{
                //    NotificationCount.Visible = false;
                //    spnMobileNotification.Visible = false;
                //}
               return masterPage.AddNotificationData(notifications, false);

            }
        }

        protected void btnReadAll_Click(object sender, EventArgs e)
        {
            try
            {
                NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();

                int RoleId = HttpContext.Current.Request.Cookies["userInfo"]["RoleId"].ToInt32();

                if (RoleId == 1 || RoleId == 2)
                {
                    notificationDataAccessLayer.MarkAllAsReadAdmin();

                }
                else
                {
                    int UserId= HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToInt32();
                    notificationDataAccessLayer.MarkAllAsReadNormalUser(UserId);
                }

                Page.Response.Redirect(Page.Request.Url.ToString(), true);
            }
            catch (Exception)
            {

                
            }
        }
    }
    }