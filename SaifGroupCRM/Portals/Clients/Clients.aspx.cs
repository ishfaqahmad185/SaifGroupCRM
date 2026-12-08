
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using CRM.Models;
using BLL;
using System.Web.UI.WebControls;
using ExtensionMethods;
using System.Data;
using _Helper;
using System.Text;
using CRM.Model;
using System.Web.Services;
using System.Web.Script.Services;
using Newtonsoft.Json;
using ClosedXML.Excel;
using System.IO;
using System.Diagnostics;
using CRMWebAPP.Helper;
using System.Threading.Tasks;
using System.Net.Http;
using System.Net.Http.Headers;
using SaifGroupCRM.Models;
using PhoneNumbers;
using System.Net;
using SaifGroupCRM.Helper;

namespace CRM.Portals.Clients
{


    public partial class Clients : System.Web.UI.Page
    {


        UserRepository userRepository = new UserRepository();
        FollowUpRepository followUpRepository = new FollowUpRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        TeamRepository teamRepository = new TeamRepository();
        DashboardRepository dashboardRepository = new DashboardRepository();
        NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();
        SendNotification sendNotification = new SendNotification();
       
        
        protected void Page_Load(object sender, EventArgs e)
        {
        
            if (!IsPostBack)
            {
              
                Page.Title = "leads";

             

                HttpCookie reqCookies = Request.Cookies["userInfo"];



                if (reqCookies != null)
                {

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                int roleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
                Boolean isSuperUser = Convert.ToBoolean(Request.Cookies["userInfo"]["IsSuperUser"]);


                LoadProjects();
                LoadStatuses();
                LoadTeamMember();
                LoadFollowUpStatus();
                LoadFollowUpType();
                LoadShareTeamMember();
                TeamDDL();
           
                CheckClientList(); 
              

                
                if (roleId == 1 || roleId == 2 || isSuperUser == true)
                {





                }
                else
                {
                 
                    btnGroupView.Visible = false;
                    ViewAllClients.Visible = false;
                    ViewMyClients.Visible = false;
                    lnkExportToExcel.Visible = false;
                    divBtnAssignLeadsInBluk.Visible = false;
                   
                }






            }
            UC_Pagination.ButtonClickDemo += new EventHandler(UC_Pagination_ButtonClick);
            UC_Pagination1.ButtonClickDemo += new EventHandler(UC_Pagination1_ButtonClick);
          
            
        }

        private void CheckClientList()
        {
            try
            {

                if (!string.IsNullOrEmpty(Request.QueryString["teammember"]))
                {
                    int id = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["teammember"].ToString()).ToInt32();
                    Team usr = teamRepository.ManageTeamGetById(id);
                    spanClientName.InnerText = usr.FirstName + " " + usr.LastName;

                    GetClientList2(id, usr.RoleId);

                    if (usr.RoleId != 5)
                    {
                        if(usr.RoleId== 1 || usr.RoleId == 2){
                            GetTeamTable(-1);
                        }
                        else
                        {
                            int id2 = usr.TeamId;
                            GetTeamTable(id2);
                        }
                       

                    }
                    else
                    {
                        divMyTeamClientsDetail.Visible = false;
                    }

                }
                else
                {

                  
                   
                    GetClientList();
                   

                    spanClientName.InnerText = "My";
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

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }


        private void GetTeamTable(int userId)
        {
                    
            DataTable dataTable1 = dashboardRepository.GetTeamCountsByUserRole(userId);
            gvMyTeamInfo.DataSource = dataTable1;
            gvMyTeamInfo.DataBind();

            // Here we add five DataRows.



        }



        protected async void btnSave_Click(object sender, EventArgs e)
        {
            try
            {


                User user = new User();
                user.ClientFirstName = txtFirstName.Text;
                user.ClientLastName = txtLastName.Text;
                user.DisplayName = txtFirstName.Text.Trim() +" "+txtLastName.Text.Trim();
                user.ClientMail = txtEmail.Text;
                user.ClientContact = GenericHelper.ConvertPhoneNo(txtMobile.Text.Trim().ToString().Replace(" ","").ToString());
                user.ClientContact2 = GenericHelper.ConvertPhoneNo(txtContactno2.Text.Trim().ToString().Replace(" ", "").ToString()); 
                user.WhatsappContact = GenericHelper.ConvertPhoneNo(txtWhatsapp.Text.Trim().ToString().Replace(" ", "").ToString()); 
                user.AssignTo = ddladdassignto.SelectedValue.ToInt32();
                user.ProjectId = ddlProject.SelectedValue.ToInt32();
                user.Remarks = txtRemarks.Text;
                user.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                user.AddedFrom = "manual";
                int result = userRepository.Insert(user);
                if (result == -1)
                {
                    throw new Exception("Phone no already exists Try Another Phone No");
                }
                txtFirstName.Text = "";
                txtLastName.Text = "";
                //txtDisplayName.Text = "";
                txtEmail.Text = "";
                txtMobile.Text = "";
                txtContactno2.Text = "";
                txtWhatsapp.Text = "";
                txtRemarks.Text = "";
                Uc_Msg2.ShowSuccessfullMessage("Client Added SuccessFully");
                GetClientList();

                if (user.AssignTo > 0)
                {
                    await sendNotification.NotificationSend(user.AssignTo, "Hub CRM", $"New Client  ({user.DisplayName})  Assign to you");

                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);


            }
            catch (Exception exp)
            {
                Uc_Msg2.ShowErrorMessage(exp.Message);

            }



        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            //e.CommandArgument contains your id
            if (e.CommandName.ToLower() == "editclient")
            {
                var text = txtUpdateFirstName.Text.Trim() +"" + txtUpdateLastName.Text.Trim();
                int id = Convert.ToInt32(e.CommandArgument);
                User user = userRepository.ClientGetById(id);
                txtUpdateFirstName.Text = user.ClientFirstName.ToString();
                txtUpdateLastName.Text = user.ClientLastName.ToString();
                text = user.DisplayName.ToString();
                txtUpdateClientEmail.Text = user.ClientMail.ToString();
                txtUpdateClientContact2.Text = user.ClientContact2.ToString();
                txtUpdateClientContact.Text = user.ClientContact.ToString();
                txtUpdateWhatsappNumber.Text = user.WhatsappContact.ToString();
                ddlProjectUpdate.SelectedValue = user.ProjectId.ToString();
                hdnClientId.Value = user.ClientId.ToString();
                if (user.AssignTo > 0)
                {
                    ddlUpdateAssignTo.SelectedValue = user.AssignTo.ToString();
                }
                else
                {
                    ddlUpdateAssignTo.SelectedValue = (-1).ToString();
                }


                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openModal();", true);

            }
            else if (e.CommandName.ToLower() == "deleteclient")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    userRepository.Delete(id);
                    GetClientList();
                    uc_msg.ShowSuccessfullMessage("Client Delete Successfully");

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
                    User user = userRepository.ClientGetById(id);

                    txtUpdateStatusDisplayName.Text = user.DisplayName.ToString();
                    txtUpdateStatusEmail.Text = user.ClientMail.ToString();
                    txtUpdateStatusContactNumber.Text = user.ClientContact.ToString();
                    txtUpdateStatusContactNo2.Text = user.ClientContact2.ToString();
                    txtUpdateStatusWhatsaapNumber.Text = user.WhatsappContact.ToString();
                    txtOldStatus.Text = user.StatusName.ToString();
                    ddlStatusNew.SelectedValue = user.StatusId.ToString();
                    hdnUpdateStatusClientId.Value = user.ClientId.ToString();
                    txtUpdateClientSatusRemarks.Text = user.Remarks.ToString();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateModal();", true);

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
                    User user = userRepository.ClientGetById(id);

                    txtAssignToDisplayName.Text = user.DisplayName.ToString();
                    txtAssignToEmail.Text = user.ClientMail.ToString();
                    txtAssignMobile.Text = user.ClientContact.ToString();
                    txtAssignContactNo2.Text = user.ClientContact2.ToString();
                    txtAssignWhatsapp.Text = user.WhatsappContact.ToString();

                    if (user.AssignTo > 0)
                    {
                        ddlUpdateAssignTo.SelectedValue = user.AssignTo.ToString();
                    }
                    else
                    {
                        ddlUpdateAssignTo.SelectedValue = (-1).ToString();
                    }
                    hdnUpdateStatusClientId.Value = user.ClientId.ToString();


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
                    hdnClientIdTd.Value=user.ClientId.ToString();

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
                    spnRemarks.InnerText = user.Remarks.ToString();


                    txtAssignWhatsapp.Text = user.WhatsappContact.ToString();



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

                    LoadClientFollowup(user.ClientId);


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
                    LoadCompanies();
                    GetProjectFileList();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientDetails();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
            else if (e.CommandName.ToLower() == "sharelead")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    User user = userRepository.ClientGetById(id);
                    txtLeadShareName.Text = user.DisplayName;
                    txtLeadShareEmail.Text = user.ClientMail;
                    txtLeadSharePhone.Text = user.ClientContact;
                    txtLeadShareContactNo2.Text = user.ClientContact2;
                    txtLeadShareWhatsapp.Text = user.WhatsappContact;
                    txtLeadOwner.Text = user.AssignName;
                    hdnShareLeadId.Value = user.ClientId.ToString();
                    hdnLeadOwnerId.Value = user.AssignTo.ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientLeadShare();", true);


                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }


            }

        }
        public void GetClientList()
        {
            Response.Cookies["teamview"].Value = "team";



            int statusId = -1;
            if (!string.IsNullOrEmpty(Request.QueryString["statusId"]))
            {
                statusId = Request.QueryString["statusId"].ToInt32();
            }

            int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            GetClientList(userId, statusId);






        }

