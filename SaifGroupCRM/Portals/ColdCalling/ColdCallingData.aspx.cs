using _Helper;
using BLL;

using CRM.App_Code;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using ClosedXML.Excel;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.ColdCalling
{
    public partial class ColdCallingData : System.Web.UI.Page
        
    {
        ColdCallingRepository coldCallingDataRepository = new ColdCallingRepository();
        ColdCallingFollowUpRepository coldCallingFollowUpRepository = new ColdCallingFollowUpRepository();
        UserRepository userRepository = new UserRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        FollowUpRepository followUpRepository = new FollowUpRepository();
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Title = "ColdCalling";
      
            if (!IsPostBack)
            {
                GetAllProjectData();
                TeamDDL();
                LoadStatuses();
                LoadTeamMember();
                LoadFollowUpStatus();
                LoadFollowUpType();

               
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }

                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
                {
                    GetColdCallingList(-1,-1);
                }
                else
                {
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    GetColdCallingList(UserId,-1);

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
                else if(Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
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

            UC_Pagination.ButtonClickDemo += new EventHandler(UC_Pagination_ButtonClick);
            UC_Pagination1.ButtonClickDemo += new EventHandler(UC_Pagination1_ButtonClick);

        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            //e.CommandArgument contains your id
            if (e.CommandName.ToLower() == "editcoldcalling")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ColdCallingModel model  = coldCallingDataRepository.ColdCallingGetById(id);
                txtUpdateFirstName.Text = model.Name.ToString();
                txtUpdateClientEmail.Text = model.Email.ToString();
                txtUpdateClientContact.Text = model.ContactNumber.ToString();
                txtRemarksUpdate.Text = model.Remarks.ToString();
                //ddlUpdateAssignTo.SelectedIndex = model.AssignedTo_Int;
                txtUpdateClientEmail.Text = model.Email.ToString();
                hdnClientId.Value = model.ColdCallingId.ToString();
               
                if (Convert.ToInt32( model.AssignedTo_Int) > 0)
                {
                    ddlUpdateAssignTo.SelectedValue = model.AssignedTo_Int.ToString();
                }
                else
                {
                    ddlUpdateAssignTo.SelectedValue = (-1).ToString();
                }


                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openModal();", true);

            }
            else if (e.CommandName.ToLower() == "deletecoldcalling")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int userId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"].ToString());
                    coldCallingDataRepository.Delete(id,userId);
                   
                    uc_msg.ShowSuccessfullMessage("ColdCalling Delete Successfully");

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
            else if (e.CommandName.ToLower() == "updatestatus")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    ColdCallingModel model = coldCallingDataRepository.ColdCallingGetById(id);
                    txtUpdateStatusDisplayName.Text = model.Name.ToString();
                    txtUpdateStatusEmail.Text = model.Email.ToString();
                    txtUpdateStatusContactNumber.Text = model.ContactNumber.ToString();
                    txtOldStatus.Text = model.Status.ToString();
                    txtUpdateStautsRemarks.Text = model.Remarks.ToString();
                    hdnUpdateStatusClientId.Value = model.ColdCallingId.ToString();


                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateModal();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
             else if (e.CommandName.ToLower() == "convertedtolead")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    ColdCallingModel model = coldCallingDataRepository.ColdCallingGetById(id);
                    hdnconvertleadid.Value = model.ColdCallingId.ToString();


                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openConvertModal();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }

            else if (e.CommandName.ToLower() == "updateassignto")
            {
                try
                {

                    int id = Convert.ToInt32(e.CommandArgument);
                    ColdCallingModel model = coldCallingDataRepository.ColdCallingGetById(id);

                    txtAssignToDisplayName.Text = model.Name.ToString();
                    txtAssignToEmail.Text = model.Email.ToString();
                    txtAssignMobile.Text = model.ContactNumber.ToString();
                    txtUpdateAssignToRemarks.Text = model.Remarks.ToString();
                    if (model.AssignedTo_Int > 0)
                    {
                        ddlAssignTo.SelectedValue = model.AssignedTo_Int.ToString();
                    }
                    else
                    {
                        ddlAssignTo.SelectedValue = (-1).ToString();
                    }
                    hdnUpdateStatusClientId.Value = model.ColdCallingId.ToString();


                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openAssignToModal();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
            else if (e.CommandName.ToLower() == "clientdetails")
            {
                try
                {

                    int id = Convert.ToInt32(e.CommandArgument);
                    ColdCallingModel coldCalling = coldCallingDataRepository.ColdCallingGetById(id);
                    hdnClientId2.Value = id.ToString();

                    spnTeammemberName.InnerText = Request.Cookies["userInfo"]["UserName"].ToString();
                    spnLeadOwner.InnerText = coldCalling.AssignedTo.ToString();
                    pLeadStatus.InnerText = coldCalling.Status.ToString();
                    pClientName.InnerText = coldCalling.Name.ToString();
                    txtClientName.Value = coldCalling.Name.ToString();
                    tdLeadsName.InnerText = coldCalling.Name.ToString();
                    spnLeadsStatusTd.InnerText = coldCalling.Status.ToString();
                    spnLeadsEmailTd.InnerText = coldCalling.Email.ToString();
                    spnClientId.InnerText = coldCalling.ColdCallingId.ToString();
                    spnLeadsPhoneNoTd.InnerText = coldCalling.ContactNumber.ToString();
                    spnLeadsWhatsAppNoTd.InnerText = coldCalling.ContactNumber.ToString();
                    spnLeadsCreatedAt.InnerText = coldCalling.sysTime.ToString("yyyy MMMM, dd hh:mm tt");
                    txtColdCallingLeadOwner.Text = coldCalling.AssignedTo;
                    if (coldCalling.AssignedTo_Int <= 0)
                    {
                        ddlTeamId.SelectedValue = "-1";

                    }
                    else
                    {
                        ddlTeamId.SelectedValue = coldCalling.AssignedTo_Int.ToString();

                    }
                    spnPhoneTd.InnerText = coldCalling.ContactNumber.ToString();
                    spnEmailTd.InnerText = coldCalling.Email.ToString();

                    LoadClientFollowup(id);
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientDetails();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
        }
        public void GetColdCallingList(int AssignTo,int ProjectId)
        {
            Page.Title = "ColdCalling";
            int pageIndex = UC_Pagination.IndexNumber;
            int pageSize = UC_Pagination.SelectedValue;
            DataTable dataTable = coldCallingDataRepository.ColdCalligDataGetAll(AssignTo, ProjectId, pageIndex, pageSize);
            ColdCallingDataa.DataSource = dataTable;
            ColdCallingDataa.DataBind();
            if (dataTable.Rows.Count > 0)
            {
                //spLoginTotal.InnerText = dt.Rows[0]["LoginUsers"].ToString();
                UC_Pagination.TotalRecord = Convert.ToInt32(dataTable.Rows[0]["TotalRecord"].ToString());
                UC_Pagination.TotalRows = Convert.ToInt32(Math.Ceiling(Decimal.Divide(Convert.ToDecimal(dataTable.Rows[0]["TotalRecord"].ToString()), UC_Pagination.SelectedValue)));

            }
            else
            {
                UC_Pagination.TotalRecord = 0;
                UC_Pagination.TotalRows = 0;
                UC_Pagination.IndexNumber = 1;
            }
            FillUC_Pagination1();
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlStatusNew.SelectedValue.ToInt32() > 0)
                {

                    int ClientId = hdnUpdateStatusClientId.Value.ToInt32();
                    int StatusId = ddlStatusNew.SelectedValue.ToInt32();
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    string Remarks = txtUpdateStautsRemarks.Text.Trim();
                    coldCallingDataRepository.UpdateClientStatusColdCalling(ClientId, StatusId, UserId, Remarks);
                    uc_msgUpdateStatus.ShowSuccessfullMessage("Client Status Updated SuccessFully");
                    
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateStatusModal();", true);
                }
                else
                {
                    uc_msgUpdateStatus.ShowErrorMessage("Kindly Select Status ");

                }



            }

            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }
        private void LoadFollowUpType()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.FollowUpTypeGetAll();
                ddlFollowupType.DataSource = dt;
                ddlFollowupType.DataTextField = "FollowupTypeName";
                ddlFollowupType.DataValueField = "FollowupTypeId";
                ddlFollowupType.DataBind();
                ddlFollowupType.Items.Insert(0, new ListItem("-Select-", "-1"));
                ddlFollowupType.Items.Remove(ddlFollowupType.Items.FindByValue("9"));
                
                UpdateddlFollowupType.DataSource = dt;
                UpdateddlFollowupType.DataTextField = "FollowupTypeName";
                UpdateddlFollowupType.DataValueField = "FollowupTypeId";
                UpdateddlFollowupType.DataBind();
                UpdateddlFollowupType.Items.Insert(0, new ListItem("-Select-", "-1")); UpdateddlFollowupType.DataSource = dt;


                ddlActivityType.DataSource = dt;
                ddlActivityType.DataTextField = "FollowupTypeName";
                ddlActivityType.DataValueField = "FollowupTypeId";
                ddlActivityType.DataBind();
                ddlActivityType.Items.Insert(0, new ListItem("-Select-", "-1")); 
                ddlActivityType.Items.Remove(ddlActivityType.Items.FindByValue("5"));





            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }


        protected void UC_Pagination_ButtonClick(object sender, EventArgs e)
        {

            if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
            {
                GetColdCallingList(-1, ddlProjectIdviewallcc.SelectedValue.ToInt32());
            }
            else
            {
                int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                GetColdCallingList(UserId, ddlProjectIdviewallcc.SelectedValue.ToInt32());

            }
        }
        protected void UC_Pagination1_ButtonClick(object sender, EventArgs e)
        {
            UC_Pagination.IndexNumber = UC_Pagination1.IndexNumber;
            UC_Pagination.SelectedValue = UC_Pagination1.SelectedValue;
            if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
            {
              
                GetColdCallingList(-1, ddlProjectIdviewallcc.SelectedValue.ToInt32());
            }
            else
            {
                int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                GetColdCallingList(UserId, ddlProjectIdviewallcc.SelectedValue.ToInt32());

            }
            //Response.Write("It's working");
        }

        private void FillUC_Pagination1()

        {
            UC_Pagination1.IndexNumber = UC_Pagination.IndexNumber;
            UC_Pagination1.SelectedValue = UC_Pagination.SelectedValue;
            UC_Pagination1.TotalRecord = UC_Pagination.TotalRecord;
            UC_Pagination1.TotalRows = UC_Pagination.TotalRows;
        }

        private void LoadFollowUpStatus()
        {
            try
            {
                Page.Title = "ColdCalling";
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ColdCallingFollowUpStatusGetAll();


                UpdateddlStatus.DataSource = dt;
                UpdateddlStatus.DataTextField = "StatusName";
                UpdateddlStatus.DataValueField = "StatusId";
                UpdateddlStatus.DataBind();
                UpdateddlStatus.Items.Insert(0, new ListItem("-Select-", "-1"));


                ddlnewfollowupstatus.DataSource = dt;
                ddlnewfollowupstatus.DataTextField = "StatusName";
                ddlnewfollowupstatus.DataValueField = "StatusId";
                ddlnewfollowupstatus.DataBind();
                ddlnewfollowupstatus.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlActivityStatus.DataSource = dt;
                ddlActivityStatus.DataTextField = "StatusName";
                ddlActivityStatus.DataValueField = "StatusId";
                ddlActivityStatus.DataBind();
                ddlActivityStatus.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlActivityStatusAdd.DataSource = dt;
                ddlActivityStatusAdd.DataTextField = "StatusName";
                ddlActivityStatusAdd.DataValueField = "StatusId";
                ddlActivityStatusAdd.DataBind();
                ddlActivityStatusAdd.Items.Insert(0, new ListItem("-Select-", "-1"));



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        
        protected void ddlActivityType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlActivityType.SelectedValue.ToInt32() == 2)
                {
                    ddlCallType.Enabled = true;
                }
                else
                {
                    ddlCallType.Enabled = false;
                }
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
                ddlProjectIdviewallcc.DataSource = genericDDLRepository.ProjectDDL();

                ddlProjectIdviewallcc.DataTextField = "CompanyName";
                ddlProjectIdviewallcc.DataValueField = "CompanyId";
                ddlProjectIdviewallcc.DataBind();
                ddlProjectIdviewallcc.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnUpdateClient_Click(object sender, EventArgs e)
        {
            try
            {
                ColdCallingModel model = new ColdCallingModel();
                model.ColdCallingId = hdnClientId.Value.ToInt32();
                model.Name = txtUpdateFirstName.Text.Trim();
                model.Email = txtUpdateClientEmail.Text.Trim();

                model.ContactNumber = txtUpdateClientContact.Text.Trim();
                model.AssignedTo_Int = ddlUpdateAssignTo.SelectedValue.ToInt32();
                model.Remarks = txtRemarksUpdate.Text;
                model.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                coldCallingDataRepository.UpdateColdCalling(model);
                uc_msgUpdate.ShowSuccessfullMessage("ColdCalling Updated SuccessFully");
                
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdate.ShowErrorMessage(exp.Message);
            }

        }
        protected void btnupdatestatus_click(object sender, EventArgs e)
        {
            try
            {
                if (ddlnewfollowupstatus.SelectedValue.ToInt32() > 0)
                {

                    int FollowupId = hdnupdatestatusfollowupid.Value.ToInt32();
                    int StatusId = ddlnewfollowupstatus.SelectedValue.ToInt32();
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                    followUpRepository.UpdateStatus(FollowupId, StatusId, UserId);
                    uc_msgUpdateFollowupStatus.ShowSuccessfullMessage("FollowUp Status Updated SuccessFully");

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateFollowUpStatusModal();", true);
                }
                else
                {
                    uc_msgUpdateFollowupStatus.ShowErrorMessage("Kindly Select Status ");

                }



            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                FollowUp followUp = new FollowUp();
                followUp.FollowupId = hdnFollowupId.Value.ToInt32();
                followUp.ClientId = UpdateddlClientId.SelectedValue.ToInt32();
                followUp.TeamId = UpdateddlTeamId.SelectedValue.ToInt32();
                followUp.FollowupType = UpdateddlFollowupType.SelectedValue.ToInt32();

                followUp.FollowUpDate = DateTime.ParseExact(UpdatetxtFollowupDate.Text, "dd/MM/yyyy", null);
                followUp.FollowUpTime = Convert.ToDateTime(UpdatetxtFollowupTime.Text.Trim());
                followUp.Message = UpdatetxtMessage.Text.Trim();
                followUp.Status = UpdateddlStatus.SelectedValue.ToInt32();
                followUp.Details = UpdatetxtDetail.Text.Trim();

                followUp.UserId = -1;
                followUpRepository.UpdateFollowUp(followUp);
                uc_msgUpdateStatus.ShowSuccessfullMessage("FollowUp Updated SuccessFully");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        private void LoadStatuses()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ColdCallingStatusGetAll();



                ddlStatusNew.DataSource = dt;
                ddlStatusNew.DataTextField = "StatusName";
                ddlStatusNew.DataValueField = "StatusId";
                ddlStatusNew.DataBind();
                ddlStatusNew.Items.Insert(0, new ListItem("-Select-", "-1"));

                UpdateddlStatus.DataSource = dt;
                UpdateddlStatus.DataTextField = "StatusName";
                UpdateddlStatus.DataValueField = "StatusId";
                UpdateddlStatus.DataBind();
                UpdateddlStatus.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        private void TeamDDL()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.TeamNameFollowUpType();
                ddlTeamId.DataSource = dt;
                ddlTeamId.DataTextField = "TeamName";
                ddlTeamId.DataValueField = "TeamId";
                ddlTeamId.DataBind();
                ddlTeamId.Items.Insert(0, new ListItem("-Select-", "-1"));

                UpdateddlTeamId.DataSource = dt;
                UpdateddlTeamId.DataTextField = "TeamName";
                UpdateddlTeamId.DataValueField = "TeamId";
                UpdateddlTeamId.DataBind();
                UpdateddlTeamId.Items.Insert(0, new ListItem("-Select-", "-1"));


                ddlupdatestatusddlTeamId.DataSource = dt;
                ddlupdatestatusddlTeamId.DataTextField = "TeamName";
                ddlupdatestatusddlTeamId.DataValueField = "TeamId";
                ddlupdatestatusddlTeamId.DataBind();
                ddlupdatestatusddlTeamId.Items.Insert(0, new ListItem("-Select-", "-1"));



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        private void LoadTeamMember()
        {
            try
            {
              
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1) {
                    DataTable dt = new DataTable();
                    dt = teamRepository.ManageTeamGetAll(-1);
                    ddlUpdateAssignTo.DataSource = dt;
                    ddlUpdateAssignTo.DataTextField = "FirstName";
                    ddlUpdateAssignTo.DataValueField = "TeamId";
                    ddlUpdateAssignTo.DataBind();
                    ddlUpdateAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));


                    ddlAssignTo.DataSource = dt;
                    ddlAssignTo.DataTextField = "FirstName";
                    ddlAssignTo.DataValueField = "TeamId";
                    ddlAssignTo.DataBind();
          
                    ddlAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));

                    ddlLeadShareTeam.DataSource = dt;
                    ddlLeadShareTeam.DataTextField = "FirstName";
                    ddlLeadShareTeam.DataValueField = "TeamId";
                    ddlLeadShareTeam.DataBind();
                    ddlLeadShareTeam.Items.Insert(0, new ListItem("-Select-", "-1"));
                }
                else
                {
                    List<Team> dt = new List<Team>();

                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    dt = teamRepository.TeamMemberGetByTeamLeadId(UserId).ToList();
                    Team team = teamRepository.ManageTeamGetById(UserId);

                    ddlUpdateAssignTo.DataSource = dt;
                    ddlUpdateAssignTo.DataTextField = "FirstName";
                    ddlUpdateAssignTo.DataValueField = "TeamId";
                    ddlUpdateAssignTo.DataBind();
                    ddlUpdateAssignTo.Items.Insert(0, new ListItem(team.FirstName + " " + team.LastName, team.TeamId.ToString()));


                    ddlAssignTo.DataSource = dt;
                    ddlAssignTo.DataTextField = "FirstName";
                    ddlAssignTo.DataValueField = "TeamId";
                    ddlAssignTo.DataBind();
                    ddlAssignTo.Items.Insert(0, new ListItem(team.FirstName+ " "+ team.LastName, team.TeamId.ToString()));

                    
                }


            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        protected void btnAssignToUpdate_Click(object sender, EventArgs e)
        {
            try
            {

                if (ddlAssignTo.SelectedValue.ToInt32() > 0)
                {

                    int ClientId = hdnUpdateStatusClientId.Value.ToInt32();
                    int AssignTo = ddlAssignTo.SelectedValue.ToInt32();
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    string Remarks = txtUpdateAssignToRemarks.Text.Trim();
                    coldCallingDataRepository.AddAssignColdCallingUser(ClientId,-1, AssignTo, UserId,Remarks);
                    uc_msgAssignTo.ShowSuccessfullMessage("Client Assign To Team Member SuccessFully");
                   
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateAssignToModal();", true);
                }
                else
                {
                    uc_msgAssignTo.ShowErrorMessage("Kindly Select proper team member ");

                }

            }
            catch (Exception exp)
            {

                uc_msgAssignTo.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnPhone_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("tel:" + Number);

        }

        protected void btnWhatsapp_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String WhatsappNumber = user.WhatsappContact.ToString();
            //SendMessage("923335013401","testing auto sms");
            //"&text=" + "Your text here"
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("https://api.whatsapp.com/send?phone=" + WhatsappNumber + "&&text=Hi");
        }




        protected void btnEmail_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Email = Hashing.HashPassword(user.ClientMail.ToString());
            Response.Redirect("https://mail.google.com/mail/u/0/#inbox?compose=new");
        }

        protected void btnMessage_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("sms:" + Number + ";?body=/ body text here /");
            //< a href = "sms:/ phone number here /;?body=/ body text here /" > Link </ a >
        }

        private void LoadClientFollowup(int ClientId)
        {
            try
            {
                string html = "";
                StringBuilder sb = new StringBuilder();
                DataTable dataTable = coldCallingFollowUpRepository.ColdCallingFollowUpGetAllDetailByClientId(ClientId);
                foreach (DataRow dataRow in dataTable.Rows)
                {
                    spnTotalActivity.InnerText = dataRow["TotalActivity"].ToString();
                    spnPastActivity.InnerText = dataRow["PastActivity"].ToString();
                    spnUpCommingActivity.InnerText = dataRow["UpcommingActivity"].ToString();
                    spnTodatActivity.InnerText = dataRow["TodayActivity"].ToString();
                    spnOurDueActivity.InnerText = dataRow["OverDueActivity"].ToString();
                }

                DataTable dataTable1 = coldCallingFollowUpRepository.ColdCallingFollowUpGetAllByClientId(ClientId);
                foreach (DataRow dataRow1 in dataTable1.Rows)
                {

                    if (Convert.ToDateTime(Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy")) < Convert.ToDateTime(DateTime.Now.ToString("dd-MMM-yyyy"))
                        && (Convert.ToInt32(dataRow1["Status"].ToString()) == 1 || Convert.ToInt32(dataRow1["Status"].ToString()) == 2))
                    {
                        string followupName = '"'.ToString() + dataRow1["FollowupId"].ToString() + "||" + dataRow1["Message"].ToString() + '"'.ToString();

                        html += "<div class='timeline'>";
                        html += "<a onclick='openUpdateActivityStatus(" + followupName + ")' class='timeline-content bg-gradient-secondary text-white' style='background-color:#f35c38 !important'>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<span class='text-32 text-center '>Name: <strong> " + dataRow1["Message"].ToString() + "</strong></span><br/>";
                        html += "<span class='text-12 '>Type: " + dataRow1["FollowupTypeName"].ToString() + "</span><br/>";
                        html += "<span class='text-12 '>Status:  " + dataRow1["StatusName"].ToString() + "</span><br/>";
                       
                        html += "<p class='description text-white'>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";



                    }
                    else if (Convert.ToInt32(dataRow1["Status"].ToString()) == 3)
                    {

                        html += "<div class='timeline '>";
                        html += "<a  class='timeline-content text-black' style='color:black !important'>";

                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<span class='text-32 text-center '>Name: <strong> " + dataRow1["Message"].ToString() + "</strong></span><br/>";
                        html += "<span class='text-12 '>Type: " + dataRow1["FollowupTypeName"].ToString() + "</span><br/>";
                        html += "<span class='text-12 '>Status:  " + dataRow1["StatusName"].ToString() + "</span><br/>";
                       
                        html += "<p class='description '>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }
                    else if (Convert.ToInt32(dataRow1["Status"].ToString()) == 4)
                    {
                        html += "<div class='timeline'>";
                        html += "<a href='#' class='timeline-content text-black' style='color:black !important'>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<span class='text-32 text-center '>Name: <strong> " + dataRow1["Message"].ToString() + "</strong></span><br/>";
                        html += "<span class='text-12 '>Type: " + dataRow1["FollowupTypeName"].ToString() + "</span><br/>";
                        html += "<span class='text-12 '>Status:  " + dataRow1["StatusName"].ToString() + "</span><br/>";
                       
                        html += "<p class='description '>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }
                    else
                    {
                        string followupName = '"'.ToString() + dataRow1["FollowupId"].ToString() + "||" + dataRow1["Message"].ToString() + '"'.ToString();
                        html += "<div class='timeline'>";
                        html += "<a onclick='openUpdateActivityStatus(" + followupName + ")' class='timeline-content text-black' style='color:black !important'>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<span class='text-32 text-center '>Name: <strong> " + dataRow1["Message"].ToString() + "</strong></span><br/>";
                        html += "<span class='text-12 '>Type: " + dataRow1["FollowupTypeName"].ToString() + "</span><br/>";
                        html += "<span class='text-12 '>Status:  " + dataRow1["StatusName"].ToString() + "</span><br/>";
                       
                        html += "<p class='description '>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }

                }



                ColdCallingModel user = coldCallingDataRepository.ColdCallingGetById(ClientId);
                if (user.AssignedTo_Int > 0 )
                {
                    html += "<div class='timeline '>";
                    html += "<a href='#' class='timeline-content text-black' style='color:black !important'>";

                    html += "<span class='year'>" + user.CreatedDate + "</span>";
                    html += "<span class='text-32 text-center '>Name: <strong> " + user.Name + "</strong></span><br/>";
                    html += "<span class='text-12 '>email: " + user.Email + "</span><br/>";
                    html += "<span class='text-12 '>phone:  " + user.ContactNumber + "</span><br/>";
                    html += "<span class='text-12 '>Assigned:  " + user.AssignedTo + "</span><br/>";
                    html += "<span class='text-12 '>LeadsDate:  " + user.CreatedDate + "</span><br/>";
                    html += "<p class='description '>Detail: " + user.Remarks + "</p>";
                    html += "</a></div>";
                }
                sb.Append(html);
                divtimelineView.InnerHtml = sb.ToString();

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }



        }

        protected void btn1stResponse_Click(object sender, EventArgs e)
        {
            try
            {
                FollowUp followUps = new FollowUp();
                if (ddlActivityType.SelectedValue.ToInt32() == 2)
                {
                    if (ddlCallType.SelectedIndex == 0)
                    {
                        uc_msg1stResponse.ShowErrorMessage("Kindly select a valid call type");
                        return;
                    }
                    else
                    {
                        followUps.CallType = ddlCallType.SelectedValue;
                    }
                }
                else
                {
                    followUps.CallType = "";
                }


                followUps.ClientId = Convert.ToInt32(spnClientId.InnerText);
                followUps.TeamId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"].ToInt32());
                followUps.FollowupType = ddlActivityType.SelectedValue.ToInt32();
                followUps.FollowUpDate = DateTime.Now;
                followUps.FollowUpTime = Convert.ToDateTime(DateTime.Now.ToString("hh:mm tt"));
                followUps.Message = txtActivityName.Text.Trim();
                followUps.Details = txt1stResponseRemarks.Text;
                followUps.Status = 3;

                followUps.UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                coldCallingDataRepository.InsertActivity(followUps);
                LoadClientFollowup(followUps.ClientId);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "Client1stResponseModalHide();", true);

               
                
            }
            catch (Exception exp)
            {

                uc_msg1stResponse.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnAddNewActivity_Click(object sender, EventArgs e)
        {
            try
            {
                FollowUp followUps = new FollowUp();
                followUps.ClientId = Convert.ToInt32(spnClientId.InnerText);
                followUps.TeamId = Convert.ToInt32(ddlTeamId.SelectedValue.ToInt32());
                followUps.FollowupType = Convert.ToInt32(ddlFollowupType.SelectedValue.ToInt32());

                followUps.FollowUpDate = DateTime.ParseExact(txtFollowUpDate.Text, "yyyy-MM-dd", null);
                followUps.FollowUpTime = Convert.ToDateTime(txtFollowUpTime.Text);
                followUps.Message = txtMessage.Text;
                followUps.Details = txtDetails.Text;
                followUps.Status = 1;

                followUps.UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                coldCallingDataRepository.InsertActivity(followUps);
                LoadClientFollowup(followUps.ClientId);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "Client1stResponseModalHide();", true);

              

            }
            catch (Exception exp)
            {

                uc_msgAddNewActivity.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnUpdateActivityStatus_Click(object sender, EventArgs e)
        {
            try
            {
                if (Convert.ToInt32(ddlActivityStatus.SelectedValue) <= 0)
                {
                    uc_msgUpdateActivityStatus.ShowErrorMessage("Please Select a Valid Status");
                    return;
                }
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int followUpId = hdnActivityId.Value.ToInt32();
                int statusId = ddlActivityStatus.SelectedValue.ToInt32();
                string remarks = txtUpdateActivityRemarks.Text.Trim();

                coldCallingFollowUpRepository.UpdateColdCallingFollowUpStatus(statusId, followUpId, remarks, userId);

                uc_msgUpdateActivityStatus.ShowSuccessfullMessage("Activity Added Successfully");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientUpdateResponseModalHide();", true);
            }
            catch (Exception exp)
            {

                uc_msgUpdateActivityStatus.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnLeadShare_Click(object sender, EventArgs e)
        {
            try
            {
                int clientId = hdnShareLeadId.Value.ToInt32();
                int shareWith = ddlLeadShareTeam.SelectedValue.ToInt32();
                int shareBy = hdnLeadOwnerId.Value.ToInt32();
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                string remarks = txtLeadShareRemarks.Text.Trim();

                userRepository.LeadShareAdd(clientId, shareWith, shareBy, userId, remarks);
                uc_msgShareLead.ShowSuccessfullMessage("Lead Shared SuccessFully");
               
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseLeadShareModal();", true);

            }
            catch (Exception exp)
            {

                uc_msgShareLead.ShowErrorMessage(exp.Message);
                return;
            }

        }

        public void GetFollowUpList()
        {
            ColdCallingData coldCallingData = new ColdCallingData();
            int pageIndex = UC_Pagination.IndexNumber;
            int pageSize = UC_Pagination.SelectedValue;
            ColdCallingDataa.DataSource = coldCallingDataRepository.ColdCalligDataGetAll(-1, -1,pageIndex,pageSize);
            ColdCallingDataa.DataBind();
        }

        protected void ddlProjectIdviewallcc_SelectedIndexChanged(object sender, EventArgs e)
        {
            GetColdCallingList(-1, ddlProjectIdviewallcc.SelectedValue.ToInt32());
        }

        protected void LbExportToExcel_Click(object sender, EventArgs e)
        {
            try
            {
                int pageIndex = 1;
                int pageSize = 999999999;
                int ProjectId = ddlProjectIdviewallcc.SelectedValue.ToInt32();
                int assignTo = -1;
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
                {
                    assignTo = -1;
                }
                else
                {
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    assignTo=UserId;

                }
                DataTable dataTable = coldCallingDataRepository.ColdCalligDataGetAll(assignTo, ProjectId, pageIndex, pageSize);

                UC_Pagination.SelectedValue = 214748364;
                
                int desiredSize = 9;

                while (dataTable.Columns.Count > desiredSize)
                {
                    dataTable.Columns.RemoveAt(desiredSize);

                }
                foreach (DataColumn col in dataTable.Columns)
                {
                    col.ColumnName = col.ColumnName.Replace("_", " ");


                }
                if (dataTable.Rows.Count > 0)
                {

                 
                    string filename = "ColdCalling-list-" + DateTime.Now.ToString() + ".xlsx";


                    using (XLWorkbook wb = new XLWorkbook())
                    {
                        wb.Worksheets.Add(dataTable, "ColdCalling-list");
                        Response.Clear();
                        Response.Buffer = true;
                        Response.Charset = "";
                        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                        Response.AddHeader("content-disposition", "attachment;filename=" + filename + "");
                        using (MemoryStream MyMemoryStream = new MemoryStream())
                        {
                            wb.SaveAs(MyMemoryStream);
                            MyMemoryStream.WriteTo(Response.OutputStream);
                           
                            Response.Flush();
                            Response.End();
                         
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                uc_msg.ShowErrorMessage(ex.Message);
            }
        }
        protected void LbExportToExcelAllData_Click(object sender, EventArgs e)
        {
            try
            {
                int pageIndex = 1;
                int pageSize =999999999;
                int ProjectId = -1;
                int assignTo = -1;
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1)
                {
                    assignTo = -1;
                }
                else
                {
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    assignTo = UserId;

                }

                DataTable dataTable = coldCallingDataRepository.ColdCalligDataGetAll(assignTo, ProjectId, pageIndex, pageSize);

                UC_Pagination.SelectedValue = 214748364;

                int desiredSize = 9;

                while (dataTable.Columns.Count > desiredSize)
                {
                    dataTable.Columns.RemoveAt(desiredSize);

                }
                foreach (DataColumn col in dataTable.Columns)
                {
                    col.ColumnName = col.ColumnName.Replace("_", " ");


                }
                if (dataTable.Rows.Count > 0)
                {


                    string filename = "ColdCalling-list-" + DateTime.Now.ToString() + ".xlsx";


                    using (XLWorkbook wb = new XLWorkbook())
                    {
                        wb.Worksheets.Add(dataTable, "ColdCalling-list");

                        Response.Clear();
                        Response.Buffer = true;
                        Response.Charset = "";
                        Response.ContentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                        Response.AddHeader("content-disposition", "attachment;filename=" + filename + "");
                        using (MemoryStream MyMemoryStream = new MemoryStream())
                        {
                            wb.SaveAs(MyMemoryStream);
                            MyMemoryStream.WriteTo(Response.OutputStream);
                            Response.Flush();
                            Response.End();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                uc_msg.ShowErrorMessage(ex.Message);
            }
        }

        protected void btnConvertYes_Click(object sender, EventArgs e)
        {
            int ClientId = hdnconvertleadid.Value.ToInt32();
            int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            coldCallingDataRepository.ConvertColdCallingUser(ClientId, userId);
            Response.Redirect(Request.Url.AbsoluteUri);
        }

        protected void btnConvertNo_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseConvertModal();", true);
        }
    }
}