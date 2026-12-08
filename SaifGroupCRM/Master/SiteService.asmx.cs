using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;
using System.Web.Script.Services;
using System.Web.Services;

    
    [System.Web.Script.Services.ScriptService]
  
    
    public class SiteService : System.Web.Services.WebService
    {

        [WebMethod]
        
        public static string HelloWorld()
        {
            return "Hello World";
        }

        [WebMethod]
    
    public string UpdateNotificationStatus(string id)
        {
            try
            {



                return "True";
            }
            catch (Exception)
            {

                return "";
            }

        }
    }

