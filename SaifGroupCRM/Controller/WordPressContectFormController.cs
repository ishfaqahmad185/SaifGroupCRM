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
using Models;
using Newtonsoft.Json;

namespace FacebookLeadAdsWebhooks.Controller
{
    public class WordPressContectFormController : ApiController
    {
        logrepository logrepository = new logrepository();
        SendNotification sendNotification = new SendNotification();
        TeamRepository teamRepository = new TeamRepository();
        #region Get Request
        [HttpGet]

        public HttpResponseMessage Get(string hubsolutions_token)
        {


            try
            {
                if (hubsolutions_token == "0iyCaUxVCIYM")
                {
                    var response = new HttpResponseMessage(HttpStatusCode.OK)
                    {
                        Content = new StringContent(HttpContext.Current.Request.QueryString["hub.challenge"])

                    };
                    response.Content.Headers.ContentType = new MediaTypeHeaderValue("text/plain");
                    return response;

                }
                else
                {
                    return new HttpResponseMessage(HttpStatusCode.BadRequest);

                }


            }
            catch (Exception exp)
            {


                return new HttpResponseMessage();
            }

        }
        #endregion Get Request

        #region Post Request

        [HttpPost]

        public async Task<HttpResponseMessage> Post([FromBody] WCF7Model data)
        {
            try
            {
                
                    UserRepository userRepository = new UserRepository();
                    FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                    var json = new JavaScriptSerializer().Serialize(data);

                    int LogDataId = logrepository.InsertLeadsJsonDataLog("Full Response", json);
                    User user = new User();

                    user.ClientMail = data.form_data.YourEmail;

                    user.ClientContact = data.form_data.YourPhoneNo;
                    user.ClientContact2 = "-";
                    user.ClientMail2 = "-";
                    user.DisplayName = data.form_data.YourName;
                    user.ClientFirstName = data.form_data.YourFirstName;
                    user.ClientLastName = data.form_data.YourLastName;
                    user.Address += " " + data.form_data.YourAddressCity;
                    user.Address += " " + data.form_data.YourAddressCountry;


                    if (string.IsNullOrEmpty(user.DisplayName) & !string.IsNullOrEmpty(user.ClientFirstName))
                    {
                        user.DisplayName = user.ClientFirstName + " " + user.ClientLastName;
                    }





                    user.AddedFrom = "Custom Table";

                    user.ProjectId = 18;
                    int clientId = userRepository.Insert(user);
                    int LeadsDataId = logrepository.InsertLeadsData(DateTime.Now.ToString(), clientId.ToString(), data.ToString(), "", "");
                    List<Team> listTeam = teamRepository.GetAllAdminAndSuperUser();
                    foreach (var team in listTeam)
                    {
                        await sendNotification.NotificationSend(team.TeamId, "Demo CRM", $"New Client  ({user.DisplayName})  Arrived from Custom Website");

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