        public void GetClientList2(int id, int RoleId)
        {
            Response.Cookies["teamview"].Value = "team";

            int statusId = -1;
            if (!string.IsNullOrEmpty(Request.QueryString["statusId"]))
            {
                statusId = Request.QueryString["statusId"].ToInt32();
            }
            int userId = id;
            GetClientList(userId, statusId);


        }


        //protected void txtUpdateFirstName_TextChanged(object sender, EventArgs e)
        //{
        //    txtUpdateDisplayName.Text = txtUpdateFirstName.Text.Trim() + " " + txtUpdateLastName.Text.Trim();
        //}
        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlStatusNew.SelectedValue.ToInt32() > 0)
                {

                    int ClientId = hdnUpdateStatusClientId.Value.ToInt32();
                    int StatusId = ddlStatusNew.SelectedValue.ToInt32();
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    string remarks = txtUpdateClientSatusRemarks.Text.Trim();
                    userRepository.UpdateStatus(ClientId, StatusId, UserId, remarks);
                    uc_msgUpdateStatus.ShowSuccessfullMessage("Client Status Updated SuccessFully");
                    GetClientList();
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
                ddlActivityType.Items.Insert(0, new ListItem("-Select-", "-1")); UpdateddlFollowupType.DataSource = dt;
                ddlActivityType.Items.Remove(ddlActivityType.Items.FindByValue("5"));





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
                Page.Title = "Leads";
                DataTable dt = new DataTable();
                dt = genericDDLRepository.FollowUpStatusGetAll();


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

        protected void btnUpdateClient_Click(object sender, EventArgs e)
        {

            try
            {
                User usr = new User();
                usr.ClientId = hdnClientId.Value.ToInt32();
                usr.ClientFirstName = txtUpdateFirstName.Text.Trim();
                usr.ClientLastName = txtUpdateLastName.Text.Trim();

                usr.DisplayName = txtUpdateFirstName.Text.Trim()+" "+ txtUpdateLastName.Text.Trim();
                usr.ClientMail = txtUpdateClientEmail.Text.Trim();

                usr.ClientContact = txtUpdateClientContact.Text.Trim();
                usr.ClientContact2 = txtUpdateClientContact2.Text.Trim();
                usr.WhatsappContact = txtUpdateWhatsappNumber.Text.Trim();
                usr.AssignTo = ddlUpdateAssignTo.SelectedValue.ToInt32();
                usr.ProjectId = ddlProjectUpdate.SelectedValue.ToInt32();
                usr.Remarks = txtRemarksUpdate.Text;
                usr.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                userRepository.UpdateClient(usr);
                uc_msgUpdate.ShowSuccessfullMessage("Client Updated SuccessFully");
                GetClientList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdate.ShowErrorMessage(exp.Message);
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

                ddlProjectUpdate.DataSource = dt;
                ddlProjectUpdate.DataTextField = "CompanyName";
                ddlProjectUpdate.DataValueField = "CompanyId";
                ddlProjectUpdate.DataBind();
                ddlProjectUpdate.Items.Insert(0, new ListItem("-Select-", "-1")); 
                
                ddlProjectSearch.DataSource = dt;
                ddlProjectSearch.DataTextField = "CompanyName";
                ddlProjectSearch.DataValueField = "CompanyId";
                ddlProjectSearch.DataBind();
                ddlProjectSearch.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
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
                dt = genericDDLRepository.StatusGetAll();



                ddlStatusNew.DataSource = dt;
                ddlStatusNew.DataTextField = "StatusName";
                ddlStatusNew.DataValueField = "StatusId";
                ddlStatusNew.DataBind();
                ddlStatusNew.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlSearchStatus.DataSource = dt;
                ddlSearchStatus.DataTextField = "StatusName";
                ddlSearchStatus.DataValueField = "StatusId";
                ddlSearchStatus.DataBind();
                ddlSearchStatus.Items.Insert(0, new ListItem("-Select-", "-1"));

                //UpdateddlStatus.DataSource = dt;
                //UpdateddlStatus.DataTextField = "StatusName";
                //UpdateddlStatus.DataValueField = "StatusId";
                //UpdateddlStatus.DataBind();
                //UpdateddlStatus.Items.Insert(0, new ListItem("-Select-", "-1"));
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


        private void LoadShareTeamMember()
        {
            try
            {
                DataTable dt = new DataTable();
              
                    dt = teamRepository.ManageTeamGetAll(-1);

                   

                
                ddlLeadShareTeam.DataSource = dt;
                ddlLeadShareTeam.DataTextField = "Title";
                ddlLeadShareTeam.DataValueField = "TeamId";
                ddlLeadShareTeam.DataBind();
                ddlLeadShareTeam.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception)
            {

                throw;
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

                ddlAssignTo.DataSource = dt;
                ddlAssignTo.DataTextField = "Title";
                ddlAssignTo.DataValueField = "TeamId";
                ddlAssignTo.DataBind();
                ddlAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddladdassignto.DataSource = dt;
                ddladdassignto.DataTextField = "Title";
                ddladdassignto.DataValueField = "TeamId";
                ddladdassignto.DataBind();
                ddladdassignto.Items.Insert(0, new ListItem("-Select-", "-1"));

              

                ddlAssignToSearch.DataSource = dt;
                ddlAssignToSearch.DataTextField = "Title";
                ddlAssignToSearch.DataValueField = "TeamId";
                ddlAssignToSearch.DataBind();
                ddlAssignToSearch.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }

        }

        protected async void btnAssignToUpdate_Click(object sender, EventArgs e)
        {
            try
            {

                if (ddlAssignTo.SelectedValue.ToInt32() > 0)
                {

                    int ClientId = hdnUpdateStatusClientId.Value.ToInt32();
                    int AssignTo = ddlAssignTo.SelectedValue.ToInt32();
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                    userRepository.UpdateAssignTo(ClientId, AssignTo, UserId);
                    Notifications notifications = new Notifications();
                    notifications.NotificationName = "Client Asssigned";
                    notifications.NotificationType = "Client";
                    notifications.ActivityBy = UserId;
                    notifications.ActivityOn = AssignTo;
                    notifications.ClientId = ClientId;
                    notifications.NotificationMessage = "New Lead ( #Client#  ) Assign to #ActivityOn# by #ActivityBy#";
                    notificationDataAccessLayer.InsertNotification(notifications);
                    uc_msgAssignTo.ShowSuccessfullMessage("Client Assign To Team Member SuccessFully");
                    Team team = teamRepository.ManageTeamGetById(UserId);
                    User user = userRepository.ClientGetById(ClientId);
                    await sendNotification.NotificationSend(AssignTo, "Hub CRM", $"The Client  ({user.DisplayName}) Assign To you By {team.FirstName} {team.LastName} ");

                    GetClientList();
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
            if (WhatsappNumber.Length == 11)
            {
                if (WhatsappNumber[0] == '0')
                {
                    WhatsappNumber = WhatsappNumber.Remove(0, 1);
                    WhatsappNumber = "+92" + WhatsappNumber;
                }
            }
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("https://api.whatsapp.com/send?phone=" + WhatsappNumber);
        }

        protected void btnWhatsappMobile_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String WhatsappNumber = user.WhatsappContact.ToString();
            if (WhatsappNumber.Length == 11)
            {
                if (WhatsappNumber[0] == '0')
                {
                    WhatsappNumber = WhatsappNumber.Remove(0, 1);
                    WhatsappNumber = "+92" + WhatsappNumber;
                }
            }
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("whatsapp://send?phone=" + WhatsappNumber);
        }




        protected void btnEmail_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Email = user.ClientMail.ToString();
            Response.Redirect("https://mail.google.com/mail/?view=cm&fs=1&to=" + Email);
        }

        protected void btnMessage_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("sms:" + Number);
            //< a href = "sms:/ phone number here /;?body=/ body text here /" > Link </ a >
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

        protected async void btn1stResponse_Click(object sender, EventArgs e)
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
                var user = userRepository.ClientGetById(followUps.ClientId);

                await sendNotification.NotificationSendByClient(followUps.ClientId, "Hub CRM", $"New Activity {followUps.Details} - ({user.DisplayName})  Assign to {user.AssignName}");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "Client1stResponseModalHide();", true);

                LoadClientFollowup(followUps.ClientId);
            }
            catch (Exception exp)
            {

                uc_msg1stResponse.ShowErrorMessage(exp.Message);
            }
        }

