using BLL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CRM.Models;
using ExtensionMethods;
using _Helper;
using CRM.Model;
using System.Text;

namespace CRM.Portals.FollowUps
{
    public partial class FollowUps : System.Web.UI.Page
    {
        FollowUpRepository followUpRepository = new FollowUpRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        TeamRepository teamRepository = new TeamRepository();
        DashboardRepository dashboardRepository = new DashboardRepository();
        UserRepository userRepository = new UserRepository();
        NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Title = "FollowUps";
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }


                LoadFollowUpType();
                    ClientDDL();
                    TeamDDL();
                    LoadFollowUpStatus();
                    GetFollowUpList();
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() != 1) {
                    addtask.Visible = false;
                }
                    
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

                UpdateddlFollowupType.DataSource = dt;
                UpdateddlFollowupType.DataTextField = "FollowupTypeName";
                UpdateddlFollowupType.DataValueField = "FollowupTypeId";
                UpdateddlFollowupType.DataBind();
                UpdateddlFollowupType.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlupdatestatusfollowuptype.DataSource = dt;
                ddlupdatestatusfollowuptype.DataTextField = "FollowupTypeName";
                ddlupdatestatusfollowuptype.DataValueField = "FollowupTypeId";
                ddlupdatestatusfollowuptype.DataBind();
                ddlupdatestatusfollowuptype.Items.Insert(0, new ListItem("-Select-", "-1"));




            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        private void LoadFollowUpStatus()
        {
            try
            {
                Page.Title = "FollowUps";
                DataTable dt = new DataTable();
                dt = genericDDLRepository.FollowUpStatusGetAll();
                ddlStatus.DataSource = dt;
                ddlStatus.DataTextField = "StatusName";
                ddlStatus.DataValueField = "StatusId";
                ddlStatus.DataBind();
                ddlStatus.Items.Insert(0, new ListItem("-Select-", "-1"));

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



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
      

        public void GetFollowUpList()
        {
            int userId = -1;
            if (!string.IsNullOrEmpty(Request.QueryString["activity"]))
            {
                int id = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["activity"].ToString()).ToInt32();
                Team usr = teamRepository.ManageTeamGetById(id);
                spanClientName.InnerText = usr.FirstName + " " + usr.LastName;
               
                    userId = id;


                if (usr.RoleId != 5)
                {
                    if (usr.RoleId == 1 || usr.RoleId == 2)
                    {
                        GetTeamTable(-1);
                    }
                    else
                    {
                        
                        GetTeamTable(usr.TeamId);
                    }


                }
                else
                {
                    divMyTeamClientsDetail.Visible = false;
                }


            }
            else
            {
                 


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

                spanClientName.InnerText = "My";
            }
            int statusId = -1;
            if (!string.IsNullOrEmpty(Request.QueryString["statusId"]))
            {
                statusId = Request.QueryString["statusId"].ToInt32();
            }

            FollowUp followUp = new FollowUp();
            RepeaterFollowUp.DataSource = followUpRepository.FollowUpGetAll(userId,statusId);
            RepeaterFollowUp.DataBind();
        }

        protected void ddlClientType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                string clientType = ddlClientType.SelectedValue.ToString();
                if (clientType.ToLower() == "cold client")
                {
                    spncoldclient.Visible = true;
                    spnmodrateclient.Visible = false;
                    spnhotclient.Visible = false;
                }
                else if (clientType.ToLower() == "moderate client")
                {
                    spncoldclient.Visible = false;
                    spnmodrateclient.Visible = true;
                    spnhotclient.Visible = false;
                }
                else
                {
                    spncoldclient.Visible = false;
                    spnmodrateclient.Visible = false;
                    spnhotclient.Visible = true;
                }
                int clientId = Convert.ToInt32(spnClientId.InnerText);
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                userRepository.ClientTypeUpdate(clientId, clientType, userId);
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
        protected void lnkNotcontacted_Click(object sender, EventArgs e)
        {
            try
            {
                LinkButton button = (LinkButton)sender;
                string buttonId = button.ID;
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int clientId = Convert.ToInt32(spnClientId.InnerText);


                string remarks = userRepository.ClientGetById(clientId).Remarks;
                lnkNotcontacted.Attributes.Remove("class");
                lnkAttemptedcontact.Attributes.Remove("class");
                lnkContact.Attributes.Remove("class");
                lnkConverted.Attributes.Remove("class");
                lnkLost.Attributes.Remove("class");

                switch (buttonId)
                {
                    case "lnkNotcontacted":
                        lnkNotcontacted.Attributes.Add("class", "active");
                        userRepository.UpdateStatus(clientId, 1, userId, remarks);
                        break;
                    case "lnkAttemptedcontact":
                        lnkAttemptedcontact.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 3, userId, remarks);
                        break;
                    case "lnkContact":
                        lnkContact.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 4, userId, remarks);
                        break;

                    case "lnkConverted":
                        lnkConverted.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 6, userId, remarks);
                        break;

                    case "lnkLost":
                        lnkLost.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 5, userId, remarks);
                        break;

                    default:
                        uc_msg.ShowErrorMessage("Error Occured");
                        break;

                }


               



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void ddlClientstatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int clientId = Convert.ToInt32(spnClientId.InnerText);

                int clientStatusChange = ddlClientstatus.SelectedIndex.ToInt32();


                string remarks = userRepository.ClientGetById(clientId).Remarks;
                lnkNotcontacted.Attributes.Remove("class");
                lnkAttemptedcontact.Attributes.Remove("class");
                lnkContact.Attributes.Remove("class");
                lnkConverted.Attributes.Remove("class");
                lnkLost.Attributes.Remove("class");

                switch (clientStatusChange)
                {
                    case 0:
                        lnkNotcontacted.Attributes.Add("class", "active");
                        userRepository.UpdateStatus(clientId, 1, userId, remarks);
                        break;
                    case 1:
                        lnkAttemptedcontact.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 3, userId, remarks);
                        break;
                    case 2:
                        lnkContact.Attributes.Add("class", "active");

                        userRepository.UpdateStatus(clientId, 4, userId, remarks);
                        break;

                    case 3:
                        lnkConverted.Attributes.Add("class", "active");
                        userRepository.UpdateStatus(clientId, 5, userId, remarks);

                        break;

                    case 4:
                        lnkLost.Attributes.Add("class", "active");
                        userRepository.UpdateStatus(clientId, 6, userId, remarks);

                        break;

                    default:
                        uc_msg.ShowErrorMessage("Error Occured");
                        break;

                }
            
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

                string remarks = userRepository.ClientGetById(followUps.ClientId).Remarks;
                Notifications notifications = new Notifications();
                notifications.NotificationName = "Followup Asssigned";
                notifications.NotificationType = "Followup";
                notifications.ActivityBy = followUps.UserId;
                notifications.ActivityOn = followUps.TeamId;
                notifications.ClientId = followUps.ClientId;
                notifications.NotificationMessage = "New Followup ( #Client#  ) Assign to #ActivityOn# by #ActivityBy#";
                notificationDataAccessLayer.InsertNotification(notifications);
                followUpRepository.Insert(followUps);
                userRepository.UpdateStatus(followUps.ClientId, 4, followUps.UserId, remarks);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "Client1stResponseModalHide();", true);

                LoadClientFollowup(followUps.ClientId);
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
                Notifications notifications = new Notifications();
                notifications.NotificationName = "Followup Asssigned";
                notifications.NotificationType = "Followup";
                notifications.ActivityBy = followUps.UserId;
                notifications.ActivityOn = followUps.TeamId;
                notifications.ClientId = followUps.ClientId;
                notifications.NotificationMessage = "New Followup ( #Client#  ) Assign to #ActivityOn# by #ActivityBy#";
                notificationDataAccessLayer.InsertNotification(notifications);
                followUpRepository.Insert(followUps);
                string remarks = userRepository.ClientGetById(followUps.ClientId).Remarks;

                userRepository.UpdateStatus(followUps.ClientId, 4, followUps.UserId, remarks);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "Client1stResponseModalHide();", true);

                LoadClientFollowup(followUps.ClientId);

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

                followUpRepository.UpdateFollowUpStatus(statusId, followUpId, remarks, userId);

                uc_msgUpdateActivityStatus.ShowSuccessfullMessage("Activity Added Successfully");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientUpdateResponseModalHide();", true);
            }
            catch (Exception exp)
            {

                uc_msgUpdateActivityStatus.ShowErrorMessage(exp.Message);
            }
        }


        private void GetTeamTable(int userId)
        {

            DataTable dataTable1 = dashboardRepository.GetTeamCountsByUserRole(userId);
            gvMyTeamInfo.DataSource = dataTable1;
            gvMyTeamInfo.DataBind();

            // Here we add five DataRows.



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
            Response.Redirect("https://api.whatsapp.com/send?phone=" + WhatsappNumber );
        }
        protected void btnWhatsappMobile_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String WhatsappNumber = user.WhatsappContact.ToString();
            //SendMessage("923335013401","testing auto sms");
            //"&text=" + "Your text here"
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("whatsapp://wa.me/$" + WhatsappNumber + "/");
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
            Response.Redirect("sms:" + Number );
            //< a href = "sms:/ phone number here /;?body=/ body text here /" > Link </ a >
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
                GetFollowUpList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                FollowUp followUps = new FollowUp();
                followUps.ClientId= Convert.ToInt32(ddlclientId.SelectedValue);
                followUps.TeamId = Convert.ToInt32(ddlTeamId.SelectedValue);
                followUps.FollowupType = Convert.ToInt32(ddlFollowupType.SelectedValue);
       
                followUps.FollowUpDate = DateTime.ParseExact(txtFollowUpDate.Text, "yyyy-MM-dd", null);
                followUps.FollowUpTime = Convert.ToDateTime(txtFollowUpTime.Text.Trim());
                followUps.Message = txtMessage.Text;
                followUps.Details = txtDetails.Text;
                followUps.Status = 1;

                followUps.UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                followUpRepository.Insert(followUps);

                Convert.ToInt32(ddlclientId.SelectedValue);
                Convert.ToInt32(ddlTeamId.SelectedValue);
                Convert.ToInt32(ddlFollowupType.SelectedValue);
                txtFollowUpDate.Text = "";
                txtFollowUpTime.Text = "";
                txtMessage.Text = "";
                txtDetails.Text = "";
                Convert.ToInt32(ddlStatus.SelectedValue);

                Uc_Msg2.ShowSuccessfullMessage("FollowUp Added SuccessFully");
                GetFollowUpList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);



            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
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
                    GetFollowUpList();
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


        protected void RepeaterFollowUp_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "editfollowup")
            {

                int id = Convert.ToInt32(e.CommandArgument);
                FollowUp followUp = followUpRepository.FollowUpGetById(id);
                UpdateddlClientId.SelectedValue = followUp.ClientId.ToString();
                UpdateddlTeamId.SelectedValue = followUp.TeamId.ToString();
                UpdateddlFollowupType.SelectedValue = followUp.FollowupType.ToString();
                UpdatetxtFollowupDate.Text = followUp.FollowUpDate.ToString("dd/MM/yyyy");
                UpdatetxtFollowupTime.Text = followUp.FollowUpTime.ToString("hh:mm tt");
                UpdatetxtMessage.Text = followUp.Message.ToString();
                UpdateddlStatus.SelectedValue = followUp.Status.ToString();
                UpdatetxtDetail.Text = followUp.Details.ToString();
                hdnFollowupId.Value = followUp.FollowupId.ToString();
                //ClientScript.RegisterStartupScript(this.GetType(), "popup", "openModalFollowUps();", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateFollowUpModal();", true);
         

            }
            else if (e.CommandName.ToLower() == "deletefollowup")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    followUpRepository.FollowUpsDelete(id, UserId);
               
                    GetFollowUpList();
                    uc_msg.ShowSuccessfullMessage("FollowUp Delete Successfull");
                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }

                uc_msg.ShowSuccessfullMessage("Follow Ups Deleted Successfully");
            }
            else if (e.CommandName.ToLower() == "updatestatus")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    FollowUp followUp = followUpRepository.FollowUpGetById(id);

                    ddlupdatestatusclientid.SelectedValue = followUp.ClientId.ToString();
                    ddlupdatestatusddlTeamId.SelectedValue = followUp.TeamId.ToString();
                    ddlupdatestatusfollowuptype.SelectedValue = followUp.FollowupType.ToString();
                    txtupdatestatusfollowupdate.Text = followUp.FollowUpDate.ToString("dd/MM/yyyy");
                    txtfollowuptimefollowstatus.Text = followUp.FollowUpTime.ToString("HH:mm tt");
                    txtmessagestatus.Text = followUp.Message.ToString();
                    txtoldstatus.Text = followUp.StatusName.ToString();
                    //ddlnewfollowupstatus.SelectedValue = followUp.StatusId.ToString();
                    txtdetailsstatus.Text = followUp.Details.ToString();
                    hdnupdatestatusfollowupid.Value = followUp.FollowupId.ToString();


                   ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateFollowUpStatusModal();", true);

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
                    User user = userRepository.ClientGetById(id);
                    hdnClientId2.Value = id.ToString();

                    spnTeammemberName.InnerText = Request.Cookies["userInfo"]["UserName"].ToString();
                    spnLeadOwner.InnerText = user.AssignName.ToString();
                    pLeadStatus.InnerText = user.StatusName.ToString();
                    pClientName.InnerText = user.DisplayName.ToString();
                    txtClientName.Value = user.DisplayName.ToString();
                    tdLeadsName.InnerText = user.DisplayName.ToString();
                    spnLeadsStatusTd.InnerText = user.StatusName.ToString();
                    spnLeadsEmailTd.InnerText = user.ClientMail.ToString();
                    spnClientId.InnerText = user.ClientId.ToString();

                    spnLeadsPhoneNoTd.InnerText = user.ClientContact.ToString();

                    spnLeadsWhatsAppNoTd.InnerText = user.WhatsappContact.ToString();
                    spnLeadsCreatedAt.InnerText = user.sysTime.ToString("yyyy MMMM, dd hh:mm tt");

                    ddlTeamId.SelectedValue = Request.Cookies["userInfo"]["UserId"].ToString();

                    spnTeamNameTd.InnerText = user.AssignName.ToString();
                    spnCompanyNameTd.InnerText = user.CompanyName.ToString();
                    spnDesignationTd.InnerText = user.Designation.ToString();
                    spnPhoneTd.InnerText = user.PhoneNo.ToString();
                    spnEmailTd.InnerText = user.Email.ToString();
                    RoleNameTd.InnerText = user.RoleName.ToString();
                    FormName.InnerText = user.IntresetedIn.ToString();



               



                    lnkNotcontacted.Attributes.Remove("class");
                    lnkAttemptedcontact.Attributes.Remove("class");
                    lnkContact.Attributes.Remove("class");
                    lnkConverted.Attributes.Remove("class");
                    lnkLost.Attributes.Remove("class");
                    ddlClientType.SelectedValue = user.ClientType.ToString();
                    if (user.ClientType.ToLower() == "cold client")
                    {
                        spncoldclient.Visible = true;
                        spnmodrateclient.Visible = false;
                        spnhotclient.Visible = false;
                    }
                    else if (user.ClientType.ToLower() == "moderate client")
                    {
                        spncoldclient.Visible = false;
                        spnmodrateclient.Visible = true;
                        spnhotclient.Visible = false;
                    }
                    else
                    {
                        spncoldclient.Visible = false;
                        spnmodrateclient.Visible = false;
                        spnhotclient.Visible = true;
                    }

                    LoadClientFollowup(id);


                    if (user.StatusId == 1)
                    {
                        lnkNotcontacted.Attributes.Add("class", "active");
                        ddlClientstatus.SelectedIndex = 0;
                    }
                    else if (user.StatusId == 3)
                    {
                        lnkAttemptedcontact.Attributes.Add("class", "active");
                        ddlClientstatus.SelectedIndex = 1;

                    }
                    else if (user.StatusId == 4)
                    {
                        lnkContact.Attributes.Add("class", "active");
                        ddlClientstatus.SelectedIndex = 2;

                    }

                    else if (user.StatusId == 15 || user.StatusId == 5)
                    {
                        lnkLost.Attributes.Add("class", "active");
                        ddlClientstatus.SelectedIndex = 3;

                    }

                    else if (user.StatusId == 6 || user.StatusId == 7)
                    {
                        lnkConverted.Attributes.Add("class", "active");
                        ddlClientstatus.SelectedIndex = 4;

                    }

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientDetails();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
        }

        private void LoadClientFollowup(int ClientId)
        {
            try
            {
                string html = "";
                StringBuilder sb = new StringBuilder();
                DataTable dataTable = followUpRepository.FollowUpGetAllDetailByClientId(ClientId);
                foreach (DataRow dataRow in dataTable.Rows)
                {
                    spnTotalActivity.InnerText = dataRow["TotalActivity"].ToString();
                    spnPastActivity.InnerText = dataRow["PastActivity"].ToString();
                    spnUpCommingActivity.InnerText = dataRow["UpcommingActivity"].ToString();
                    spnTodatActivity.InnerText = dataRow["TodayActivity"].ToString();
                    spnOurDueActivity.InnerText = dataRow["OverDueActivity"].ToString();
                }

                DataTable dataTable1 = followUpRepository.FollowUpGetAllByClientId(ClientId);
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
                        html += "<span class='text-12 '>Assigned:  " + dataRow1["TeamName"].ToString() + "</span><br/>";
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
                        html += "<span class='text-12 '>Assigned:  " + dataRow1["TeamName"].ToString() + "</span><br/>";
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
                        html += "<span class='text-12 '>Assigned:  " + dataRow1["TeamName"].ToString() + "</span><br/>";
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
                        html += "<span class='text-12 '>Assigned:  " + dataRow1["TeamName"].ToString() + "</span><br/>";
                        html += "<p class='description '>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }

                }



                User user = userRepository.ClientGetById(ClientId);
                if (user.AssignTo > 0 && user.AssignDate != "")
                {
                    html += "<div class='timeline '>";
                    html += "<a href='#' class='timeline-content text-black' style='color:black !important'>";

                    html += "<span class='year'>" + user.AssignDate + "</span>";
                    html += "<span class='text-32 text-center '>Name: <strong> " + user.DisplayName + "</strong></span><br/>";
                    html += "<span class='text-12 '>email: " + user.ClientMail + "</span><br/>";
                    html += "<span class='text-12 '>phone:  " + user.ClientContact + "</span><br/>";
                    html += "<span class='text-12 '>Assigned:  " + user.AssignName + "</span><br/>";
                    html += "<span class='text-12 '>LeadsDate:  " + user.AssignDate + "</span><br/>";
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

        private void ClientDDL()
        {
            try
            {
                DataTable dt = new DataTable(); 
                dt = genericDDLRepository.ClientNameFollowUpType();
                ddlclientId.DataSource = dt;
                ddlclientId.DataTextField = "ClientNamee";
                ddlclientId.DataValueField = "ClientId";
                ddlclientId.DataBind();
                ddlclientId.Items.Insert(0, new ListItem("-Select-", "-1"));


                UpdateddlClientId.DataSource = dt;
                UpdateddlClientId.DataTextField = "ClientNamee";
                UpdateddlClientId.DataValueField = "ClientId";
                UpdateddlClientId.DataBind();
                UpdateddlClientId.Items.Insert(0, new ListItem("-Select-", "-1"));



                ddlupdatestatusclientid.DataSource = dt;
                ddlupdatestatusclientid.DataTextField = "ClientNamee";
                ddlupdatestatusclientid.DataValueField = "ClientId";
                ddlupdatestatusclientid.DataBind();
                ddlupdatestatusclientid.Items.Insert(0, new ListItem("-Select-", "-1"));

               


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void gvMyTeamInfo_ItemCommand(object source, RepeaterCommandEventArgs e)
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

                uc_msg.ShowErrorMessage(exp.Message);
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

        
    }
}