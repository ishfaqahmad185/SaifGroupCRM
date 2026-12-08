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
    public partial class RemoveAssignColdCalling : System.Web.UI.Page
    {
        ColdCallingRepository coldCallingRepository = new ColdCallingRepository();
        TeamRepository teamRepository = new TeamRepository();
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
                    if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2 )
                    {
                        GetAdminData();
                        GetAllProjectData();
                       
                    }
                    else 
                    {
                        GetAllProjectData();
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
           
            rowGridView.Visible = false;
          
           
                GetAllTeamMember(3);
                GetAllProjectData();


        }
        
        private void GetOtherTeamData()
        {
            int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            int RoleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
            int totalData = coldCallingRepository.GetTotalCount(UserId);
            
            rowGridView.Visible = false;
          
           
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

        private void GetAllProjectData()
        {
            try
            {
                ddlProjectIdremovecc.DataSource = genericDDLRepository.ProjectDDL();

                ddlProjectIdremovecc.DataTextField = "CompanyName";
                ddlProjectIdremovecc.DataValueField = "CompanyId";
                ddlProjectIdremovecc.DataBind();
                ddlProjectIdremovecc.Items.Insert(0, new ListItem("-Select-", "-1"));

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

        protected void btnViewAllClient_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlUsers.SelectedValue.ToInt32() == -1)
                {
                    uc_msg.ShowErrorMessage("Kindly Select A Valid User");
                    return;
                }

                BindGridView();





            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        private void BindGridView()
        {
            try
            {
                DataTable dt = new DataTable();


                dt = coldCallingRepository.GetAllAssignClients(ddlUsers.SelectedValue.ToInt32(),ddlProjectIdremovecc.SelectedValue.ToInt32());

                grvColdCallingAssign.DataSource = dt;

                grvColdCallingAssign.DataBind();


                if (dt.Rows.Count > 0)
                {
                    CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");
                    chckheader.Checked = true;
                    rowGridView.Visible = true;
                }
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
           
        }

        protected void chckchanged(object sender, EventArgs e)

        {

            CheckBox chckheader = (CheckBox)grvColdCallingAssign.HeaderRow.FindControl("CheckBox1");

            foreach (GridViewRow row in grvColdCallingAssign.Rows)

            {

                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckheader.Checked == true)

                {
                    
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

            foreach (GridViewRow row in grvColdCallingAssign.Rows)

            {
              
                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckrw.Checked == true)

                {
                    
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
               

                
                    if (e.Row.RowType == DataControlRowType.DataRow)
                    {
                        CheckBox chk = (CheckBox)e.Row.FindControl("CheckBox2");
                        chk.Checked = true;
                        e.Row.BackColor = Color.LightGoldenrodYellow;
                        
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

                
              
                int assignUser = -1;
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
                {
                    assignUser = -1;
                }
                else
                {
                    assignUser = Request.Cookies["userInfo"]["UserId"].ToInt32();
                }
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                foreach (GridViewRow row in grvColdCallingAssign.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("CheckBox2");
                    

                    if (chk.Checked)
                    {
                        HiddenField hdnColdCallingId = (HiddenField)row.FindControl("hdnColdCallingId");
                        int coldCallingId = hdnColdCallingId.Value.ToInt32();

                        coldCallingRepository.AddAssignColdCallingUser(coldCallingId,-1, assignUser, userId,"Assigned In Bluk");
                    }
                }

                Response.Redirect("~/Portals/ColdCalling/ColdCallingData.aspx");

                }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }

        protected void grvColdCallingAssign_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            grvColdCallingAssign.PageIndex = e.NewPageIndex;
            BindGridView();


        }
    }
}