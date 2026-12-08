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
using Newtonsoft.Json;

namespace FacebookLeadAdsWebhooks.Controller
{
    public class WebhooksController : ApiController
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

        public async Task<HttpResponseMessage> Post([FromBody] JsonData data)
        {
            try
            {
                UserRepository userRepository = new UserRepository();
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                var json = new JavaScriptSerializer().Serialize(data);

                int LogDataId=logrepository.InsertLeadsJsonDataLog("Full Response",json);

                var entry = data.Entry.FirstOrDefault();
                var change = entry?.Changes.FirstOrDefault();
                if (change == null) return new HttpResponseMessage(HttpStatusCode.BadRequest);


                FacebookIntegration facebookIntegration = facebookIntegrationRepository.FacebookIntegrationGetById(change.Value.PageId);



                var leadUrl = $"https://graph.facebook.com/v12.0/{change.Value.LeadGenId}?access_token={facebookIntegration.FacebookPageToken}";
                var formUrl = $"https://graph.facebook.com/v12.0/{change.Value.FormId}?access_token={facebookIntegration.FacebookPageToken}";

                using (var httpClientLead = new HttpClient())
                {
                    User user = new User();
                    var response = await httpClientLead.GetStringAsync(formUrl);
                    logrepository.UpdateLeadsJsonDataLog(LogDataId, 1, response, "");
                    var newresponse = await httpClientLead.GetStringAsync(leadUrl);
                    if (!string.IsNullOrEmpty(response))
                    {
                        var jsonObjLead = JsonConvert.DeserializeObject<LeadFormData>(response);
                        int LeadsFormId = logrepository.InsertLeadsFormData(jsonObjLead.Id, "-", jsonObjLead.Locale, jsonObjLead.Name, jsonObjLead.Status);

                        //jsonObjLead.Name contains the lead ad name
                         
                        //If response is valid get the field data
                        using (var httpClientFields = new HttpClient())
                        {
                            var responseFields = await httpClientFields.GetStringAsync(leadUrl);
                            logrepository.UpdateLeadsJsonDataLog(LogDataId, 2, "", responseFields);
                            if (!string.IsNullOrEmpty(responseFields))
                            {
                                var jsonObjFields = JsonConvert.DeserializeObject<LeadData>(responseFields);
                                user.CreatedTime = jsonObjFields.CreatedTime;
                                user.LeadId = jsonObjFields.Id;
                                foreach (var item in jsonObjFields.FieldData)
                                {

                                    if (item.Name.ToLower() == "email")
                                    {
                                        if (item.Values.Count > 1)
                                        {
                                            user.ClientMail = item.Values[0];
                                            user.ClientMail2 = item.Values[1];

                                        }
                                        else
                                        {
                                            user.ClientMail = item.Values[0];
                                            user.ClientMail2 = "-";

                                        }
                                    }
                                    else if (item.Name.ToLower() == "phone_number")
                                    {
                                        if (item.Values.Count > 1)
                                        {
                                            user.ClientContact = item.Values[0];
                                            user.ClientContact2 = item.Values[1];

                                        }
                                        else
                                        {
                                            user.ClientContact = item.Values[0];
                                            user.ClientContact2 = "-";

                                        }
                                    }
                                    else if (item.Name.ToLower() == "full_name")
                                    {
                                        user.DisplayName = item.Values[0];

                                    }

                                    else if (item.Name.ToLower() == "first_name")
                                    {
                                        user.ClientFirstName = item.Values[0];
                                    }
                                    else if (item.Name.ToLower() == "last_name")
                                    {
                                        user.ClientLastName = item.Values[0];
                                    }
                                    else if (item.Name.ToLower() == "city")
                                    {
                                        user.Address += " " + item.Values[0];
                                    }
                                    else if (item.Name.ToLower() == "country")
                                    {
                                        user.Address += " " + item.Values[0];
                                    }
                                    else
                                    {

                                    }



                                }

                                user.AddedFrom = "facebook";
                                int ProjectId = userRepository.GetProjectByFacebookPageId(change.Value.PageId);
                                user.ProjectId = ProjectId;
                                int clientId = userRepository.Insert(user);
                                int LeadsDataId = logrepository.InsertLeadsData(jsonObjFields.CreatedTime, clientId.ToString(), responseFields, facebookIntegration.FacebookPageName, jsonObjLead.Name);
                                List<Team> listTeam = teamRepository.GetAllAdminAndSuperUser();
                                foreach(var team in listTeam)
                                {
                                    await sendNotification.NotificationSend(team.TeamId, "Demo CRM", $"New Client  ({user.DisplayName})  Arrived from facebook page ({facebookIntegration.FacebookPageName}) and compaine form is ({jsonObjLead.Name})");

                                }
                                if (clientId <= 0)
                                {
                                    logrepository.LeadsLogAdd("Duplicate Recode Already Exists", LeadsDataId, LeadsFormId, clientId, LogDataId);

                                }
                                else
                                {
                                    logrepository.LeadsLogAdd("Added Successfully", LeadsDataId, LeadsFormId, clientId, LogDataId);

                                }
                            }
                        }
                    }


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