        protected async void btnAddNewActivity_Click(object sender, EventArgs e)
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
                LoadClientFollowup(followUps.ClientId);
                var user = userRepository.ClientGetById(followUps.ClientId);

                await sendNotification.NotificationSendByClient(followUps.ClientId, "Hub CRM", $"New Followup {followUps.Details} - ({user.DisplayName})  Assign to {user.AssignName}");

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

                followUpRepository.UpdateFollowUpStatus(statusId, followUpId, remarks, userId);

                uc_msgUpdateActivityStatus.ShowSuccessfullMessage("Activity Added Successfully");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClientUpdateResponseModalHide();", true);
            }
            catch (Exception exp)
            {

                uc_msgUpdateActivityStatus.ShowErrorMessage(exp.Message);
            }
        }

        protected async void btnLeadShare_Click(object sender, EventArgs e)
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
                GetClientList();
                Team team = teamRepository.ManageTeamGetById(shareBy);
                User user = userRepository.ClientGetById(clientId);
                await sendNotification.NotificationSend(shareWith, "Hub CRM", $"{team.FirstName} {team.LastName}  share Client  ({user.DisplayName}) With you ");

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseLeadShareModal();", true);

            }
            catch (Exception exp)
            {

                uc_msgShareLead.ShowErrorMessage(exp.Message);
                return;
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


                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user);



                }
                else if (e.CommandName.ToLower() == "teamdetail-newleads")
                {


                    Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user + "&statusId=" + 1);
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

        protected void ViewAllClients_Click(object sender, EventArgs e)
        {
            Page.Title = "Leads";
            try
            {
                ViewAllClients.CssClass = "btn btn-primary btn-rounded text-white float-right mr-2";
                ViewMyClients.CssClass = "btn btn-outline-success btn-rounded  float-right mr-2";
                Response.Cookies["teamview"].Value = "all";
                GetClientList(-1, -1);


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }


        private void GetClientList(int UserId, int StatusId)
        {
            
            int pageIndex = UC_Pagination.IndexNumber;
            int pageSize = UC_Pagination.SelectedValue;
            string clientName = txtSerachName.Text.Trim();
            string phoneNo = txtSearchPhone.Text.Trim();
            int Status = ddlSearchStatus.SelectedValue.ToInt32();
            string facebookpage = txtSearchFacebook.Text.Trim();
          
            int assignTo=ddlAssignToSearch.SelectedValue.ToInt32();
            int projectId=ddlProjectSearch.SelectedValue.ToInt32();
          
            DataTable dataTable = userRepository.ClientsGetByTeamId(UserId, StatusId, pageIndex, pageSize, clientName, phoneNo, Status, facebookpage, assignTo,projectId);
           
            Repeater1.DataSource = dataTable;
            Repeater1.DataBind();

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
        protected void ViewMyClients_Click(object sender, EventArgs e)
        {
            try
            {

                ViewMyClients.CssClass = "btn btn-primary btn-rounded text-white float-right mr-2";
                ViewAllClients.CssClass = "btn btn-outline-success btn-rounded  float-right mr-2";
                Response.Cookies["teamview"].Value = "team";
                GetClientList();
            }
            catch (Exception exp)
            {


                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void rdoClientType_SelectedIndexChanged(object sender, EventArgs e)
        {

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
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetAllFollowupsByClient(string clientId)
        {
            try
            {
                string jsonResult = "";
                FollowUpRepository followUpRepository = new FollowUpRepository();
                DataTable dt = followUpRepository.FollowUpGetAllByClientId(clientId.ToInt32());

                if (dt.Rows.Count > 0)
                {
                    jsonResult = JsonConvert.SerializeObject(dt);
                }

                return jsonResult;
            }
            catch (Exception)
            {

                return "";
            }

        }


        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetAllChatData(string clientId)
        {
            try
            {
               
                string jsonResult = "";
                WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
               List<WhatsAppChat> whatsAppChats = whatsAppChatRepository.WhatsAppChatGetByClientId(clientId.ToInt32()).ToList();

               
                    jsonResult = JsonConvert.SerializeObject(whatsAppChats);
                

                return jsonResult;
            }
            catch (Exception)
            {

                return "";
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


                GetClientList();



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
                GetClientList();
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void UC_Pagination_ButtonClick(object sender, EventArgs e)
        {

            if (Request.Cookies["teamview"].Value.ToString() == "team")
            {


                if (!string.IsNullOrEmpty(Request.QueryString["teammember"]))
                {
                    int id = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["teammember"].ToString()).ToInt32();
                    Team usr = teamRepository.ManageTeamGetById(id);
                    spanClientName.InnerText = usr.FirstName + " " + usr.LastName;

                    GetClientList2(id, usr.RoleId);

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


                    GetClientList();
                    spanClientName.InnerText = "My";
                    int roleId = Request.Cookies["userInfo"]["RoleId"].ToInt32();
                    if (roleId != 5)
                    {
                        if(roleId == 1 || roleId == 2)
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
            }
            else
            {
                GetClientList(-1, -1);

            }
        }
        protected void UC_Pagination1_ButtonClick(object sender, EventArgs e)
        {
            UC_Pagination.IndexNumber = UC_Pagination1.IndexNumber;
            UC_Pagination.SelectedValue = UC_Pagination1.SelectedValue;

            if (Request.Cookies["teamview"].Value.ToString() == "team")
            {


                if (!string.IsNullOrEmpty(Request.QueryString["teammember"]))
                {
                    int id = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["teammember"].ToString()).ToInt32();
                    Team usr = teamRepository.ManageTeamGetById(id);
                    spanClientName.InnerText = usr.FirstName + " " + usr.LastName;

                    GetClientList2(id, usr.RoleId);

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


                    GetClientList();
                    spanClientName.InnerText = "My";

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
            }
            else
            {
                GetClientList(-1, -1);

            }



        }

        private void FillUC_Pagination1()

        {
            UC_Pagination1.IndexNumber = UC_Pagination.IndexNumber;
            UC_Pagination1.SelectedValue = UC_Pagination.SelectedValue;
            UC_Pagination1.TotalRecord = UC_Pagination.TotalRecord;
            UC_Pagination1.TotalRows = UC_Pagination.TotalRows;
        }

        protected void LbExportToExcel_Click(object sender, EventArgs e)
        {
            try
            {
                int pageIndex = 1;
                int pageSize = 999999999;


                DataTable dataTable = userRepository.GetExportToExcelClients();

                UC_Pagination.SelectedValue = 214748364;

                int desiredSize = 14;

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


                    string filename = "Leads-list-" + DateTime.Now.ToString() + ".xlsx";


                    using (XLWorkbook wb = new XLWorkbook())
                    {
                        wb.Worksheets.Add(dataTable, "Leads-list");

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



        protected void lnkClear_Click(object sender, EventArgs e)
        {
            txtSearchAssignTo.Text = string.Empty;
            txtSearchFacebook.Text = string.Empty;
            txtLeadSharePhone.Text = string.Empty;
            txtSerachName.Text = string.Empty;
            txtSearchPhone.Text = string.Empty;

            ddlSearchStatus.SelectedIndex = 0;
            ddlAssignToSearch.SelectedIndex = 0;
            ddlProjectSearch.SelectedIndex = 0;

            if (Request.Cookies["teamview"].Value.ToString() == "team")
            {
                CheckClientList();
            }
            else
            {
                GetClientList(-1, -1);
            }

        }


        protected void lnkSearch_Click(object sender, EventArgs e)
        {
            try
            {
                if (Request.Cookies["teamview"].Value.ToString() == "team")
                {
                    CheckClientList();
                }
                else
                {
                    GetClientList(-1, -1);
                }
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void lnkExportSelectedDataToExcel_Click(object sender, EventArgs e)
        {

            DataTable dataTable=new DataTable();
            int pageIndex = 1;
            int pageSize = 999999999;

            string clientName = txtSerachName.Text.Trim();
            string phoneNo = txtSearchPhone.Text.Trim();
            int Status = ddlSearchStatus.SelectedValue.ToInt32();
            string facebookpage = txtSearchFacebook.Text.Trim();
            int assignTo = ddlAssignToSearch.SelectedValue.ToInt32();
            int projectId = ddlProjectSearch.SelectedValue.ToInt32();
          

            if (Request.Cookies["teamview"].Value.ToString() == "team")
            {

                if (!string.IsNullOrEmpty(Request.QueryString["teammember"]))
                {
                    int id = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["teammember"].ToString()).ToInt32();
                    Team usr = teamRepository.ManageTeamGetById(id);
                    spanClientName.InnerText = usr.FirstName + " " + usr.LastName;



                    int statusId = -1;
                    if (!string.IsNullOrEmpty(Request.QueryString["statusId"]))
                    {
                        statusId = Request.QueryString["statusId"].ToInt32();
                    }
                    int userId = id;
                     dataTable = userRepository.ClientsGetByTeamId(userId, statusId, pageIndex, pageSize, clientName, phoneNo, Status, facebookpage, assignTo,projectId);






                }
                else
                {
                    int statusId = -1;
                    if (!string.IsNullOrEmpty(Request.QueryString["statusId"]))
                    {
                        statusId = Request.QueryString["statusId"].ToInt32();
                    }

                    int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                     dataTable = userRepository.ClientsGetByTeamId(userId, statusId, pageIndex, pageSize, clientName, phoneNo, Status, facebookpage, assignTo,projectId);



                }
            }
            else
            {
                 dataTable = userRepository.ClientsGetByTeamId(-1, -1, pageIndex, pageSize, clientName, phoneNo, Status, facebookpage, assignTo,projectId);

            }


            UC_Pagination.SelectedValue = 214748364;

            int desiredSize = 14;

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


                string filename = "Leads-list-" + DateTime.Now.ToString() + ".xlsx";


                using (XLWorkbook wb = new XLWorkbook())
                {
                    wb.Worksheets.Add(dataTable, "Leads-list");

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

        protected async void btnSendMessag_Click(object sender, EventArgs e)
        {
            try
            {
                string WhatsappNo = GenericHelper.ConvertPhoneNo(spnLeadsWhatsAppNoTd.InnerText.ToString());

                string messageData = txtSendMessage.Text.ToString();

                var response = await WhatsappHelper.SendWhatsappMessage(WhatsappNo, messageData);

                if (response.StatusCode.ToInt32() == 200)
                {
                    uc_msg_SendMessage.ShowSuccessfullMessage("Message Send Successfully");
                }
                else
                {
                    ErrorModel errorModel = new ErrorModel();

                    var data = response.Content.ReadAsStringAsync().Result;
                    errorModel = JsonConvert.DeserializeObject<ErrorModel>(data);

                    if (errorModel.error.error_user_msg != null)
                    {
                        uc_msg_SendMessage.ShowErrorMessage(errorModel.error.error_user_msg);

                    }
                    else
                    {
                        uc_msg_SendMessage.ShowErrorMessage(errorModel.error.message);
                    }

                    return;
                }

                InsertWhatsappMessage(WhatsappNo, messageData);

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseSendMessageModal();", true);
            }
            catch (Exception exp)
            {

                uc_msg_SendMessage.ShowErrorMessage(exp.Message);
            }

          
           


        }

        private void InsertWhatsappMessage(string WhatsappNo, string messageData)
        {

            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();

            WhatsAppChat whatsAppChat = new WhatsAppChat();
            whatsAppChat.ChatText = messageData;
            whatsAppChat.ChatUser = Request.Cookies["userInfo"]["UserId"].ToInt32();
            whatsAppChat.isClient = false;
            whatsAppChat.ClientId = spnClientId.InnerText.Trim().ToString().ToInt32();
            whatsAppChat.WhatsAppMessageId = WhatsappNo;

            whatsAppChatRepository.Insert(whatsAppChat);
        }

        public void GetProjectFileList()
        {
            ProjectFileRepository projectFileRepository = new ProjectFileRepository();
          
            int id = ddlProjectIdName.SelectedValue.ToInt32();
            RepeaterProjectFile.DataSource = projectFileRepository.ProjectFileGetAll(id);
            RepeaterProjectFile.DataBind();
        }

        private void LoadCompanies()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ProjectDDL();
               
                ddlProjectIdName.DataSource = dt;
                ddlProjectIdName.DataTextField = "CompanyName";
                ddlProjectIdName.DataValueField = "CompanyId";
                ddlProjectIdName.DataBind();
                ddlProjectIdName.Items.Insert(0, new ListItem("-Select-", "-1"));


            }
            catch (Exception)
            {

                throw;
            }


        }

        protected async void RepeaterProjectFile_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
             if (e.CommandName.ToLower() == "shareprojectfile")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    ProjectFileRepository projectFileRepository = new ProjectFileRepository();
                    LoadTeamMember();
                    ProjectFile projectFile = projectFileRepository.ProjectFileGetById(id);
                    int clientId = spnClientId.InnerText.ToInt32();
                    string contactNo = userRepository.ClientGetById(clientId).WhatsappContact.ToString();
                    string fileType = projectFile.FileType;
                    string fileUrl = projectFile.ProjectURL.ToString() + projectFile.FileURL.Replace("~/", "");

                    WhatsappHelper whatsappHelper = new WhatsappHelper();

                    var response = await whatsappHelper.SendWhatsappMediaFile(contactNo, fileType, fileUrl);

                    if (response.StatusCode.ToInt32() == 200)
                    {
                        ShareFileMessage.ShowSuccessfullMessage("File Shared Successfully");
                    }
                    else
                    {
                        ErrorModel errorModel = new ErrorModel();

                        var data = response.Content.ReadAsStringAsync().Result;
                        errorModel = JsonConvert.DeserializeObject<ErrorModel>(data);

                        if (errorModel.error.error_user_msg != null)
                        {
                            ShareFileMessage.ShowErrorMessage(errorModel.error.error_user_msg);
                           
                        }
                        else
                        {
                            ShareFileMessage.ShowErrorMessage(errorModel.error.message);
                        }
                        return;

                    }

                    
                    ShareFileMessage.ShowSuccessfullMessage("File Shared SuccessFully");
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseShareMessageModal();", true);
                  
                }
                catch (Exception exp)
                {

                    ShareFileMessage.ShowErrorMessage(exp.Message);
                }


            }
        }

        
        protected void ddlProject_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {

                GetProjectFileList();

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

    }
}
