using _Helper;
using BLL;
using CRM.App_Code.BLL;
using CRM.Models;
using ExtensionMethods;
using Newtonsoft.Json;
using SaifGroupCRM.Helper;
using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Companies
{
    public partial class AddProjectFile : System.Web.UI.Page
    {
        ProjectFileRepository ProjectFileRepository = new ProjectFileRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        UserRepository userRepository = new UserRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                Page.Title = "Files";

                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                    Response.Redirect("~/Auth/Login.aspx");
                }

                LoadCompanies();
                GetProjectFileList();
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 5)
                {
                    addtask.Visible = false;
                }




            }


        }


        protected void btnSaveFile_Click(object sender, EventArgs e)
        {
            try
            {
                ProjectFile projectFile = new ProjectFile();
                string imgfile = "";
                string FolderUlr = "~/UploadFiles/ProjectFiles/" + ddlProjectId.SelectedValue + "/" + DateTime.Now.ToString("MMM-YYYY") + "/";


                if (!Directory.Exists(Server.MapPath(FolderUlr)))
                {
                    Directory.CreateDirectory(Server.MapPath(FolderUlr));
                }

                string UniqueFileName = Guid.NewGuid() + "-" + Path.GetFileName(upProjectFileData.PostedFile.FileName);
                string completePath = Server.MapPath(FolderUlr) + UniqueFileName;

                upProjectFileData.SaveAs(completePath);


                //projectFile.FileName = ProjectFile.FileName;
                projectFile.ProjectId = Convert.ToInt32(ddlProjectId.SelectedValue);
                projectFile.FileURL = FolderUlr + UniqueFileName;
                projectFile.FileName = upProjectFileData.PostedFile.FileName;
                projectFile.FileType = ddlFileType.SelectedValue;
                projectFile.UniqueName = UniqueFileName;
                projectFile.Description = txtProjectDescription.Text;
                //projectFile.CompanyPhone = txtCompanyPhone.Text;

                projectFile.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);


                ProjectFileRepository.Insert(projectFile);
                txtProjectDescription.Text = "";

                Uc_Msg2.ShowSuccessfullMessage("Project File Added SuccessFully");
                GetProjectFileList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);




            }


            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }


        }
        public void GetProjectFileList()
        {
            Page.Title = "Files";
            int id = ddlProjectIdName.SelectedValue.ToInt32();
            RepeaterProjectFile.DataSource = ProjectFileRepository.ProjectFileGetAll(id);
            RepeaterProjectFile.DataBind();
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
        protected void RepeaterProjectFile_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "delprojectfile")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    ProjectFileRepository.DeleteProjectFile(id, UserId);

                    GetProjectFileList();
                    uc_msg.ShowSuccessfullMessage("ProjectFile Delete Successfull");

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
            else if (e.CommandName.ToLower() == "shareprojectfile")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    LoadTeamMember();
                    ProjectFile projectFile = ProjectFileRepository.ProjectFileGetById(id);
                    txtProjectName.Text = projectFile.CompanyName;
                    txtshareFileName.Text = projectFile.FileName;
                    hdnProjectFileId.Value = projectFile.ProjectFileId.ToString();
                    hdnProjectFileUrl.Value = projectFile.ProjectURL.ToString() + projectFile.FileURL.Replace("~/", "");
                    txtsharefileType.Text = projectFile.FileType.ToString();
                    GetProjectFileList();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "UpdateModal();", true);

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
            }
        }

        private void LoadTeamMember()
        {
            try
            {

                DataTable dt = new DataTable();
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32() == 1 || Request.Cookies["userInfo"]["IsSuperUser"].ToBool() == true)
                {
                    dt = userRepository.ClientsDDLGetByTeamId(-1);

                }
                else
                {
                    int userid = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    dt = userRepository.ClientsDDLGetByTeamId(userid);

                }







                ddlUpdateAssignTo.DataSource = dt;
                ddlUpdateAssignTo.DataTextField = "DisplayName";
                ddlUpdateAssignTo.DataValueField = "clientId";
                ddlUpdateAssignTo.DataBind();
                ddlUpdateAssignTo.Items.Insert(0, new ListItem("-Select-", "-1"));
            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
            }
        }



        protected async void btnShareFile_Click(object sender, EventArgs e)
        {
            try
            {
                if (ddlUpdateAssignTo.SelectedValue.ToInt32() <= 0)
                {
                    uc_msgShare.ShowErrorMessage("Kindly Select One Client");
                    return;
                }

                int clientId = ddlUpdateAssignTo.SelectedValue.ToInt32();
                string contactNo = userRepository.ClientGetById(clientId).WhatsappContact.ToString();
                string fileType = txtsharefileType.Text;
                string fileUrl = hdnProjectFileUrl.Value.ToString();

                WhatsappHelper whatsappHelper = new WhatsappHelper();

                var response = await whatsappHelper.SendWhatsappMediaFile(contactNo, fileType, fileUrl);

                if (response.StatusCode.ToInt32() == 200)
                {
                    uc_msg.ShowSuccessfullMessage("Template Send Successfully");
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


                }

            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);


            }



        }


    }
}