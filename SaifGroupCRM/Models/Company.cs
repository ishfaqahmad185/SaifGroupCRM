using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class Company
    {
        public int CompanyId { get; set; }
        public string CompanyName { get; set; }
        public string CompanyTitle { get; set; }
        public string CompanyPhone { get; set; }
        public string CompanyWebsite { get; set; }
        public string CompanyLinkedin { get; set; }
        public string CompanyFacebook { get; set; }
        public string CompanyTwitter { get; set; }
        public string CompanyEmail { get; set; }
        public string CompanyAddress { get; set; }
        public int UserId { get; set; }
        public DateTime CompanyJoiningDate { get; set; }
        [DataType(DataType.Date)]
        [DisplayFormat(ApplyFormatInEditMode = true, DataFormatString = "{dd-MMM-yyyy}")]
        public string CompanyDescription { get; set; }


        public Company()
        {
            UserId = 0;
            CompanyName = string.Empty;
            CompanyTitle = string.Empty;
            CompanyPhone = string.Empty;
            CompanyWebsite = string.Empty;
            CompanyLinkedin = string.Empty;
            CompanyFacebook = string.Empty;
            CompanyTwitter = string.Empty;
            CompanyEmail = string.Empty;
            CompanyAddress = string.Empty;
            CompanyDescription = string.Empty;
            

            
        }
    }
}