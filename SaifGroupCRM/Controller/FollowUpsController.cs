using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using CRM.App_Code.BLL;

namespace CRM.Controller
{
    public class FollowUpsController : ApiController
    {
        AppRepository appRepository = new AppRepository();

        [HttpGet]
        public string Get()
        {
            return appRepository.FollowUpGetAll();
        }
    }
}
