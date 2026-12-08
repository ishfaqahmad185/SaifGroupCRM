using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class ColdCallingData
    {
        public int ColdCallingId { get; set; }
        public int SNo { get; set; }
        public String Name { get; set; }
        public String ContactNumber { get; set; }
        public String Email { get; set; }
        public String Address { get; set; }
        public String Status { get; set; }
        public String AssignedTo { get; set; }
        public String ConvertToLead { get; set; }
        public int UserId { get; set; }

        public ColdCallingData()
        {
            ColdCallingId = 0;
            SNo = 0;
            ContactNumber = String.Empty;
            Email = String.Empty;
            Address = String.Empty;
            Status = String.Empty;
            AssignedTo = String.Empty;
            ConvertToLead = String.Empty;
            UserId = 0;
        }
    }
}