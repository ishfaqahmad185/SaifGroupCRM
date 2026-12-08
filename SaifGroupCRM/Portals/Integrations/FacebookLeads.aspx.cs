using _Helper;
using BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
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
    public partial class FacebookLeads : System.Web.UI.Page
    {
        FacebookIntegrationRepository facebookIntegrationRepo = new FacebookIntegrationRepository();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
               
                StringBuilder sb = new StringBuilder();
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
                List<FacebookIntegration> list = facebookIntegrationRepo.FacebookIntegrationGetByUserId(userId).ToList();
                if (list.Count() > 0)
                {
                    string[] array = { "bg-happy-itmeo", "bg-amy-crisp", "bg-gradient-purple", "bg-gradient-info", "bg-gradient-success", "bg-gradient-teal" };
                    int count = 0;
                    foreach (var item in list)
                    {

                        string pageId = '"'.ToString() + item.FacebookPageId + '"'.ToString();
                        string access_token = '"'.ToString() + item.FacebookPageToken + '"'.ToString();
                        string integrationId = '"'.ToString() + item.FacebookIntegrationId + '"'.ToString();






                        sb.Append("<div class='col-sm-4 mt-2 mb-2 pt-2 pb-2'>");
                        sb.Append("<div class='row'>");
                        if (item.SubscribeApp == false)
                        {
                            sb.Append("<div class='col-sm-12 mt-2 mb-2 pt-2 pb-2'>");
                            sb.Append("<span>Kindly Click on below Button to Subscripe Leadgen for " + item.FacebookPageName + " </span>");
                            sb.Append("</div>");
                        }
                        sb.Append("<div class='col-sm-12 mt-2 mb-2 pt-2 pb-2'>");
                        if (item.SubscribeApp == false)
                        {
                            sb.Append("<a onclick='SubscribePageWithLeadGun(" + pageId + "," + access_token + "," + integrationId + ")'>");

                        }
                        else
                        {
                            sb.Append("<a>");

                        }
                        sb.Append("<div class='card'>");
                        sb.Append("<div class='card-body " + array[count] + "'>");
                        sb.Append("<h4 class='text-white text-center'> ");
                        sb.Append(item.FacebookPageName);
                        sb.Append("</h4>");
                        sb.Append("</div>");
                        sb.Append("</div>");
                        sb.Append("</a>");
                        sb.Append("</div>");
                        sb.Append("</div>");
                        sb.Append("</div>");

                        if (count < 5)
                        {
                            count++;
                        }
                        else
                        {
                            count = 0;
                        }


                    }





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
        public static string AddFacebookIntegration(string pageName, string pageId, string pageAccessToken, string userId, string userAccessToken)
        {
            try
            {
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                string value = HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToString();
                int CrBy = Convert.ToInt32(value);
                facebookIntegrationRepository.Insert(pageId, pageName, pageAccessToken, userId, userAccessToken, CrBy);
                return "true";
            }
            catch (Exception)
            {

                return "false";
            }

        }
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string DeleteFacebookIntegration(string userId)
        {
            try
            {
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                string value = HttpContext.Current.Request.Cookies["userInfo"]["UserId"].ToString();
                int CrBy = Convert.ToInt32(value);
                facebookIntegrationRepository.DeleteIntegration(userId, CrBy);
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