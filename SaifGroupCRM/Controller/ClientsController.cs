
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Http;
using BLL;
using CRM.App_Code.BLL;
using RouteAttribute = System.Web.Http.RouteAttribute;


namespace CRM.Controller
{
    public class ClientsController : ApiController
    {
        AppRepository appRepository = new AppRepository();
        // GET: App


        [HttpGet]
        public string Get()
        {
            return appRepository.GetClientsApp();
        }
    }
}