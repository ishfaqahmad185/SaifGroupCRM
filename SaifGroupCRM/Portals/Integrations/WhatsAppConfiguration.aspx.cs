using _Helper;
using BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace CRM.Portals.Integrations
{
   
    public partial class WhatsAppConfiguration : System.Web.UI.Page
    {
        FacebookIntegrationRepository facebookIntegrationRepo = new FacebookIntegrationRepository();
        WhatsAppChatRepository chatRepository = new WhatsAppChatRepository();
        protected string AppId { get; set; }
        protected string AppSecret { get; set; }
        WhatsappSettings whatsappSettings=new WhatsappSettings();
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
               
                StringBuilder sb = new StringBuilder();
                Page.Title = "Whatsapp Integration";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }

                if(Request.QueryString["isNotConfigured"] != null)
                {
                    bool isConfigured = Convert.ToBoolean(Request.QueryString["isNotConfigured"]);

                    if (isConfigured)
                    {
                        uc_msg_IsNotConfigured.ShowErrorMessage("Kindly Connect Your Whatsapps account first");
                    }
                }

           


                int userId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
             
             
                whatsappSettings = chatRepository.WhatsappConfigurationGet();
                AppId = whatsappSettings.AppId;
                AppSecret = whatsappSettings.AppSecret;
                if (whatsappSettings.IsConfigured)
                {



                     





                    DivPageList.InnerHtml = sb.ToString();
                    divConnectedPages.Visible = true;
                    divNotConnectedPages.Visible = false;
                }
                else
                {
                    divConnectedPages.Visible = false;
                    divNotConnectedPages.Visible = true;
                }
            }


        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string AddWhatsappIntegration( string userId, string userAccessToken,string expireIn)
        {
            try
            {

                WhatsAppChatRepository whatsAppChatRepo = new WhatsAppChatRepository();
                string value = HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToString();
                int CrBy = Convert.ToInt32(value);
                whatsAppChatRepo.WhatsappConfigurationInsert(userAccessToken,expireIn, userId,CrBy );
                return "true";
            }
            catch (Exception)
            {

                return "false";
            }

        }
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string DeleteWhatsappIntegration(string userId,string accessToken)
        {
            try
            {
                WhatsAppChatRepository whatsAppChatRepo = new WhatsAppChatRepository();
                string value = HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToString();
                int CrBy = Convert.ToInt32(value);
                whatsAppChatRepo.WhatsappConfigurationDelete(CrBy);
                return "true";
            }
            catch (Exception)
            {

                return "";
            }

        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string FacebookPageSubscribe(int integrationId)
        {
            try
            {
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                string value = HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToString();
                int CrBy = Convert.ToInt32(value);
                facebookIntegrationRepository.IntegrationSubscribeApp(integrationId);
                return "true";
            }
            catch (Exception)
            {

                return "";
            }

        }
    }
}