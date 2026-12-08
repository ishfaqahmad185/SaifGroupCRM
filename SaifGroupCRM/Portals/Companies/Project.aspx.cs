using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CRM.App_Code.BLL;
using CRM.Models;
using ExtensionMethods;


namespace CRM.Portals.Companies
{
    public partial class Companies : System.Web.UI.Page
    {
        CompaniesRepository companiesRepository = new CompaniesRepository();
        
        protected void Page_Load(object sender, EventArgs e)
        {
            HttpCookie reqCookies = Request.Cookies["userInfo"];
            if (reqCookies != null)
            {

            }
            else
            {
               Response.Redirect("~/Auth/Login.aspx");
            }

            Page.Title = "Project";
            if (!IsPostBack)
            {

                GetCompaniesList();
            }


            
           
        }
        protected void Repeater2_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "editcompany")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Company company = companiesRepository.CompaniesGetById(id);
                txtUpdateCompanyName.Text = company.CompanyName.ToString();
                txtUpdateCompanyTitle.Text = company.CompanyTitle.ToString();
                txtUpdateCompanyPhone.Text = company.CompanyPhone.ToString();
                txtUpdateCompanyWebsite.Text = company.CompanyWebsite.ToString();
                txtUpdateCompanyLinkedIn.Text = company.CompanyLinkedin.ToString();
                txtUpdateCompanyFacebook.Text = company.CompanyFacebook.ToString();
                txtUpdateCompanyTwitter.Text = company.CompanyTwitter.ToString();
                txtUpdateCompanyEmail.Text = company.CompanyEmail.ToString();
                txtUpdateCompanyAddress.Text = company.CompanyAddress.ToString();
                txtUpdateCompanyJoiningDate.Text = company.CompanyJoiningDate.ToString("dd/MM/yyyy");
                txtUpdateCompanyDescription.Text = company.CompanyDescription.ToString();
                hdnCompanyId.Value = company.CompanyId.ToString();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateModal();", true);

            }
            else if (e.CommandName.ToLower() == "deletecompany")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    Company company = companiesRepository.CompaniesGetById(id);
                    companiesRepository.Delete(company);
                    GetCompaniesList();
                    uc_msg.ShowSuccessfullMessage("Project Delete Successfully");

                }
                catch (Exception exp)
                {

                    Uc_Msg2.ShowErrorMessage(exp.Message);
                }

            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {


                Company company = new Company();
                company.CompanyName = txtCompanyName.Text;
                company.CompanyTitle = txtCompanyTitle.Text;
                company.CompanyPhone = txtCompanyPhone.Text;
                company.CompanyWebsite = txtCompanyWebsite.Text;
                company.CompanyLinkedin = txtCompanyLinkdin.Text;
                company.CompanyFacebook = txtCompanyFacebook.Text;
                company.CompanyTwitter = txtCompanyTwitter.Text;
                company.CompanyEmail = txtCompanyEmail.Text;
                company.CompanyAddress = txtCompanyAddress.Text;
                if (string.IsNullOrEmpty(txtJoiningDate.Text.Trim()))
                {

                    company.CompanyJoiningDate = DateTime.Now;
                }
                else
                {
                    company.CompanyJoiningDate = DateTime.ParseExact(txtJoiningDate.Text, "dd/MM/yyyy", null);

                }
                company.CompanyDescription = txtCompanyDescription.Text;
                company.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);


                companiesRepository.Insert(company);
                txtCompanyName.Text = "";
                txtCompanyTitle.Text = "";
                txtCompanyPhone.Text = "";
                txtCompanyWebsite.Text = "";
                txtCompanyLinkdin.Text = "";
                txtCompanyFacebook.Text = "";
                txtCompanyTwitter.Text = "";
                txtCompanyEmail.Text = "";
                txtCompanyAddress.Text = "";
                txtCompanyDescription.Text = "";
                txtJoiningDate.Text = "";
                Uc_Msg2.ShowSuccessfullMessage("Project Added SuccessFully");
                GetCompaniesList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);
                
                

            }


            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }


        }
        public void GetCompaniesList()
        {
            Page.Title = "Project";

            Repeater2.DataSource = companiesRepository.CompaniesGetAll();
            Repeater2.DataBind();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            try
            {
                Company company = new Company();
                company.CompanyId = hdnCompanyId.Value.ToInt32();
                company.CompanyName = txtUpdateCompanyName.Text.Trim();
                company.CompanyTitle = txtUpdateCompanyTitle.Text.Trim();
                company.CompanyPhone = txtUpdateCompanyPhone.Text.Trim();
                company.CompanyWebsite = txtUpdateCompanyWebsite.Text.Trim();

                company.CompanyLinkedin = txtUpdateCompanyLinkedIn.Text.Trim();
                company.CompanyFacebook = txtUpdateCompanyFacebook.Text.Trim();
                company.CompanyTwitter = txtUpdateCompanyTwitter.Text.Trim();
                company.CompanyEmail = txtUpdateCompanyEmail.Text.Trim();
                company.CompanyAddress = txtUpdateCompanyAddress.Text.Trim();
                company.CompanyDescription = txtUpdateCompanyDescription.Text.Trim();
                company.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                companiesRepository.UpdateCompany(company);
                uc_msgUpdateStatus.ShowSuccessfullMessage("Project Updated SuccessFully");
                GetCompaniesList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }
        }
    }
}