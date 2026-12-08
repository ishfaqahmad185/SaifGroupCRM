using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class TaskModel
    {
        public int TaskId { get; set; }
        public String TaskName { get; set; }
        public int AssignedTo { get; set; }
        public int Category { get; set; }
        public DateTime DueDate { get; set; }
        [DataType(DataType.Date)]
        [DisplayFormat(ApplyFormatInEditMode = true, DataFormatString = "{dd-MMM-yyyy}")]
        public String Progress { get; set; }
        public int Status { get; set; }
        public int Priority { get; set; }
        public int UserId { get; set; }

        public String RelatedTo { get; set; }

        public string Details { get; set; }

        public TaskModel()
        {
            TaskId = 0;
            TaskName = String.Empty;
            AssignedTo = 0;
            Category = 0;
            Progress = String.Empty;
            Status = 0;
            Priority = 0;
            UserId = 0;
            RelatedTo = String.Empty;
            Details = String.Empty; 
        }
    }
    
}