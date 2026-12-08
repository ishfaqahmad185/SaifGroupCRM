using BLL;
using CRM.App_Code.BLL;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Statuses
{
    public partial class Statuses : System.Web.UI.Page
    {
        StatusesRepository statusesRepository = new StatusesRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "Statuses";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                GetStatusesList();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                ConfigStatuses statuses = new ConfigStatuses();
                statuses.StatusName = txtStatusName.Text;
                statuses.StatusDescriptions = txtStatusDescriptions.Text;
                statuses.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                statusesRepository.Insert(statuses);

                txtStatusName.Text = "";
                txtStatusDescriptions.Text = "";

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);


            }
            catch (Exception exp)
            {


            }

        }
        
        protected void RepeaterStatuses_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "deletestatus")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    statusesRepository.Delete(id, UserId);

                    GetStatusesList();
                    uc_msg.ShowSuccessfullMessage("FollowUp Delete Successfull");
                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }

                uc_msg.ShowSuccessfullMessage("Follow Ups Deleted Successfully");

            }
           
        }
        public void GetStatusesList()
        {
            Page.Title = "Statuses";
            ConfigStatuses statuses = new ConfigStatuses();
            RepeaterStatuses.DataSource = statusesRepository.StatusGetAll();
            RepeaterStatuses.DataBind();
        }
    }
}