using _Helper;
using BLL;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Clients
{
    public partial class UnAssignLeads : System.Web.UI.Page
    {
        UserRepository userRepository = new UserRepository();
        TeamRepository teamRepository = new TeamRepository();

        NotificationDataAccessLayer notificationDataAccessLayer = new NotificationDataAccessLayer();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string statusId = Request.QueryString["data-id"].ToString();
              
                LoadUnAssignData(statusId);
                LoadTeamMember();
            }
        }

       

        private void LoadTeamMember()
        {
            DataTable dt = new DataTable();
           
                dt = teamRepository.ManageTeamGetAll(-1);

            






            ddlAssignTo.DataSource = dt;
            ddlAssignTo.DataTextField = "Title";
            ddlAssignTo.DataValueField = "TeamId";
            ddlAssignTo.DataBind();
            ddlAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));
        }

        private void LoadUnAssignData(string StatusId)
        {
            try
            {

                if (StatusId == "new")
                {
                    spnTitle.InnerText = "New Leads";
                    Repeater1.DataSource = userRepository.GetAllUnAssignLeads();
                    Repeater1.DataBind();
                }
                else if (StatusId == "total")
                {
                    spnTitle.InnerText = "Total Leads";

                    Repeater1.DataSource = userRepository.GetAllLeads();
                    Repeater1.DataBind();
                }
                else if(StatusId == "lost")
                {
                    spnTitle.InnerText = "Lost Leads";

                    Repeater1.DataSource = userRepository.GetAllLostLeads();
                    Repeater1.DataBind();
                }
                else if (StatusId == "success")
                {
                    spnTitle.InnerText = "Success Leads";

                    Repeater1.DataSource = userRepository.GetAllSuccessLeads();
                    Repeater1.DataBind();
                }
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnAssignClient_Click(object sender, EventArgs e)
        {
            try
            {
                int clientId = hdnClientId.Value.ToInt32();
                int assignTo = ddlAssignTo.SelectedValue.ToInt32();
                int userId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                if (assignTo <= 0)
                {
                    uc_msgAssignTo.ShowErrorMessage("Kindly Select A Valid Team Member For Assignment");
                    return;
                }
                userRepository.UpdateAssignTo(clientId, assignTo, userId);
                Notifications notifications = new Notifications();
                notifications.NotificationName = "Client Asssigned";
                notifications.NotificationType = "Client";
                notifications.ActivityBy = userId;
                notifications.ActivityOn = assignTo;
                notifications.ClientId = clientId;
                notifications.NotificationMessage = "New Lead ( #Client#  ) Assign to #ActivityOn# by #ActivityBy#";
                notificationDataAccessLayer.InsertNotification(notifications);
                uc_msgAssignTo.ShowSuccessfullMessage("Client Assign To Team Member SuccessFully");
                Thread.Sleep(2000);
                Response.Redirect("../../Portals/Clients/UnAssignLeads.aspx?data-id=new");




            }
            catch (Exception exp)
            {

                uc_msgAssignTo.ShowErrorMessage(exp.Message);
            }
        }
    }
}