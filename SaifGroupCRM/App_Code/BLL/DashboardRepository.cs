using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class DashboardRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public DashboardRepository()
        {

        }
        public Dashboards DashboardGetAll()
        {
            Dashboards dashboard = new Dashboards();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spDashboard_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new Dashboards();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
         
                    dashboard.TotalHOD = Convert.ToInt32(dataRow["TotalHod"].ToString());
                    dashboard.TotalAdmin = Convert.ToInt32(dataRow["TotalAdmin"].ToString());
                    dashboard.TotalCEO = Convert.ToInt32(dataRow["TotalCEO"].ToString());
                    dashboard.TotalUsers = Convert.ToInt32(dataRow["TotalTeamMember"].ToString());
                    dashboard.TotalTeam = Convert.ToInt32(dataRow["TotalTeamLead"].ToString());
                
                    

                }
            }
            return dashboard;
        }

        public Dashboards DashboardGetAllTeamMemberData(int id)
        {
            Dashboards dashboard = new Dashboards();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spDashboard_GetAllTeamMember";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new Dashboards();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    dashboard.TotalLead = Convert.ToInt32(dataRow["TotalLeads"].ToString());
                    dashboard.TotalNotContacted = Convert.ToInt32(dataRow["TotalNewLeads"].ToString());
                    dashboard.TotalLost = Convert.ToInt32(dataRow["TotalLostLeads"].ToString());
                    dashboard.TotalSuccessLead = Convert.ToInt32(dataRow["TotalSuccessLeads"].ToString());
                    dashboard.TotalActivity = Convert.ToInt32(dataRow["TotalActivity"].ToString());
                    dashboard.PastActivity = Convert.ToInt32(dataRow["PastActivity"].ToString());
                    dashboard.TodayActivity = Convert.ToInt32(dataRow["TodayActivity"].ToString());
                    dashboard.UpcommongActivity = Convert.ToInt32(dataRow["UpcommingActivity"].ToString());
                    dashboard.OverDueActivity = Convert.ToInt32(dataRow["OverDueActivity"].ToString());
                    dashboard.AllClients = Convert.ToInt32(dataRow["AllClients"].ToString());
                    dashboard.AllNewClients = Convert.ToInt32(dataRow["AllNewClients"].ToString());
                    dashboard.AllLostClients = Convert.ToInt32(dataRow["AllLostClients"].ToString());
                    dashboard.AllSuccessClients = Convert.ToInt32(dataRow["AllSuccessClients"].ToString());
                    dashboard.TotalCalls = Convert.ToInt32(dataRow["TotalCalls"].ToString());
                    dashboard.TodayCalls = Convert.ToInt32(dataRow["TodayCalls"].ToString());
                    dashboard.UpcomingCalls = Convert.ToInt32(dataRow["UpComingCalls"].ToString());
                    dashboard.TodayMeetings = Convert.ToInt32(dataRow["TodayMeetings"].ToString());
                    dashboard.TotalMeetings = Convert.ToInt32(dataRow["TotalMeetings"].ToString());
                    dashboard.UpcomingMeetings = Convert.ToInt32(dataRow["UpComingMeetings"].ToString());


                }
            }
            return dashboard;
        }

        public string DashboardGetLeadsByMonth()
        {
            string Data = "";
            string[] array = { "January", "February", "March", "April","May","June","July" ,"August","September","October","November","December" };
            int count = 0;
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_GetByMonth";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "";
            }
            else
            {
                foreach(var item in array)
                {
                    if (count == 0)
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data = "0";
                        }
                        else
                        {
                            Data = datatable.Rows[0][item].ToString();
                        }
                        count++;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data += "-0";
                        }
                        else
                        {
                            Data +="-"+ datatable.Rows[0][item].ToString();
                        }
                    }

                }

            }
            return Data;
        }

        public string DashboardGetLeadsSuccessByMonth()
        {
            string Data = "";
            string[] array = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" };
            int count = 0;
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSuccessLeads_GetByMonth";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "";
            }
            else
            {
                foreach (var item in array)
                {
                    if (count == 0)
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data = "0";
                        }
                        else
                        {
                            Data = datatable.Rows[0][item].ToString();
                        }
                        count++;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data += "-0";
                        }
                        else
                        {
                            Data += "-" + datatable.Rows[0][item].ToString();
                        }
                    }

                }

            }
            return Data;
        }
        public string DashboardGetLeadsNewByMonth()
        {
            string Data = "";
            string[] array = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" };
            int count = 0;
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spNewLeads_GetByMonth";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "";
            }
            else
            {
                foreach (var item in array)
                {
                    if (count == 0)
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data = "0";
                        }
                        else
                        {
                            Data = datatable.Rows[0][item].ToString();
                        }
                        count++;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data += "-0";
                        }
                        else
                        {
                            Data += "-" + datatable.Rows[0][item].ToString();
                        }
                    }

                }

            }
            return Data;
        }
        public string DashboardGetLeadsLostByMonth()
        {
            string Data = "";
            string[] array = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December" };
            int count = 0;
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLostLeads_GetByMonth";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "";
            }
            else
            {
                foreach (var item in array)
                {
                    if (count == 0)
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data = "0";
                        }
                        else
                        {
                            Data = datatable.Rows[0][item].ToString();
                        }
                        count++;
                    }
                    else
                    {
                        if (string.IsNullOrEmpty(datatable.Rows[0][item].ToString()))
                        {
                            Data += "-0";
                        }
                        else
                        {
                            Data += "-" + datatable.Rows[0][item].ToString();
                        }
                    }

                }

            }
            return Data;
        }

        public DataTable GetTeamCountsByUserRole(int userId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spGetTeamCountsByUserRole";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));

            datatable = powerDAL.Fetch(datatable);

           

            if (datatable == null)
            {
                return new DataTable();
            }
            else
            {
                return datatable;
            }

        }
    }
    
}
        
