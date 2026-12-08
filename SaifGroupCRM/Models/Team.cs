using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using CRM.Portals;


namespace CRM.Model
{
    public class Team
    {
        public int TeamId { get; set; }
        public String FirstName { get; set; }
        public String LastName { get; set; }
        public String Designation { get; set; }
        public String Email { get; set; }
        public String PhoneNo { get; set; }
        public String WhatsappNo { get; set; }
        public String CompanyName { get; set; }
        public int RoleId { get; set; }
        public String Password  { get; set; }
        public String ConfirmPassword  { get; set; }
        public int UserId { get; set; }
        public Boolean IsSuperUser { get; set; }

       public Team()
        {
            TeamId = 0;
            UserId = 0;
            FirstName = String.Empty;
            LastName = String.Empty;
            Designation = String.Empty;
            Email = String.Empty;
            PhoneNo = String.Empty;
            WhatsappNo = String.Empty;
            CompanyName = String.Empty;
            RoleId = 0;
            Password = String.Empty;
            ConfirmPassword = String.Empty;
            IsSuperUser = false;
        }
    }
    public class AssignTo
    {
        public int AssignId { get; set; }
        public int AssignToHOD { get; set; }
        public int AssignToNormalUser { get; set; }
        public AssignTo()
        {
            AssignId = 0;
            AssignToHOD = 0;
            AssignToNormalUser = 0;

        }
    }

   
}