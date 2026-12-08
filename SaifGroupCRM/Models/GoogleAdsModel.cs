using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace GoogleAdsFormData.Models
{
    public class GoogleAdsModel
    {
   
        public string lead_id { get; set; }
        public List<UserColumnDatum> user_column_data { get; set; }
        public string api_version { get; set; }
        public long form_id { get; set; }
        public long campaign_id { get; set; }
        public string google_key { get; set; }
        public bool is_test { get; set; }
        public string gcl_id { get; set; }
        public long adgroup_id { get; set; }
        public long creative_id { get; set; }
    }

    public class UserColumnDatum
    {
        public string column_name { get; set; }
        public string string_value { get; set; }
        public string column_id { get; set; }
    }


}