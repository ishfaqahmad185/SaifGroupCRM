using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class ActivitiesLog
    {
        public int Id { get; set; }
        public int ClientId { get; set; }
        public int user_id { get; set; }
        public int statusId { get; set; }
        public string activity { get; set; }
        public string description { get; set; }
        public string comments { get; set; }
        public int f_key { get; set; }
        public string table_name { get; set; }
        public int cat_id { get; set; }
        public int isImportant { get; set; }
        public int IsShow { get; set; }
        public DateTime create_at { get; set; }

        public ActivitiesLog()
        {
            Id = 0;
            ClientId = 0;
            user_id = 0;
            activity = string.Empty;
            description = string.Empty;
            comments = string.Empty;
            f_key = 0;
            table_name = string.Empty;
            cat_id = 0;
            isImportant = 0;
            IsShow = 0;
            create_at = DateTime.Now;

    }
}
}