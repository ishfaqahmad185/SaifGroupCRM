using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class ColdCallingModel
    {

        public int ColdCallingId { get; set; }
        public int SNo { get; set; }
        public string Name { get; set; }
        public string ContactNumber { get; set; }
        public string Email { get; set; }
        public string Address { get; set; }
        public string Status { get; set; }
        public string ConvertedToLead { get; set; }
        public string AssignedTo { get; set; }
        public int AssignedTo_Int { get; set; }
        public int ProjectId { get; set; }
        public string Remarks { get; set; }

        public int UserId { get; set; }
        public DateTime sysTime { get; set; }
        public string CreatedDate { get; set; }

        public ColdCallingModel()
        {
            ColdCallingId = -1;
            SNo =  - 1;
            Name = string.Empty;
            ContactNumber = string.Empty;
            Email = string.Empty;
            Address = string.Empty;
            Status = string.Empty;
            ConvertedToLead = string.Empty;
            Remarks = string.Empty;
            AssignedTo = string.Empty;
            UserId =-1;
            ProjectId = -1;

        }
    }
}