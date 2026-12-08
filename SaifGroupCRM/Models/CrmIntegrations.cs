using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class CrmIntegrations
    {
        public int CrmIntegrationsId { get; set; }

        public bool FbIntegration { get; set; } 
        public bool WhatsAppIntegation { get; set; } 
        public bool GoogleAdsIntegration { get; set; } 
        public bool WordPressIntegration { get; set; } 
        public bool CustomWebsiteIntegration { get; set; } 
        public bool TypeOfFormsIntegration { get; set; }

        public CrmIntegrations()
        {
            CrmIntegrationsId = 0;
            FbIntegration = false;
            WhatsAppIntegation = false; 
            GoogleAdsIntegration = false;
            WordPressIntegration = false;
            CustomWebsiteIntegration = false;
            TypeOfFormsIntegration = false;

        }
    }
}