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
    public partial class DeleteColdCallingData : System.Web.UI.Page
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
                    LoadCompanies();
                    rowGridView.Visible = false;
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





        private void LoadCompanies()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ProjectDDL();
                ddlProjectId.DataSource = dt;
                ddlProjectId.DataTextField = "CompanyName";
                ddlProjectId.DataValueField = "CompanyId";
                ddlProjectId.DataBind();
                ddlProjectId.Items.Insert(0, new ListItem("-Select-", "-1"));




            }
            catch (Exception)
            {

                throw;
            }


        }

       

        protected void btnViewAllClient_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectId.SelectedValue.ToInt32() <= 0 && string.IsNullOrEmpty(txtDetail.Text.Trim()))
                {
                    uc_msg.ShowErrorMessage("Kindly Select a Valid Project or provide valid detail");
                    rowGridView.Visible = false;
                    return;
                }



                DataTable dt = new DataTable();
                int projectId = ddlProjectId.SelectedValue.ToInt32();
                string detail = txtDetail.Text.Trim();


                dt = coldCallingRepository.GetAllColdCallingClientsByProjectId(projectId, detail);

                grvColdCallingAssign.DataSource = dt;

                grvColdCallingAssign.DataBind();
           

                if (dt.Rows.Count > 0) { 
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
                int assignUser = ddlProjectId.SelectedValue.ToInt32();
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                foreach (GridViewRow row in grvColdCallingAssign.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("CheckBox2");
                    

                    if (chk.Checked)
                    {
                        HiddenField hdnColdCallingId = (HiddenField)row.FindControl("hdnColdCallingId");
                        int coldCallingId = hdnColdCallingId.Value.ToInt32();

                        coldCallingRepository.DeleteColdCallingData(coldCallingId,  userId);
                    }
                }

                Response.Redirect("~/Portals/ColdCalling/ColdCallingData.aspx");

                }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }
    }
}