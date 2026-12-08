using BLL;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Integrations
{
    public partial class LinkFbPage : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        FacebookIntegrationRepository facebookIntegrationRepository = new FacebookIntegrationRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCompanies();
                LoadFacebookPag();
                LoadLinkProjects();
            }
        }

        private void LoadCompanies()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.ProjectGetAllUnLinkDDL();
              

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
        
        private void LoadFacebookPag()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.FacebookPageGetAllUnLinkDDL();
              

                ddlFacebookPageId.DataSource = dt;
                ddlFacebookPageId.DataTextField = "FacebookPageName";
                ddlFacebookPageId.DataValueField = "FacebookPageId";
                ddlFacebookPageId.DataBind();
                ddlFacebookPageId.Items.Insert(0, new ListItem("-Select-", "-1"));


            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
            }


        }

        private void LoadLinkProjects() {
            try
            {
                DataTable dt = new DataTable();
                dt = facebookIntegrationRepository.GetAllLinkProject();
                linkProjectToFB.DataSource = dt;
                linkProjectToFB.DataBind();
            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
            }



        }

        protected void btnLinkToFB_Click(object sender, EventArgs e)
        {
            try
            {
                 if(Convert.ToInt32(ddlProjectIdName.SelectedValue) <= 0)
                {
                    uc_msg.ShowErrorMessage("Kindly Select Project");
                    return;
                }
                if (ddlFacebookPageId.SelectedIndex <= 0)
                {
                    uc_msg.ShowErrorMessage("Kindly Select Facebook page");
                    return;
                }
                int projectId=Convert.ToInt32(ddlProjectIdName.SelectedValue);
                string facebookPageId=ddlFacebookPageId.SelectedValue.ToString();
                int userId= Request.Cookies["userInfo"]["UserId"].ToInt32();

                bool check = facebookIntegrationRepository.FbPageLinkToProjectsInsert(projectId, facebookPageId, userId);
                if (check)
                {
                    uc_msg.ShowSuccessfullMessage("Linked Successfully");
                    LoadLinkProjects();
                    LoadCompanies();
                    LoadFacebookPag();
                    ddlProjectIdName.SelectedIndex = 0;
                    ddlFacebookPageId.SelectedIndex=0;
                }

            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void linkProjectToFB_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                if (e.CommandName.ToLower() == "deletelinkproject")
                {
                    int id= Convert.ToInt32(e.CommandArgument.ToString());

                    bool check = facebookIntegrationRepository.FbPageLinkToProjectsDelete(id);
                    if (check)
                    {
                        uc_msg.ShowSuccessfullMessage("Deleted Successfully");
                        LoadLinkProjects();
                        LoadCompanies();
                        LoadFacebookPag();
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