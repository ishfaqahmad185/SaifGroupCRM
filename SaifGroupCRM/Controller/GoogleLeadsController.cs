using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.Http;
using System.Web.Script.Serialization;
using System.Web.UI;
using BLL;
using CRM.Model;
using CRM.Models;
using CRMWebAPP.Helper;
using FacebookLeadAdsWebhooks.Model;
using FacebookLeadAdsWebhooks.Repository;
using GoogleAdsFormData.Models;
using Newtonsoft.Json;

namespace FacebookLeadAdsWebhooks.Controller
{
    public class GoogleLeadsController : ApiController
    {
        logrepository logrepository = new logrepository();
        SendNotification sendNotification = new SendNotification();
        TeamRepository teamRepository = new TeamRepository();
        #region Get Request
        [HttpGet]

        public HttpResponseMessage Get()
        {


            try
            {

                var data = HttpContext.Current.Request.QueryString.AllKeys;
                foreach (var item in data)
                {
                    string datavalue = HttpContext.Current.Request.QueryString[item];
                    logrepository.InsertActivityLogs("Get Message", item, datavalue);
                }



                StringBuilder sb = new StringBuilder();


                sb.Append(data);



                sb.Clear();
                Console.WriteLine(data);
                var response = new HttpResponseMessage(HttpStatusCode.OK)
                {
                    Content = new StringContent(HttpContext.Current.Request.QueryString["hub.challenge"])

                };
                response.Content.Headers.ContentType = new MediaTypeHeaderValue("text/plain");
                return response;
            }
            catch (Exception exp)
            {


                return new HttpResponseMessage();
            }

        }
        #endregion Get Request

        #region Post Request

        [HttpPost]

        public async Task<HttpResponseMessage> Post([FromBody] GoogleAdsModel data)
        {
            try
            {
                UserRepository userRepository = new UserRepository();
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                var json = new JavaScriptSerializer().Serialize(data);

                int LogDataId=logrepository.InsertLeadsJsonDataLog("Full Response",json);
                User user = new User();
                foreach (var item in data.user_column_data)
                {
                    if (item.column_id.ToLower() == "email")
                    {
                        
                            user.ClientMail = item.string_value;
                            user.ClientMail2 = "-";

                        
                    }
                    else if (item.column_id.ToLower() == "phone_number")
                    {
                       
                            user.ClientContact = item.string_value;
                            user.ClientContact2 = "-";

                        
                    }
                    else if (item.column_id.ToLower() == "full_name")
                    {
                        user.DisplayName = item.string_value;

                    }

                    else if (item.column_id.ToLower() == "first_name")
                    {
                        user.ClientFirstName = item.string_value;
                    }
                    else if (item.column_id.ToLower() == "last_name")
                    {
                        user.ClientLastName = item.string_value;
                    }
                    else if (item.column_id.ToLower() == "city")
                    {
                        user.Address += " " + item.string_value;
                    }
                    else if (item.column_id.ToLower() == "country")
                    {
                        user.Address += " " + item.string_value;
                    }
                    else
                    {

                    }
                   
                }

                if (string.IsNullOrEmpty(user.DisplayName) & user.ClientFirstName.Count() > 1)
                {
                    user.DisplayName=user.ClientFirstName+ " "+user.ClientLastName;
                }

                user.AddedFrom = "Google Ads";
              
                user.ProjectId = 18;
                int clientId = userRepository.Insert(user);
                int LeadsDataId = logrepository.InsertLeadsData(DateTime.Now.ToString(), clientId.ToString(), data.ToString(), "", data.form_id.ToString());
                List<Team> listTeam = teamRepository.GetAllAdminAndSuperUser();
                foreach (var team in listTeam)
                {
                    await sendNotification.NotificationSend(team.TeamId, "Demo CRM", $"New Client  ({user.DisplayName})  Arrived from Google Ads  and compaine form is ({data.campaign_id})");

                }
                if (clientId <= 0)
                {
                    logrepository.LeadsLogAdd("Duplicate Recode Already Exists", LeadsDataId, -1, clientId, LogDataId);

                }
                else
                {
                    logrepository.LeadsLogAdd("Added Successfully", LeadsDataId, -1, clientId, LogDataId);

                }

                return new HttpResponseMessage(HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Trace.WriteLine($"Error-->{ex.Message}");
                Trace.WriteLine($"StackTrace-->{ex.StackTrace}");
                return new HttpResponseMessage(HttpStatusCode.BadGateway);
            }
        }

        #endregion Post Request

    }
}
