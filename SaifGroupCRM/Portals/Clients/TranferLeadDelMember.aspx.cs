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

namespace CRM.Portals.Clients
{
    public partial class TranferLeadDelMember : System.Web.UI.Page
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
                   
                    LoadTeamMember();
                    LoadDeletedTeamMember();
                    rowGridView.Visible = false;
                    CheckRadioButton();


                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
         

        }

      




        protected void btnViewAllClient_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlAssignTo.SelectedValue.ToInt32() == -1)
                {
                    uc_msg.ShowErrorMessage("Kindly Select A Valid User");
                    return;
                }
               

                DataTable dt =  userRepository.GetAllClientsByUserId(ddlAssignTo.SelectedValue.ToInt32());

                
            
               

                if(dt.Rows.Count > 0) {
                    grvColdCallingAssign.DataSource = dt;

                    grvColdCallingAssign.DataBind();
                    rowGridView.Visible = true;

                    CheckRadioButton();
                    txtTotalAssignUser.Text = grvColdCallingAssign.Rows.Count.ToString();
                    txtTotalCount2.Text = grvColdCallingAssign.Rows.Count.ToString();
                }
                else
                {
                    rowGridView.Visible = false;
                    uc_msg.ShowErrorMessage("No Leads founds");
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

        private void LoadTeamMember()
        {
            try
            {
                DataTable dt = new DataTable();
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["IsSuperUser"].ToBool() == true)
                {
                    dt = teamRepository.ManageTeamGetAll(-1);

                }
                else
                {
                    int userid = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    dt = teamRepository.TeamMemberGetByTeamId(userid);

                }







                ddlUpdateAssignTo.DataSource = dt;
                ddlUpdateAssignTo.DataTextField = "Title";
                ddlUpdateAssignTo.DataValueField = "TeamId";
                ddlUpdateAssignTo.DataBind();
                ddlUpdateAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));


                ddlUserToTransfer.DataSource = dt;
                ddlUserToTransfer.DataTextField = "Title";
                ddlUserToTransfer.DataValueField = "TeamId";
                ddlUserToTransfer.DataBind();
                ddlUserToTransfer.Items.Insert(0, new ListItem("-Select-", "-1"));


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        } 
        
        
        private void LoadDeletedTeamMember()
        {
            try
            {
                DataTable dt = new DataTable();
                
                    dt = teamRepository.GetAllDeletedTeamMember();

                







                ddlAssignTo.DataSource = dt;
                ddlAssignTo.DataTextField = "Title";
                ddlAssignTo.DataValueField = "TeamId";
                ddlAssignTo.DataBind();
                ddlAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));

               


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

                int assignUser = ddlAssignTo.SelectedValue.ToInt32();
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
              
                

                if (assignUser == -1)
                {
                    uc_msg.ShowErrorMessage("Kindly Select A Valid  User");
                    return;
                }


                int radioValue = rdoSelectType.SelectedValue.ToInt32();

                if (radioValue == 1)
                {
                    int UpdateAssignUser = ddlUpdateAssignTo.SelectedValue.ToInt32(); 
                    if (UpdateAssignUser == -1)
                    {
                        uc_msg.ShowErrorMessage("Kindly Select A Valid  User");
                        return;
                    }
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

                                clientIdList += "," + hdnLeadsId.Value;
                                count++;
                            }



                        }


                    }

                    if (count == 0)
                    {
                        uc_msg.ShowErrorMessage("Kindly Select At Least One Leads");
                        return;
                    }

                    Boolean check = userRepository.TransferClientsManual(assignUser, UpdateAssignUser,txtRemarks.Text.ToString(), clientIdList, userId);
                }
                else
                {
                    int tranferTo = ddlUserToTransfer.SelectedValue.ToInt32();
                    int noOfClients = txtSelectNoCount.Text.ToInt32();
                    if (noOfClients > txtTotalCount2.Text.ToInt32() || noOfClients <= 0)
                    {
                        uc_msg.ShowErrorMessage("Kindly provide a valid No of Clients");
                        return;
                    }
                    if (tranferTo == -1)
                    {
                        uc_msg.ShowErrorMessage("Kindly Select A Valid  User");
                        return;
                    }

                    Boolean check = userRepository.TransferClientsByCounts(assignUser, tranferTo, txtRemarks.Text.ToString(), noOfClients, userId);


                }










                Response.Redirect("~/Portals/Clients/Clients.aspx");

                }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }

        protected void rdoSelectType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                CheckRadioButton();
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }

        private void CheckRadioButton()
        {

            int countType = Convert.ToInt32(rdoSelectType.SelectedValue);
            if (countType == 1)
            {
                divGvTransfer.Visible = true;
                divCountTransfer.Visible = false;

            }
            else
            {
                divGvTransfer.Visible = false;
                divCountTransfer.Visible = true;
            }
        }
    }
}