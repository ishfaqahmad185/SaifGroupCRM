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
    public partial class ChangeProjectInBluk : System.Web.UI.Page
    {
        UserRepository userRepository = new UserRepository();
        TeamRepository teamRepository = new TeamRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
               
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

                    Page.Title = "Change Project In Bluk";
                    divLeadsCountInfo.Visible = false;
                    LoadProjects();


                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }

        }

        private void LoadProjects()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ProjectDDL();



                ddlProject.DataSource = dt;
                ddlProject.DataTextField = "CompanyName";
                ddlProject.DataValueField = "CompanyId";
                ddlProject.DataBind();
                ddlProject.Items.Insert(0, new ListItem("-Select-", "-1"));


                ddlProjectAssign.DataSource = dt;
                ddlProjectAssign.DataTextField = "CompanyName";
                ddlProjectAssign.DataValueField = "CompanyId";
                ddlProjectAssign.DataBind();
                ddlProjectAssign.Items.Insert(0, new ListItem("-Select-", "-1"));

               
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
                if (ddlProject.SelectedValue.ToInt32() == -1)
                {
                    uc_msg.ShowErrorMessage("Kindly Select A Valid Project");
                    return;
                }

               

                DataTable dt =  userRepository.GetAllClientsByProjectId(ddlProject.SelectedValue.ToInt32());

                
                grvColdCallingAssign.DataSource = dt;
               
                grvColdCallingAssign.DataBind();
                rowGridView.Visible = true;

                if(dt.Rows.Count > 0) { 
                divLeadsCountInfo.Visible = true;
                txtTotalAssignUser.Text = grvColdCallingAssign.Rows.Count.ToString();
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

       
        protected void btnAssignClints_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlProjectAssign.SelectedValue.ToInt32() == -1)
                { 
                    uc_msg.ShowErrorMessage("Kindly Select A Valid Project to assign" );
                    return;
                }
                int assignUser = ddlProjectAssign.SelectedValue.ToInt32();
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                string clientIdList = "";
                int count = 0;

                foreach (GridViewRow row in grvColdCallingAssign.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("CheckBox2");
                    
                    
                    if (chk.Checked)
                    {
                        HiddenField hdnLeadsId = (HiddenField)row.FindControl("hdnLeadsId");
                        if (count == 0)
                        {
                            clientIdList = hdnLeadsId.Value;
                            count++;
                        }
                        else
                        {
                          
                            clientIdList +=","+ hdnLeadsId.Value;
                            count++;
                        }
                      

                        
                    }


                }

                if(count == 0)
                {
                    uc_msg.ShowErrorMessage("Kindly Select At Least One Leads");
                    return;
                }

                Boolean check=userRepository.ChangeProjectInBluk(assignUser,clientIdList,userId);

                Response.Redirect("~/Portals/Clients/Clients.aspx");

                }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }
    }
}