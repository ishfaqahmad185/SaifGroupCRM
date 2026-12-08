using BLL;
using CRM.App_Code.BLL;
using CRM.Models;
using CRM.App_Code.BLL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using ExtensionMethods;
using System.Data;

namespace CRM.Portals.Configurations
{
    public partial class CCMCSettings : System.Web.UI.Page
    {
        CCMCSettingsRepository cCMCSettingsRepository = new CCMCSettingsRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "CCMCSettings";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }
                GetCCMCSettingsList();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                CCMCSettingsModel cCMCSettings = new CCMCSettingsModel();
                cCMCSettings.Calls = Convert.ToInt32(txtCalls.Text);
                cCMCSettings.ClientRegistrations = Convert.ToInt32(txtClientRegistrations.Text);
                cCMCSettings.Meating = Convert.ToInt32(txtMeating.Text);

                cCMCSettings.Conversions = Convert.ToInt32(txtConversions.Text);
                cCMCSettings.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                cCMCSettingsRepository.Insert(cCMCSettings);

                

                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);


            }
            catch (Exception exp)
            {


            }

        }


        protected void RepeaterCCMCSettings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            //e.CommandArgument contains your id
            if (e.CommandName.ToLower() == "editccmcsettings")
            {
             
                try
                {

                    int id = Convert.ToInt32(e.CommandArgument);
                    CCMCSettingsModel cMCSettingsModel = cCMCSettingsRepository.CCMCSettingsGetById(id);
                    txtUpdateCalls.Text = cMCSettingsModel.Calls.ToString();
                    txtUpdateClientRegistrations.Text = cMCSettingsModel.ClientRegistrations.ToString();
                    txtUpdateMeating.Text = cMCSettingsModel.Meating.ToString();
                    txtUpdateConversions.Text = cMCSettingsModel.Conversions.ToString();


                    hdnUpdateCCMCSettingsId.Value = cMCSettingsModel.CCMCSettingsId.ToString();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openModalld();", true);


                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }



            }
            
           

        }
        protected void btnUpdateCCMCSettings_Click(object sender, EventArgs e) {
            try
            {


                CCMCSettingsModel cCMCSettings = new CCMCSettingsModel();
                cCMCSettings.CCMCSettingsId = hdnUpdateCCMCSettingsId.Value.ToInt32();

                cCMCSettings.Calls = Convert.ToInt32(txtUpdateCalls.Text);
    

                cCMCSettings.ClientRegistrations = Convert.ToInt32(txtUpdateClientRegistrations.Text);
                cCMCSettings.Meating = Convert.ToInt32(txtUpdateMeating.Text);

                cCMCSettings.Conversions = Convert.ToInt32(txtUpdateConversions.Text);
                cCMCSettings.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                cCMCSettingsRepository.UpdateCCMCSettings(cCMCSettings);


                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateStatusModal();", true);


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
        public void GetCCMCSettingsList()
        {
            Page.Title = "CCMCSettings";
            ConfigStatuses statuses = new ConfigStatuses();
            DataTable dt = cCMCSettingsRepository.CCMCSettingsGetAll();
            if (dt.Rows.Count > 0)
            {
                liAddButton.Visible = false;
            }
            RepeaterCCMCSettings.DataSource = dt;
            RepeaterCCMCSettings.DataBind();
        }
    }

}