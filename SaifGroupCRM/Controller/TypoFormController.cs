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
    public class TypoFormController : ApiController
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
         
        public async Task<HttpResponseMessage> Post([FromBody] TypoForm data,string licensecode,string formtype)
        {
            try
            {
               
                UserRepository userRepository = new UserRepository();
                FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
                var json = new JavaScriptSerializer().Serialize(data);

                int LogDataId = logrepository.InsertLeadsJsonDataLog("Full Response", json);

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
