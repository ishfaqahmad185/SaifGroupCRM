using BLL;
using CRM.Models;

using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SaifGroupCRM.Portals.Integrations
{
    public partial class Integrations : System.Web.UI.Page
    {
        WhatsAppChatRepository whatsAppChatRepository=new WhatsAppChatRepository();
        FacebookIntegrationRepository facebookIntegrationRepo = new FacebookIntegrationRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "Facebook Integration";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }
                int userId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                int count = facebookIntegrationRepo.FacebookIntegrationGetByUserId(userId).ToList().Count();

                if(count > 0)
                {
                    spnStatusfacebook.InnerHtml = "Connected";
                    spnConnectedFacebook.InnerHtml = "Change Settings";

                }
                else
                {
                    
                    spnStatusfacebook.InnerHtml = "Not Connected";
                    spnConnectedFacebook.InnerHtml = "Connect";
                }

                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                if (whatsappSettings.IsConfigured)
                {
                    spnWhatsappNotConnected.InnerHtml = "Connected";
                    spnWhatsappConnected.InnerHtml = "Change Settings";
                }
                else
                {
                    spnWhatsappNotConnected.InnerHtml = "Not Connected";
                    spnWhatsappConnected.InnerHtml = "Connect";
                }
         
            }
        }


      
        }
    }
