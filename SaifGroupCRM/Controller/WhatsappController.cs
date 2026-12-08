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
using ExtensionMethods;
using FacebookLeadAdsWebhooks.Model;
using FacebookLeadAdsWebhooks.Repository;
using Newtonsoft.Json;
using SaifGroupCRM.Models;

namespace FacebookLeadAdsWebhooks.Controller
{
    public class WhatsappController : ApiController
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

        public async Task<HttpResponseMessage> Post([FromBody] WhatappModel data)
        {
            try
            {
                WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
                UserRepository userRepository = new UserRepository();
               WhatsAppChat whatsAppChat=new WhatsAppChat();
                var json = new JavaScriptSerializer().Serialize(data);
                User user = new User();
                int LogDataId=logrepository.InsertLeadsJsonDataLog("Full Response",json);
                var entry = data.entry.FirstOrDefault();
                var change = entry?.changes.FirstOrDefault();
                if (change == null) return new HttpResponseMessage(HttpStatusCode.BadRequest);

                var contact=change?.value.contacts.FirstOrDefault();
                var message=change?.value.messages.FirstOrDefault();
                if (contact == null) return new HttpResponseMessage(HttpStatusCode.BadRequest);
                int clientId = whatsAppChatRepository.ClientGetByContactNumber(contact.wa_id);


                if (clientId <= 0)
                {
                    user.ClientMail = "";
                    user.ClientMail2 = "";
                    user.ClientContact = contact.wa_id;
                    user.ClientContact2 = message.from;
                    user.WhatsappContact = contact.wa_id;
                    user.DisplayName = contact.profile.name;
                    user.ClientFirstName = contact.profile.name.Trim().Split(' ').ToList().First();
                    user.ClientLastName = GetLastName(contact.profile.name.Trim());
                    user.CreatedTime = UnixTimeStampToDateTime(message.timestamp.ToDouble()).ToString("dd MMM,yyyy hh:mm tt");
                    user.LeadId = entry.id;
                    user.Remarks = message.text.body.Trim();
                    user.Remarks = message.text.body.Trim();
                    user.ProjectId = -1;
                    user.AddedFrom = "Whatsapp";
                     clientId = userRepository.Insert(user);

                    if (clientId <= 0)
                    {
                        int LeadsDataId = logrepository.InsertLeadsData(UnixTimeStampToDateTime(message.timestamp.ToDouble()).ToString("dd MMM,yyyy hh:mm tt"), clientId.ToString(), message.ToString(), "WhatsappPage", "Whatsapp Leads");

                        logrepository.LeadsLogAdd("Duplicate Recode Already Exists", LeadsDataId, -1, clientId, LogDataId);

                    }
                    else
                    {
                        int LeadsDataId = logrepository.InsertLeadsData(UnixTimeStampToDateTime(message.timestamp.ToDouble()).ToString("dd MMM,yyyy hh:mm tt"), clientId.ToString(), message.ToString(), "WhatsappPage", "Whatsapp Leads");

                        logrepository.LeadsLogAdd("Added Successfully", LeadsDataId, -1, clientId, LogDataId);

                    }
                }

                if (change.value.statuses == null)
                {

                    whatsAppChat.ChatText = message.text.body.Trim();
                    whatsAppChat.ChatUser = clientId;
                    whatsAppChat.isClient = true;
                    whatsAppChat.ClientId = clientId;
                    whatsAppChat.WhatsAppMessageId = message.id;

                    whatsAppChatRepository.Insert(whatsAppChat);
                }
               



                return new HttpResponseMessage(HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Trace.WriteLine($"Error-->{ex.Message}");
                Trace.WriteLine($"StackTrace-->{ex.StackTrace}");
                int LogDataId = logrepository.InsertLeadsJsonDataLog("Full Response", ex.Message);
                return new HttpResponseMessage(HttpStatusCode.BadGateway);
            }
        }

        #endregion Post Request

        private string GetLastName(string Fullname)
        {
            List<string> names = Fullname.Split(' ').ToList();
            string firstName = names.First();
            names.RemoveAt(0);

            return String.Join(" ", names.ToArray()) + ", " + firstName;
        }

        private static DateTime UnixTimeStampToDateTime(double unixTimeStamp)
        {
            // Unix timestamp is seconds past epoch
            DateTime dateTime = new DateTime(1970, 1, 1, 0, 0, 0, 0, DateTimeKind.Utc);
            dateTime = dateTime.AddSeconds(unixTimeStamp).ToLocalTime();
            return dateTime;
        }

    }
}
