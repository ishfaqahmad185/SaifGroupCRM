using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class FollowUp
    {
        public int FollowupId { get; set; }
        public int ClientId { get; set; }
        public int TeamId { get; set; }
        public int FollowupType { get; set; }
        public DateTime FollowUpDate { get; set; }
        [DataType(DataType.Date)]
        [DisplayFormat(ApplyFormatInEditMode = true, DataFormatString = "{dd-MMM-yyyy}")]
        public DateTime FollowUpTime { get; set; }
        [DataType(DataType.Time)]
        [DisplayFormat(ApplyFormatInEditMode = true, DataFormatString = "{0:hh:mm tt}")]
        public String Message { get; set; }
        public String Details { get; set; }
        public int Status { get; set; }
        public int UserId { get; set; }
        public int StatusId { get; set; }
        public String StatusName { get; set;}
        public String CallType { get; set;}

        public FollowUp()
        {
            FollowupId = 0;
            ClientId = 0;
            TeamId = 0;
            FollowupType = 0;
            Message = String.Empty;
            Details = String.Empty;
            CallType = String.Empty;
            Status = 0;
            UserId = 0;
            StatusName = String.Empty;
            StatusId = 0;
            

        }

    }
}