using BLL;
using CRM.Portals.ManageTeam;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Configurations
{
    public partial class AssignedToHoD : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "Team";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                Page.Title = "Assignment";
                TeamLeadAndTeamMember();
                GetTeamLeadAndTeamMemberList();
            }
        }
        private void TeamLeadAndTeamMember()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.HODRole();
                ddlAssignToHod.DataSource = dt;
                ddlAssignToHod.DataTextField = "HODName";
                ddlAssignToHod.DataValueField = "TeamId";
                ddlAssignToHod.DataBind();
                ddlAssignToHod.Items.Insert(0, new ListItem("-Select-", "-1"));

                dt = genericDDLRepository.TeamLeadGetAll();

                lvTeamMember.DataSource = dt;
                lvTeamMember.DataTextField = "NormalUserName";
                lvTeamMember.DataValueField = "TeamId";
                lvTeamMember.DataBind();



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }

        public void GetTeamLeadAndTeamMemberList()
        {
            try
            {
                Page.Title = "Team";
                AssignedTo assignedTo = new AssignedTo();
                RepeaterAssignUser.DataSource = teamRepository.HODandTeamLeadGetAll();
                RepeaterAssignUser.DataBind();
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }


        }

        
       
    
        protected void RepeaterAssignUser_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "del")
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    teamRepository.AssignToDelete(id, UserId);

                    GetHODandNormalUserList();
                    uc_msg.ShowSuccessfullMessage("ManageTeam Delete Successfull");

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
        }
        public void GetHODandNormalUserList()
        {
            try
            {
                Page.Title = "Team";
                AssignedTo assignedTo = new AssignedTo();
                RepeaterAssignUser.DataSource = teamRepository.HODandNormalUserGetAll();
                RepeaterAssignUser.DataBind();
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }


        }

        protected void BtnSaveAssignTo_Click(object sender, EventArgs e)
        {
            try
            {

                int HODID = Convert.ToInt32(ddlAssignToHod.SelectedValue);
                int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                foreach (var item in lvTeamMember.GetSelectedIndices())
                {

                    int NormalUser = Convert.ToInt32(lvTeamMember.Items[item].Value);
                    teamRepository.InsertAssignedToHOD(HODID, NormalUser, UserId);
                }
                uc_msg.ShowSuccessfullMessage("Assign SuccessFully");
                GetHODandNormalUserList();
                ddlAssignToHod.SelectedIndex = 0;
                lvTeamMember.SelectedIndex = 0;

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
    }
}