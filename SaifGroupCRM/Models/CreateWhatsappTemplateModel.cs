using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace SaifGroupCRM.Models
{
    public class CreateWhatsappTemplateModel
    {
        public string TemplateId { get; set; }
        public string HeaderType { get; set; }
        public string HeaderText { get; set; }
        public string MediaType { get; set; }
        public string MediaURL { get; set; }
       
        public string TemplateName { get; set; }
        public string Language { get; set; }
        public string Category { get; set; }
     
        public string BodyText { get; set; }
        public string FooterText { get; set; }
        public string FooterButtonURL { get; set; }
        public string FooterButtonText{ get; set; }
        public CreateWhatsappTemplateModel()
        {
            HeaderText =String.Empty;
            MediaType =String.Empty;
            FooterText =String.Empty;
            BodyText =String.Empty;
            MediaType=String.Empty;
            MediaURL =String.Empty;
            Language =String.Empty;
            Category =String.Empty;
            FooterButtonText =String.Empty;
            FooterButtonURL =String.Empty;  
            TemplateName =String.Empty;

        }
    }


}