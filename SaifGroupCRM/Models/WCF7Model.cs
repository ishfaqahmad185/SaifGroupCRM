using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace Models
{
    public class WCF7Model
    {
    
        public string title { get; set; }
        public FormData form_data { get; set; }
        public string hubsolutions_token { get; set; }
        public string cf_reference { get; set; }
        public string wp_cf_type { get; set; }
    }

    public class FormData
    {
        [JsonProperty("your-name")]
        public string YourName { get; set; }

        [JsonProperty("your-email")]
        public string YourEmail { get; set; }

        [JsonProperty("your-subject")]
        public string YourSubject { get; set; }

        [JsonProperty("your-message")]
        public string YourMessage { get; set; }

        [JsonProperty("your-first-name")]
        public string YourFirstName { get; set; }

        [JsonProperty("your-last-name")]
        public string YourLastName { get; set; }


        [JsonProperty("your-phone-number")]
        public string YourPhoneNo { get; set; }

        [JsonProperty("your-address-city")]
        public string  YourAddressCity{ get; set; }

        [JsonProperty("your-address-country")]
        public string YourAddressCountry { get; set; }
    }

    
}