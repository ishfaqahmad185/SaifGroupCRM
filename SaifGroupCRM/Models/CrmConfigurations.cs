using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class CrmConfigurationsModal
    {
        public int CrmConfigurationsId { get; set; }

        public bool IsPremium { get; set; }

        public bool Leads { get; set; }
        public bool ColdCallings { get; set; }
        public bool Inventory { get; set; }
        public bool FollowUps { get; set; }


        public CrmConfigurationsModal()
        {
            CrmConfigurationsId = 0;
            IsPremium = false;
            Leads = false;
            ColdCallings = false;
            Inventory = false;  
            FollowUps = false;
        }


    }
}