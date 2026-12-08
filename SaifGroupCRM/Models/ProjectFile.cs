using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class ProjectFile
    {
        public int ProjectFileId { get; set; }
        public int ProjectId { get; set; }
        public string FileName  { get; set; }
        public string FileURL { get; set; }
        public string FileType { get; set; }
        public string Description { get; set; }
        public string UniqueName { get; set; }
        public string CompanyName { get; set; }
        public string ProjectURL { get; set; }

        public string FileImgsave { get; set; }
        public int UserId { get; set; }

        public ProjectFile()
        {
            ProjectFileId = 0;
            ProjectId = 0;
            FileName = string.Empty;
            FileURL = string.Empty;
            FileType = string.Empty;
            
            UniqueName = string.Empty;
            Description = string.Empty;
            FileImgsave = string.Empty;
            UserId = -1;


        }
    }
    
}