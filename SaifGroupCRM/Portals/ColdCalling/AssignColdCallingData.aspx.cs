using BLL;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.ColdCalling
{
    public partial class AssignColdCallingData : System.Web.UI.Page
    {
        ColdCallingRepository coldCallingRepository = new ColdCallingRepository();
        TeamRepository teamRepository = new TeamRepository();
        ProjectFileRepository projectFileRepository = new ProjectFileRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "ColdCalling";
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

                    if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
                    {
                        GetAdminData();
                    }
                    else 
                    {
                        GetOtherTeamData();
                    }

                    if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 5)
                    {
                        btnColdColdCallingData.Visible = false;
                        btnAssignColdCalling.Visible = false;
                        btnDeleteColdCalling.Visible = false;
                        btnImportColdCalling.Visible = false;
                        btnRemoveColdCalling.Visible = false;
                        lnkColdColdCallingData.Visible = false;
                        lnkAssignColdCalling.Visible = false;
                        lnkDeleteColdCalling.Visible = false;
                        lnkImportColdCalling.Visible = false;
                        lnkRemoveColdCalling.Visible = false;
                    }
                    else if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
                    {

                    }
                    else
                    {
                        btnDeleteColdCalling.Visible = false;
                        btnImportColdCalling.Visible = false;
                        lnkDeleteColdCalling.Visible = false;
                        lnkImportColdCalling.Visible = false;
                        GetAllProjectData();
                        GetAllAssignProjectData();
                    }


                  



                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }

        }



        private void GetAdminData()
        {

            int totalData = coldCallingRepository.GetTotalCount(-1);
            txtTotalClients.Text = 0.ToString();
            rowGridView.Visible = false;
            txtTotalUnAssignUser.Text = totalData.ToString();
           
                GetAllTeamMember(3);
                GetAllProjectData();
            GetAllAssignProjectData();


        }
        
        private void GetOtherTeamData()
        {
            int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            int RoleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
            int totalData = coldCallingRepository.GetTotalCount(UserId);
            txtTotalClients.Text = 0.ToString();
            rowGridView.Visible = false;
            txtTotalUnAssignUser.Text = totalData.ToString();
           
                GetAllAssignTeamMember(UserId);


            
        }

        private void GetAllAssignTeamMember(int UserId)
        {
            try
            {
                ddlUsers.DataSource = teamRepository.TeamMemberGetByTeamLeadId(UserId);

                ddlUsers.DataTextField = "FirstName";
                ddlUsers.DataValueField = "TeamId";
                ddlUsers.DataBind();
                ddlUsers.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        private void GetAllTeamMember(int RoleId)
        {
            try
            {
                ddlUsers.DataSource = teamRepository.ManageTeamGetAll(RoleId);

                ddlUsers.DataTextField = "Title";
                ddlUsers.DataValueField = "TeamId";
                ddlUsers.DataBind();
                ddlUsers.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        private void GetAllProjectData()
        {
            try
            {
                ddlProjectId.DataSource = genericDDLRepository.ProjectDDL();

                ddlProjectId.DataTextField = "CompanyName";
                ddlProjectId.DataValueField = "CompanyId";
                ddlProjectId.DataBind();
                ddlProjectId.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        
        private void GetAllAssignProjectData()
        {
            try
            {
                ddlAssignProject.DataSource = genericDDLRepository.ProjectDDL();

                ddlAssignProject.DataTextField = "CompanyName";
                ddlAssignProject.DataValueField = "CompanyId";
                ddlAssignProject.DataBind();
                ddlAssignProject.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        protected void btnViewAllClient_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlUsers.SelectedValue.ToInt32() == -1)
                {
                    uc_msg.ShowErrorMessage("Kindly Select A Valid User");
                    return;
                }

                

                if (txtTotalClients.Text.Trim().ToInt32() == 0 || txtTotalUnAssignUser.Text.Trim().ToInt32() < txtTotalClients.Text.Trim().ToInt32())
                {
                    uc_msg.ShowErrorMessage("You Provided Invalid No of Clients");
                    return;
                }
                if(ddlProjectId.SelectedValue.ToInt32() == -1)
                {
                    uc_msg.ShowErrorMessage("invaild project");
                    return;
                }


                bindGridView();


                

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        private void bindGridView()
        {
            try
            {
                DataTable dt = new DataTable();
                int RoleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
                int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int ProjectId = ddlProjectId.SelectedValue.ToInt32();
                if (RoleId == 1 || RoleId == 2)
                {
                    dt = coldCallingRepository.GetAllUnAssignClients(-1, ProjectId);

                }
                else
                {
                    dt = coldCallingRepository.GetAllUnAssignClients(UserId, ProjectId);
                }
                grvColdCallingAssign.DataSource = dt;
                hdntotalCounts.Value = txtTotalClients.Text.Trim();
                grvColdCallingAssign.DataBind();
                rowGridView.Visible = true;
                if (txtTotalClients.Text.Trim().ToInt32() == txtTotalUnAssignUser.Text.Trim().ToInt32())
                {
                    CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");
                    chckheader.Checked = true;
                }

                txtTotalAssignUser.Text = grvColdCallingAssign.Rows.Count.ToString();

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
          
        }

        protected void chckchanged(object sender, EventArgs e)

        {
            txtTotalDuplicateClients.Text = "0";

            CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");

            foreach (GridViewRow row in grvColdCallingAssign.Rows)

            {

                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckheader.Checked == true)

                {
                    if (string.IsNullOrEmpty(txtTotalDuplicateClients.Text.Trim()))
                    {
                        txtTotalDuplicateClients.Text = "1";

                    }
                    else
                    {
                        txtTotalDuplicateClients.Text = (Convert.ToInt32(txtTotalDuplicateClients.Text) + 1).ToString();
                    }
                    chckrw.Checked = true;
                    row.BackColor = Color.LightGoldenrodYellow;
                  
                }
                else

                {
                    chckrw.Checked = false;
                    row.BackColor = Color.White;
                }

            }

        }

        protected void chckchanged2(object sender, EventArgs e)

        {
            int count = 0;
            txtTotalDuplicateClients.Text = "0";

            foreach (GridViewRow row in grvColdCallingAssign.Rows)

            {
              
                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckrw.Checked == true)

                {
                    if (string.IsNullOrEmpty(txtTotalDuplicateClients.Text.Trim()))
                    {
                        txtTotalDuplicateClients.Text = "1";

                    }
                    else
                    {
                        txtTotalDuplicateClients.Text = (Convert.ToInt32(txtTotalDuplicateClients.Text) + 1).ToString();
                    }
                    row.BackColor  = Color.LightGoldenrodYellow;
                 
                }
                else

                {
                    count=count+1;
                    row.BackColor = Color.White;
                }

            }

            if (count > 0)
            {
                CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");
                chckheader.Checked = false;
            }
            else
            {
                CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");
                chckheader.Checked = true;
            }

        }

        protected void grvColdCallingAssign_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                int count = hdntotalCounts.Value.ToInt32();

                if (count >= 0)
                {
                    if (e.Row.RowType == DataControlRowType.DataRow)
                    {
                        CheckBox chk = (CheckBox)e.Row.FindControl("CheckBox2");
                        chk.Checked = true;
                        e.Row.BackColor = Color.LightGoldenrodYellow;
                        if (string.IsNullOrEmpty(txtTotalDuplicateClients.Text.Trim()))
                        {
                            txtTotalDuplicateClients.Text = "1";

                        }
                        else
                        {
                            txtTotalDuplicateClients.Text = (Convert.ToInt32(txtTotalDuplicateClients.Text) + 1).ToString();
                        }
                    }

                    hdntotalCounts.Value = (count - 1).ToString();
                }


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnAssignClints_Click(object sender, EventArgs e)
        {
            try
            {
                if(ddlAssignProject.SelectedValue.ToInt32() <= 0)
                {
                    uc_msg1.ShowErrorMessage("Kindly Select Assign Project");
                    return;
                }
                int assignUser = ddlUsers.SelectedValue.ToInt32();
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int assignProject = ddlAssignProject.SelectedValue.ToInt32();
                foreach (GridViewRow row in grvColdCallingAssign.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("CheckBox2");
                    

                    if (chk.Checked)
                    {
                        HiddenField hdnColdCallingId = (HiddenField)row.FindControl("hdnColdCallingId");
                        int coldCallingId = hdnColdCallingId.Value.ToInt32();

                        coldCallingRepository.AddAssignColdCallingUser(coldCallingId,assignProject, assignUser, userId,"Assigned In Bluk");
                    }
                }

                Response.Redirect("~/Portals/ColdCalling/ColdCallingData.aspx");

                }
            catch (Exception exp)
            {

                uc_msg1.ShowErrorMessage(exp.Message);
            }

        }

        protected void grvColdCallingAssign_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grvColdCallingAssign.PageIndex = e.NewPageIndex;
            bindGridView();
        }
    }
}