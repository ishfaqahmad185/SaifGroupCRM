using BLL;
using CRM.Models;
using Newtonsoft.Json;
using SaifGroupCRM.Helper;
using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SaifGroupCRM.Portals.Integrations
{
    public partial class CreateWhatsappTemplate : System.Web.UI.Page
    {
        WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
        ProjectFileRepository projectFileRepository = new ProjectFileRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCompanies();
                divButtonCallToAction.Visible = false;

            }
        }

        protected void ddlSelectHeader_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlSelectHeader.SelectedValue == "None")
                {
                    DivHeaderText.Visible = false;
                    DivHeaderMedia.Visible = false;

                }
                else if (ddlSelectHeader.SelectedValue == "Text")
                {
                    DivHeaderText.Visible = true;
                    DivHeaderMedia.Visible = false;

                }
                else if (ddlSelectHeader.SelectedValue == "Media")
                {
                    DivHeaderText.Visible = false;
                    DivHeaderMedia.Visible = true;
                    GetProjectFileList();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "OpenShareAllFile();", true);
                }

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
                GetProjectFileList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "OpenShareAllFile();", true);
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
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

        private void GetProjectFileList()
        {
            int id = Convert.ToInt32(ddlProjectIdName.SelectedValue);
            string MediaType = rdoSelectType.SelectedValue.ToString();
            if (MediaType == "DOCUMENT")
            {
                MediaType = "File (Pdf) or Word";
            }
            RepeaterProjectFile.DataSource = projectFileRepository.ProjectFileGetAllByType(id, MediaType);
            RepeaterProjectFile.DataBind();
        }

        protected void RepeaterProjectFile_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "shareprojectfile")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument.ToString());
                    ProjectFileRepository projectFileRepository = new ProjectFileRepository();
                    ProjectFile projectFile = projectFileRepository.ProjectFileGetById(id);
                    string fileUrl = projectFile.ProjectURL.ToString() + projectFile.FileURL.Replace("~/", "");
                    hdnFileUrl.Value = fileUrl;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "ClosedShareAllFile('" + fileUrl + "');", true);

                }
                catch (Exception exp)
                {

                    ShareFileMessage.ShowErrorMessage(exp.Message);
                }

            }
        }

        protected void ddlButtonFooter_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                if (ddlButtonFooter.SelectedValue == "None")
                {
                    divButtonCallToAction.Visible = false;

                }
                else if (ddlButtonFooter.SelectedValue == "Call To Action")
                {
                    divButtonCallToAction.Visible = true;

                }

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected async void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                CreateWhatsappTemplateModel model = new CreateWhatsappTemplateModel();
                WhatsappHelper whatsappHelper = new WhatsappHelper();
                string templateName = txtTemplateName.ToString().Trim().ToLower().Replace(" ", "_");

                model.HeaderType = ddlSelectHeader.SelectedValue;
                model.HeaderText = $"\"text\": \"{ txtHeaderText.Text}\"";
                model.MediaType = rdoSelectType.SelectedValue.ToString();
                model.MediaURL = hdnFileUrl.Value.ToString();
                model.TemplateName = templateName;
                model.Language = ddlLanguage.SelectedValue.ToString();
                model.Category = ddlCategory.SelectedValue.ToString();
                model.Category = ddlCategory.SelectedValue.ToString();
                model.BodyText = txtBodyText.ToString();
                model.FooterText = txtFootertext.ToString();
                model.FooterButtonText = txtButtontext.ToString();
                model.FooterButtonURL = txtPhoneNo_Url.ToString();

                var response = await whatsappHelper.CreateWhatsappTemplate(model);

                if (response.IsSuccessStatusCode)
                {
                    var data = response.Content.ReadAsStringAsync().Result;
                    SuccessResponse successResponse = JsonConvert.DeserializeObject<SuccessResponse>(data);
                    model.TemplateId = successResponse.id;
                        InsertTemplateDate(model);
                    uc_msg.ShowSuccessfullMessage("template Created Successfully");
                    Response.Redirect("WhatsappTemplate.aspx");
                }

                else
                {
                    ErrorModel errorModel = new ErrorModel();

                    var data = response.Content.ReadAsStringAsync().Result;
                    errorModel = JsonConvert.DeserializeObject<ErrorModel>(data);
                    if (errorModel.error.error_user_msg != null)
                    {
                        uc_msg.ShowErrorMessage(errorModel.error.error_user_msg);
                    }
                    else
                    {
                        uc_msg.ShowErrorMessage(errorModel.error.message);
                    }
                    return;

                }

            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
            }
        }


        private void InsertTemplateDate(CreateWhatsappTemplateModel model)
        {
            WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();
            WhatsappTemplate whatsappTemplate = new WhatsappTemplate();
            whatsappTemplate.WhatsappTemplateId = model.TemplateId;
            whatsappTemplate.WhatsappTemplateName = model.TemplateName;
            whatsappTemplate.MediaUrl = model.MediaURL;
          
            if (ddlSelectHeader.SelectedValue == "Text")
            {
                whatsappTemplate.FileType = "TEXT";
            }
            else if (ddlSelectHeader.SelectedValue == "None")
            {
                whatsappTemplate.FileType = "NONE";
            }
            else
            {
                whatsappTemplate.FileType = model.MediaType;
            }

            whatsappTemplate.Language = model.Language;
            whatsappTemplate.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
            whatsAppChatRepository.InsertWhatsapptemplate(whatsappTemplate);
        }


    }
}