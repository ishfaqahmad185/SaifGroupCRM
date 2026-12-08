using BLL;
using CRM.App_Code.BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using Newtonsoft.Json;

using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SaifGroupCRM.Portals.Reports
{
    public partial class CCMCReports : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        CCMCSettingsRepository cCMCSettingsRepository = new CCMCSettingsRepository();
        TeamRepository teamRepository=new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                

                HODAndNormalUser();
                ReportType();
               
              
                txtFromDate.Text = DateTime.Now.AddYears(-1).ToString("yyyy-MM-dd");
                txtToDate.Text = DateTime.Now.AddYears(1).ToString("yyyy-MM-dd");
                divTotalTarget.Visible=false;
                divCCMCTable.Visible=false; 



            }
        }


        public void GetCCMCSettingsList(int reportType,int reportDays) 
        {
          
         
            DataTable dt = cCMCSettingsRepository.CCMCSettingsGetAll();
           
            DataRow dr = dt.Rows[0];

            decimal Calls = 0;
            decimal Clients = 0;
            decimal Meetings = 0;
            decimal Conversion = 0;

            if (reportType == 1)
            {
                double callsData = dr["Calls"].ToInt32() / reportDays;
                Calls = Math.Ceiling(callsData).ToDecimal();
                double ClientsData = dr["ClientRegistrations"].ToInt32() / reportDays;
                Clients = Math.Ceiling(ClientsData).ToDecimal();
                decimal MeetingsData = dr["Meating"].ToInt32() / reportDays;
                Meetings = Math.Ceiling(MeetingsData).ToDecimal();
                double ConversionData = dr["Conversions"].ToInt32() / reportDays;
                Conversion = Math.Ceiling(ConversionData).ToDecimal();
            }
            else if(reportType == 2)
            {
                Calls = Math.Round(dr["Calls"].ToDecimal() * reportDays).ToDecimal();
                Clients = Math.Round(dr["ClientRegistrations"].ToDecimal() * reportDays).ToDecimal();
                Meetings = Math.Round(dr["Meating"].ToDecimal() * reportDays).ToInt32();
                Conversion = Math.Round(dr["Conversions"].ToDecimal() * reportDays).ToDecimal();
            }
           
            spnCalls.InnerText = Calls==0 ? "1" :Calls.ToString();

            spnClientsRegistration.InnerText= Clients== 0 ? "1": Clients.ToString();
           spnConversions.InnerText=Conversion == 0 ? "1" : Conversion.ToString();
           spnMeating.InnerText=Meetings == 0 ? "1" : Meetings.ToString();
            
        }


       


        private void HODAndNormalUser()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.TeamLeadRole();
                ddlTeamId.DataSource = dt;
                ddlTeamId.DataTextField = "TeamLeadName";
                ddlTeamId.DataValueField = "TeamId";
                ddlTeamId.DataBind();
                ddlTeamId.Items.Insert(0, new ListItem("-Select-", "-1"));

            



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            try
            {
                HODAndNormalUser();
                ddlTeamId.SelectedIndex = 0;
                ddlReportType.SelectedIndex = 0;
                ReportType();
                txtFromDate.Text = DateTime.Now.AddYears(-1).ToString("yyyy-MM-dd");
                txtToDate.Text = DateTime.Now.AddYears(1).ToString("yyyy-MM-dd");
                divTotalTarget.Visible = false;
                divCCMCTable.Visible = false;

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnSearchReport_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlReportType.SelectedValue == "-1")
                {
                    uc_msg.ShowErrorMessage("Kindly Select Atleast one report type");
                    return;
                }
                string fromDate = "";
                string toDate = "";


                var ReportDate = GetReportDate().Split('|');

                fromDate=ReportDate[0];    
                toDate=ReportDate[1];


                string html = "";

               
                if (ddlTeamId.SelectedValue == "-1"){
                    DataTable dt = new DataTable();
                    dt = genericDDLRepository.TeamLeadRole();
                    int count = 1;
                    foreach(DataRow row1 in dt.Rows)
                    {
                        Team teamSingle = teamRepository.ManageTeamGetById(Convert.ToInt32(row1["TeamId"]));
                      html +=  BindReportData(teamSingle, fromDate, toDate);
                       
                      
                        count ++;
                    }

                 

                }
                else
                {
                    int TeamId = Convert.ToInt32(ddlTeamId.SelectedValue);
                    Team teamSingle = teamRepository.ManageTeamGetById(TeamId);
                 
                  html +=  BindReportData(teamSingle, fromDate, toDate);

                }


                divCCMCTable.InnerHtml = html;
                GetCCMCSettingsList(ReportDate[2].ToInt32(), ReportDate[3].ToInt32());


                divTotalTarget.Visible = true;
                divCCMCTable.Visible = true;
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }


        private string GetReportDate()
        {
            string fromDate = "";
            string toDate = "";
            int  reportType = 0;
            int  reportDays = 0;

            int ddlreportType = ddlReportType.SelectedValue.ToInt32();
            switch (ddlreportType)
            {
                case 1:

                     fromDate = DateTime.Now.ToString("dd-MMM-yyyy");
                toDate = DateTime.Now.ToString("dd-MMM-yyyy");
                    reportType=1;
                    reportDays = 30;
                break;
                case 2:
 fromDate = DateTime.Now.AddDays(-1).ToString("dd-MMM-yyyy");
                toDate = DateTime.Now.AddDays(-1).ToString("dd-MMM-yyyy");
                    reportType = 1;
                    reportDays = 30;
                    break;
                    case 3:
                    DateTime startOfWeek = DateTime.Today.AddDays(-1 * (int)(DateTime.Today.DayOfWeek));

                    fromDate = startOfWeek.ToString("dd-MMM-yyyy");
                    toDate = startOfWeek.AddDays(7).AddSeconds(-1).ToString("dd-MMM-yyyy");
                    reportType = 1;
                    reportDays = 4;
                    break ;
                    case 4:
                    DateTime startOfLastWeek = DateTime.Today.AddDays(-1 * (int)(DateTime.Today.DayOfWeek));

                    fromDate = startOfLastWeek.AddDays(-7).ToString("dd-MMM-yyyy");
                    toDate = startOfLastWeek.AddSeconds(-1).ToString("dd-MMM-yyyy");
                    reportType = 1;
                    reportDays = 4;
                    break ;
                case 5:
                    var today = DateTime.Today;
                    var startDate = new DateTime(today.Year, today.Month, 1);
                    fromDate = startDate.ToString("dd-MMM-yyyy");
                    toDate = startDate.AddMonths(1).AddDays(-1).ToString("dd-MMM-yyyy");
                    reportType = 1;
                    reportDays = 1;
                    break;
                case 6:
                    
                    var startLastMonth = new DateTime(DateTime.Now.AddMonths(-1).Year, DateTime.Now.AddMonths(-1).Month, 1);
                    fromDate = startLastMonth.ToString("dd-MMM-yyyy");
                    toDate = startLastMonth.AddMonths(1).AddDays(-1).ToString("dd-MMM-yyyy");
                    reportType = 1;
                    reportDays = 1;
                    break;
                case 7:

                    fromDate = txtFromDate.Text.ToString();
                    toDate = txtToDate.Text.ToString();
                    int monthsApart = 12 * (fromDate.ToDate().Year - toDate.ToDate().Year) + fromDate.ToDate().Month - toDate.ToDate().Month;
                 
                    reportType = 2;
                    reportDays= Math.Abs(monthsApart);


                    break;
                default :
                    fromDate = DateTime.Now.AddMonths(-1).ToString("dd-MMM-yyyy");
                    toDate = DateTime.Now.AddMonths(1).ToString("dd-MMM-yyyy");

                    break ;


            };



          
          
           

            return fromDate+"|"+toDate+"|"+reportType.ToString()+"|"+reportDays.ToString();
        }


        private string BindReportData(Team teamLead,string fromDate,string toDate)
        {
            string html = "";
            List<Team> teams = teamRepository.TeamMemberGetByTeamLeadId(teamLead.TeamId).ToList();
            
            CCMCSettingsModel cCMCReports = cCMCSettingsRepository.CCMCReportData(teamLead.TeamId, fromDate, toDate);


            html += "<div class=\"row\">";
            html += "<div class=\"col-sm-12\">";
            html += "<div class=\"card\">";
            html += "<div class=\"card-body\">";
            html += $"<h4>Team  ( {teamLead.FirstName} {teamLead.LastName} )</h4>";
            html += "<div class=\"row\">";
            html += "<div class=\"col-sm-12\">";
            html += "<table class=\"table table-inverse\">";
            html += "<thead>";
            html += "<tr>";
            html += "<td>Name</td>";
            html += "<td>Total Calls</td>";
            html += "<td>Total Meetings</td>";
            html += "<td>New Registration</td>";
            html += "<td>Conversitions</td>";
            html += "</tr>";
            html += "</thead>";
            html += "<tbody>";
            html += "<tr>";
            html += $"<td class=\"bold\"><h5>{teamLead.FirstName} {teamLead.LastName}</h5></td>";
            html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Calls}','Calls','{teamLead.TeamId}','{fromDate}','{toDate}')\" class='text-info'> {cCMCReports.Calls}</td>";
            html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Meating}','Meetings','{teamLead.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.Meating}</td>";
            html += $"<td onclick=\"GetFollowUpData('{cCMCReports.ClientRegistrations}','Clients','{teamLead.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.ClientRegistrations}</td>";
            html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Conversions}','Conversion','{teamLead.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.Conversions}</td>";
            html += "</tr>";
            foreach (var item in teams)
            {
                Team team = teamRepository.ManageTeamGetById(item.TeamId);
                 cCMCReports = cCMCSettingsRepository.CCMCReportData(item.TeamId, fromDate, toDate);
                html += "<tr>";
                html += $"<td>{team.FirstName} {team.LastName}</td>";

                html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Calls}','Calls','{team.TeamId}','{fromDate}','{toDate}')\" class='text-info'> {cCMCReports.Calls}</td>";
                html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Meating}','Meetings','{team.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.Meating}</td>";
                html += $"<td onclick=\"GetFollowUpData('{cCMCReports.ClientRegistrations}','Clients','{team.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.ClientRegistrations}</td>";
                html += $"<td onclick=\"GetFollowUpData('{cCMCReports.Conversions}','Conversion','{team.TeamId}','{fromDate}','{toDate}')\" class='text-info'>{cCMCReports.Conversions}</td>";
                html += "</tr>";
            }
            html += "</tbody>";

            html += "</table>";
            html += "</div>";
            html += "</div>";
            html += "</div>";
            html += "</div>";
            html += "</div>";
            html += "</div>";

            return html;
        }

        protected void ddlReportType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                ReportType();
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        private void ReportType()
        {
            if (ddlReportType.SelectedValue == "7")
            {
                divCustomDate.Visible = true;
            }
            else
            {
                divCustomDate.Visible = false;
            }
        }

        private int GetMonthDifference(DateTime startDate, DateTime endDate)
        {
            int monthsApart = 12 * (startDate.Year - endDate.Year) + startDate.Month - endDate.Month;
            return Math.Abs(monthsApart);
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetAllFollowUpData(string Type,string TeamId,string FormDate,string ToDate)
        {
            try
            {
                CCMCSettingsRepository cCMCSettingsRepository = new CCMCSettingsRepository();

                string jsonResult = "";

                int ProcedureType=0;
                if(Type =="Calls" || Type == "Meetings")
                {
                    ProcedureType = 1;
                }
                else
                {
                    ProcedureType = 2;                    
                }


                DataTable dataTable = cCMCSettingsRepository.GetDetailFollowups(ProcedureType, Type, TeamId.ToInt32(), FormDate, ToDate);

                jsonResult = JsonConvert.SerializeObject(dataTable);





                return jsonResult;
            }
            catch (Exception)
            {

                return "";
            }

        }

        
    }
}