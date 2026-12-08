using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Models
{
    public class CustomDataModel
    {
   
        public string lead_id { get; set; }
       
        public string api_version { get; set; }

        public string first_name { get; set; }
        public string last_name { get; set; }
        public string phone_no { get; set; }
        public string email { get; set; }
        public string country { get; set; }
        public string city { get; set; }
     
        public string full_name { get; set; }

    }

    


}