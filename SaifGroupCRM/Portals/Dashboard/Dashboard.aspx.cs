using BLL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CRM.Models;
using ExtensionMethods;
using System.Data;
using _Helper;
using CRM.Model;
using System.Web.Services;
using System.Web.Script.Services;

namespace CRM.Portals.Dashboard
{
    public partial class Dashboard : System.Web.UI.Page
    {
        DashboardRepository dashboardRepository = new DashboardRepository();

        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "DashBoard";
                try
                {
                    HttpCookie reqCookies = Request.Cookies["userInfo"];
                    if (reqCookies != null)
                    {

                    }
                    else
                    {
                       Response.Redirect("~/Auth/Login.aspx");
                    }
                    int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    int RoleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
                    Boolean isSuperuser = Request.Cookies["userInfo"]["IsSuperuser"].ToBool();

                    if (RoleId == 5)
                    {
                        BindDashboardDataTeamMember(userId);
                        divTotalHod.Visible = false;
                        divTotalAdmin.Visible = false;
                        divTotalUser.Visible = false;
                        divTotalTeamMember.Visible = false;
                        divclassCEO.Visible = false;
                        adminInfo.Visible = false;
                        allClientSummary.Visible = false;
                        allClientTotal.Visible = false;
                        allclientLostLead.Visible = false;
                        allclientSuccessLead.Visible = false;
                        allClientNewLead.Visible = false;
                    }
                 
                    else
                    {
                        if (RoleId == 1 || RoleId == 2)
                        {


                        }
                        else if (isSuperuser == true){

                            divTotalHod.Visible = false;
                            divTotalAdmin.Visible = false;
                            divTotalUser.Visible = false;
                            divTotalTeamMember.Visible = false;
                            divclassCEO.Visible = false;
                            adminInfo.Visible = false;
                        }
                        else
                        {
                            divTotalHod.Visible = false;
                            divTotalAdmin.Visible = false;
                            divTotalUser.Visible = false;
                            divTotalTeamMember.Visible = false;
                            divclassCEO.Visible = false;
                            adminInfo.Visible = false;
                            allClientSummary.Visible = false;
                            allClientTotal.Visible = false;
                            allclientLostLead.Visible = false;
                            allclientSuccessLead.Visible = false;
                            allClientNewLead.Visible = false;
                        }
                           
                        //BindDashboardDataAdmin();
                        BindDashboardDataTeamMember(userId);
                    }

                    int roleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
                    if (roleId != 5)
                    {

                        if (roleId == 1 || roleId == 2)
                        {
                            GetTeamTable(-1);
                        }
                        else
                        {
                            int id = Request.Cookies["userInfo"]["UserId"].ToInt32();
                            GetTeamTable(id);
                        }


                    }
                    else
                    {
                        divMyTeamClientsDetail.Visible = false;
                      
                    }

                }
                catch (Exception exp)
                {

                    Uc_Msg2.ShowErrorMessage(exp.Message);
                }
            }
        }

        private void GetTeamTable(int userId)
        {

            DataTable dataTable1 = dashboardRepository.GetTeamCountsByUserRole(userId);
            gvMyTeamInfo.DataSource = dataTable1;
            gvMyTeamInfo.DataBind();

            rptActivityData.DataSource = dataTable1;
            rptActivityData.DataBind();
            // Here we add five DataRows.



        }

      

        protected void gvMyTeamInfo_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(e.CommandArgument);

                string user = ForgetPasswordHelper.EncodeDataToBase64(id.ToString());
                if (e.CommandName.ToLower() == "teamdetail")
                {
                  

                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user);



                }
                else if (e.CommandName.ToLower() == "teamdetail-newleads") {
                    

                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user+ "&statusId=" + 1);
                }
                else if (e.CommandName.ToLower() == "teamdetail-successleads")
                {


                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user + "&statusId=" + 6);
                }
                else if (e.CommandName.ToLower() == "teamdetail-lostleads")
                {


                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user + "&statusId=" + 5);
                }
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }



        private void BindDashboardDataTeamMember(int userId)
        {

            Dashboards dashboard = dashboardRepository.DashboardGetAllTeamMemberData(userId);
           
            totalleads.InnerText = dashboard.TotalLead.ToString();
            h3TotalNewLeads.InnerText = dashboard.TotalNotContacted.ToString();
            totallost.InnerText = dashboard.TotalLost.ToString();
            H3TotalSuccessLeads.InnerText = dashboard.TotalSuccessLead.ToString();
            H3TotalActivity.InnerText = dashboard.TotalActivity.ToString();
            h3PastActivity.InnerText = dashboard.PastActivity.ToString();
            h3TodayActivity.InnerText = dashboard.TodayActivity.ToString();
            h3UpcommingActivity.InnerText = dashboard.UpcommongActivity.ToString();
            h3OverDueActivity.InnerText = dashboard.OverDueActivity.ToString();
            H1allClienttotal.InnerText= dashboard.AllClients.ToString();
            h2allClientNewLead.InnerText= dashboard.AllNewClients.ToString();
            H3allclientLostLead.InnerText= dashboard.AllLostClients.ToString();
            H4allclientSuccessLead.InnerText= dashboard.AllSuccessClients.ToString();
            h3TodayCalls.InnerText= dashboard.TodayCalls.ToString();
            h3TotalCalls.InnerText= dashboard.TotalCalls.ToString();
            h3UpcomingCalls.InnerText= dashboard.UpcomingCalls.ToString();
            h3TotalMeetings.InnerText= dashboard.TotalMeetings.ToString();
            h3TodayMeetings.InnerText= dashboard.TodayMeetings.ToString();
            h3UpcomingMeetins.InnerText= dashboard.UpcomingMeetings.ToString();
            if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
            {
                divTodayActivity.Visible = false;
                divTotalActivity.Visible = false;
                divPastActivity.Visible = false;
                divOverDueActivity.Visible = false;
                divUpcommingActivity.Visible = false;
                divTotalLeads.Visible = false;
                divTotalNewLeads.Visible = false;
                divLostClosed.Visible = false;
                divTotalSuccessLeads.Visible = false;

            }
            if(Request.Cookies["userInfo"]["RoleId"].ToInt32()==1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
            {
                BindDashboardDataAdmin();
            }

        }


        private void BindDashboardDataAdmin()
        {
            
                Dashboards dashboard = dashboardRepository.DashboardGetAll();
        
                totalhods.InnerText = dashboard.TotalHOD.ToString();
                totaladmins.InnerText = dashboard.TotalAdmin.ToString();
                totalusers.InnerText = dashboard.TotalUsers.ToString();
                totalteam.InnerText = dashboard.TotalTeam.ToString();
                H3TotalCEO.InnerText = dashboard.TotalCEO.ToString();
              
         
                //string data = dashboardRepository.DashboardGetLeadsByMonth();
                //string data2 = dashboardRepository.DashboardGetLeadsSuccessByMonth();
                //hdnTotalLeadsByMonth.Value = data;
                //hdnTotalLeadsSuccessByMonth.Value = data2;
                //hdnTotalLeadsNewByMonth.Value = dashboardRepository.DashboardGetLeadsNewByMonth(); ;
                //hdnTotalLeadsLostByMonth.Value = dashboardRepository.DashboardGetLeadsLostByMonth(); ;
          

        }

        protected void btnTotalLeads_Click(object sender, EventArgs e)
        {
            try
            {
               
                Response.Redirect("~/Portals/Clients/Clients.aspx");

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnNewLeads_Click(object sender, EventArgs e)
        {
            try
            {
            
                Response.Redirect("~/Portals/Clients/Clients.aspx?statusId=" + 1);

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnLostLeads_Click(object sender, EventArgs e)
        {
            try
            {
             
                Response.Redirect("~/Portals/Clients/Clients.aspx?statusId=" + 5);

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnSuccessLeads_Click(object sender, EventArgs e)
        {
            try
            {
           
                Response.Redirect("~/Portals/Clients/Clients.aspx?statusId="+6);

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }

        }

        protected void btnTotalActivity_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId);

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnUpcommingActivity_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId + "&statusId=" + 3);

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnTodayActivity_Click(object sender, EventArgs e)
        {
            try {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId + "&statusId=" + 2);
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnPastActivity_Click(object sender, EventArgs e)
        {
            try {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId + "&statusId=" +  1);
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnOverdueActivity_Click(object sender, EventArgs e)
        {
            try {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId + "&statusId=" + 4);
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        protected void rptActivityData_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(e.CommandArgument);
                string user = ForgetPasswordHelper.EncodeDataToBase64(id.ToString());

                if (e.CommandName.ToLower() == "teamdetail")
                {
                   

                    Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + user);



                }
                else if (e.CommandName.ToLower() == "teamdetail-todayactivity")
                {
                    Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + user + "&statusId=" + 2);
                }
                else if (e.CommandName.ToLower() == "teamdetail-pastactivity")
                {
                    Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + user + "&statusId=" + 1);
                }
                else if (e.CommandName.ToLower() == "teamdetail-overdueleads")
                {
                    Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + user + "&statusId=" + 4);
                }
                else if (e.CommandName.ToLower() == "teamdetail-upcomingleads")
                {
                    Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + user + "&statusId=" + 3);
                }

            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string UpdateNotificationStatus(int id)
        {
            try
            {
                NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();

                int RoleId = HttpContext.Current.Request.Cookies["userInfo"]["RoleId"].ToInt32();

                if(RoleId==1 || RoleId == 2)
                {
                    notificationDataAccessLayer.UpdateAdminNotification(id);
                }
                else
                {
                    notificationDataAccessLayer.UpdateNormaUserNotification(id);
                }


                return "True";
            }
            catch (Exception)
            {

                return "";
            }



        }

        protected void AllUserInfo_Click(object sender, EventArgs e)
        {
            try
            {
                LinkButton button = (LinkButton)sender;
                string id = button.CommandArgument.ToString();
                string user = ForgetPasswordHelper.EncodeDataToBase64(id);
                Response.Redirect("../../Portals/ManageTeam/TeamMemberInfo.aspx?data-id=" + user);
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);

            }
        }

        protected void AllLeadsInfo_Click(object sender, EventArgs e)
        {
            LinkButton button = (LinkButton)sender;
            string id = button.CommandArgument.ToString();
         
            Response.Redirect("../../Portals/Clients/UnAssignLeads.aspx?data-id=" + id);
        }

        protected void lnkTotalCalls_Click(object sender, EventArgs e)
        {
            try
            {
                LinkButton btn = (LinkButton)(sender);
                int StatusId = Convert.ToInt32(btn.CommandArgument);
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                Response.Redirect("~/Portals/FollowUps/FollowUps.aspx?activity=" + userId + "&statusId=" + StatusId);
            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }
    }
}