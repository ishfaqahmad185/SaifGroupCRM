using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class WhatsappTemplate
    {

        public int TemplateId { get; set; }
        public string WhatsappTemplateId { get; set; }
        public string WhatsappTemplateName { get; set; }
        public string MediaUrl { get; set; }
        public int UserId { get; set; }
        public string FileType { get; set; }
        public string Language { get; set; }
    }

   
}