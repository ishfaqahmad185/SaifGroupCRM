using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class User
    {

        public int ClientId { get; set; }
        public int ProjectId { get; set; }
        public string ClientFirstName { get; set; }
        public string ClientLastName { get; set; }
        public string DisplayName { get; set; }
        public string ClientMail { get; set; }
        public string ClientContact { get; set; }
        public string WhatsappContact { get; set; }
        public int UserId { get; set; }
        public int StatusId { get; set; }
        public string StatusName { get; set; }
        public int AssignTo { get; set; }
        public string AssignName { get; set; }
        public string CompanyName { get; set; }
        public string Designation { get; set; }
        public string Email { get; set; }
        public string PhoneNo { get; set; }
        public string RoleName { get; set; }
        public string ClientMail2 { get; set; }
        public string Address { get; set; }
        public string Remarks { get; set; }
        public string ClientContact2 { get; set; }
        public Boolean AddedFromLeads { get; set; }
        public DateTime sysTime { get; set; }
        public string CreatedTime { get; set; }
        public string CreatedDate { get; set; }
        public string AssignDate  { get; set; }
       
        public string LeadId { get; set; }
        public string IntresetedIn { get; set; }
        public string ClientType { get; set; }
        public Boolean IsDuplicate { get; set; }
        public string AddedFrom { get; set; }
        public string DuplicateIn { get; set; }




        public User()
        {
            ClientFirstName = string.Empty;
            ClientLastName  = string.Empty;
            DisplayName = string.Empty;
            ClientMail = string.Empty;
            ClientContact = string.Empty;
            WhatsappContact = string.Empty;
            UserId = -1;
            StatusName = string.Empty;
            Remarks = "";
            StatusId = 0;
            AssignName = string.Empty;
            CompanyName = string.Empty;
            Designation = string.Empty;
            Email = string.Empty;
            PhoneNo = string.Empty;
            RoleName = string.Empty;
            ClientContact2 = string.Empty;
            ClientMail2 = string.Empty;
            Address = string.Empty;
            AddedFromLeads = false;
            RoleName = string.Empty;
            LeadId = string.Empty;
            CreatedTime = string.Empty;
            IntresetedIn = string.Empty;
            ClientType = string.Empty;
            ProjectId = -1;
            AssignTo = -1;
            IsDuplicate= false;
            AddedFrom = string.Empty;
            DuplicateIn = string.Empty;
        }
   
    }
}