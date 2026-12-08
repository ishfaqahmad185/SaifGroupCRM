using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace CRM.Models
{
    public class Dashboards
    {
        public int TotalLead { get; set; }
        public int TotalHOD { get; set; }
        public int TotalAdmin { get; set; }
        public int TotalUsers { get; set; }
        public int TotalTeam { get; set; }
        public int TotalCEO { get; set; }
        public int TotalSuccessLead { get; set; }
        public int TotalNotContacted { get; set; }
        public int TotalContacted { get; set; }
        public int TotalAttemptContacted { get; set; }
        public int TotalLost { get; set; }
        
        public int TotalActivity { get; set; }
        public int TodayActivity { get; set; }
        public int PastActivity { get; set; }
        public int UpcommongActivity { get; set; }
        public int OverDueActivity { get; set; }
        public int AllClients { get; set; }
        public int AllNewClients { get; set; }
        public int AllLostClients { get; set; }
        public int AllSuccessClients { get; set; }


        public int TotalCalls { get; set; }
        public int TodayCalls { get; set; }
        public int UpcomingCalls { get; set; }

        public int TotalMeetings { get; set; }
        public int TodayMeetings { get; set; }
        public int UpcomingMeetings { get; set; }



        public Dashboards()
        {

            TotalLead = 0;
            TotalHOD = 0;
            TotalAdmin = 0;
            TotalUsers = 0;
            TotalTeam = 0;
            TotalSuccessLead = 0;
            TotalNotContacted = 0;
            TotalContacted = 0;
            TotalAttemptContacted = 0;
            TotalLost = 0;
            TodayActivity = 0;
            TodayActivity = 0;
            UpcommongActivity = 0;
            PastActivity = 0;
            OverDueActivity = 0;
            TotalCEO = 0;
            TodayCalls = 0;
            TotalCalls= 0;
            UpcomingCalls= 0;
            TotalMeetings= 0;
            TodayMeetings= 0;
            UpcomingMeetings= 0;
            
            


        }
    }
}