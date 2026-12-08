using CRM.Model;
using BLL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ExtensionMethods;
using System.Data;
using _Helper;

namespace CRM.Portals.ManageTeam
{
    public partial class ManageTeam : System.Web.UI.Page
    {
       TeamRepository teamRepository = new TeamRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "My Team";

                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                GetTeamList();
                LoadRole();
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
                {

                }
                else
                {
                    btnAddTeamMember.Visible = false;
                    divBtnAssignment.Visible = false;


                }
                
            }
        }

        protected void BtnSave_Click(object sender, EventArgs e)
        {
            try
            {
                Team team = new Team();
                team.FirstName = txtFirstName.Text;
                team.LastName = txtLastName.Text;
                team.Designation = txtDesignation.Text;
                team.Email = txtEmail.Text;
                team.PhoneNo = txtPhoneNo.Text;
                team.WhatsappNo = txtWhatsAppNo.Text;
                team.CompanyName = txtCompanyName.Text;
                team.IsSuperUser = Convert.ToBoolean(chkIsSuperUser.Checked);
                team.RoleId = Convert.ToInt32(ddlRoleId.SelectedValue);
                if (team.RoleId<=0)
                {
                   Uc_Msg2.ShowErrorMessage("Select a Valid Role");
                    return;
                }
                team.Password = Hashing.HashPassword(TxtPassword.Text);


                team.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                teamRepository.Insert(team);

                txtFirstName.Text = "";
                txtLastName.Text= "";
                txtDesignation.Text = "";
                txtEmail.Text = "";
                txtPhoneNo.Text = "";
                txtWhatsAppNo.Text = "";
                txtCompanyName.Text = "";
                TxtPassword.Text = "";
                chkIsSuperUser.Checked = false;
                Convert.ToInt32(ddlRoleId.SelectedValue);
                
                Uc_Msg2.ShowSuccessfullMessage("ManageTeam Added SuccessFully");
                GetTeamList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);


            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }



        }
        protected void RepeaterManageTeam_ItemCommand (object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "editmanageteam")
            {
           
                int id = Convert.ToInt32(e.CommandArgument);
                Team team = teamRepository.ManageTeamGetById(id);
                txtUpdateFirstName.Text = team.FirstName.ToString();
                txtUpdateLastName.Text = team.LastName.ToString();
                txtUpdateDesignation.Text = team.Designation.ToString();
                txtUpdateEmail.Text = team.Email.ToString();
                txtUpdatePhoneNo.Text = team.PhoneNo.ToString();
                txtUpdateWhatsAppNo.Text = team.WhatsappNo.ToString();
                txtUpdateCompanyName.Text = team.CompanyName.ToString();
                ddlupdateRoleId.SelectedValue = team.RoleId.ToString();
                hdnTeamId.Value = team.TeamId.ToString();
                chkUpdateIsSuperUser.Checked = team.IsSuperUser;
                // ClientScript.RegisterStartupScript(this.GetType(), "popup", "openmodelpopup();", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openModal();", true);

            }
            else if (e.CommandName.ToLower() == "deletemanageteam")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    Team team = teamRepository.ManageTeamGetById(id);
                    teamRepository.Delete(team);
                    GetTeamList();
                    uc_msg.ShowSuccessfullMessage("ManageTeam Delete Successfull");
                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
                
                uc_msg.ShowSuccessfullMessage("Team Member Deleted Successfully");
            }
        }
  



        public void GetTeamList()
        {
            int userId = -1;
            if (Request.Cookies["userInfo"]["RoleId"].ToInt32() !=1)
            {
                userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            }
            Page.Title = "Team";
            Team team = new Team();
            if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
            {
                RepeaterManageTeam.DataSource = teamRepository.ManageTeamGetAll(-1);
                RepeaterManageTeam.DataBind();
            }
            else
            {
                RepeaterManageTeam.DataSource = teamRepository.TeamMemberGetByTeamId(userId);
                RepeaterManageTeam.DataBind();
            }
       
        }
        protected void btnUpdateManageTeam_Click(object sender, EventArgs e)
        {
            try
            {
                Team team = new Team();
                team.TeamId = hdnTeamId.Value.ToInt32();
                team.FirstName = txtUpdateFirstName.Text.Trim();
                team.LastName = txtUpdateLastName.Text.Trim();
                team.Designation = txtUpdateDesignation.Text.Trim();
                team.Email = txtUpdateEmail.Text.Trim();

                team.PhoneNo = txtUpdatePhoneNo.Text.Trim();
                team.WhatsappNo = txtUpdateWhatsAppNo.Text.Trim();
                team.CompanyName = txtUpdateCompanyName.Text.Trim();
                team.RoleId = ddlupdateRoleId.SelectedValue.ToInt32();
                team.IsSuperUser = Convert.ToBoolean(chkUpdateIsSuperUser.Checked);
                team.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                teamRepository.UpdateManageTeam(team);
                uc_msgUpdate.ShowSuccessfullMessage("Client Updated SuccessFully");
                GetTeamList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdate.ShowErrorMessage(exp.Message);
            }

        }
        
        private void LoadRole()
        {
            try
            {   
                DataTable dt = new DataTable();
                dt = genericDDLRepository.RoleGetAll();
                ddlRoleId.DataSource = dt;
                ddlRoleId.DataTextField = "RoleName";
                ddlRoleId.DataValueField = "RoleId";
                ddlRoleId.DataBind();
                ddlRoleId.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlupdateRoleId.DataSource = dt;
                ddlupdateRoleId.DataTextField = "RoleName";
                ddlupdateRoleId.DataValueField = "RoleId";
                ddlupdateRoleId.DataBind();
                ddlupdateRoleId.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }
    }
}