using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using bCrypt = BCrypt.Net.BCrypt;
using CRM.Model;
using BLL;
using _Helper;
using OtpNet;
using CRM.Models;
using System.Net.Mail;

namespace CRM.Auth
{
    public partial class ForgetPassword : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        EmailRepository emailRepository = new EmailRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
            }
        }

        protected void btnForgetPassword_Click(object sender, EventArgs e)
        {
            try
            {
                string Email = txtEmail.Text.Trim();
                Team team = new Team();



                team = teamRepository.ManageTeamGetByEmail(Email);
                if (team.TeamId > 0)
                {

                    EmailHelper emailHelper = new EmailHelper();
                    ForgetPasswordHelper forgetPassword = new ForgetPasswordHelper();
                    string secretkey = forgetPassword.GeneratePassword();
                    var bytes = Base32Encoding.ToBytes(secretkey);
                    var otp = new Totp(bytes);
                    var result = otp.ComputeTotp(DateTime.UtcNow);
                    EmailTemplate emailTemplate = emailRepository.GetEmailTemplateId(1);
                    string UserName = team.FirstName + " " + team.LastName;
                    string Message = emailTemplate.Subject;

                    Message = Message.Replace("#First Name#", UserName);
                    Message = Message.Replace("#Code#", result);
                    Status sts = emailHelper.SendEmailDirectly(emailTemplate.FromEmail, Email, UserName, "Password Reset Code", Message);
                    if (sts.Success)
                    {
                       Session["ResetUser"] = team.TeamId.ToString();
                        Session["OTPCODE"] = result;

                        Response.Redirect("~/Auth/ConfirmOTP.aspx");
                    }
                    else
                    {
                        uc_msg.ShowErrorMessage(sts.Message);
                    }

                }
                else
                {

                    uc_msg.ShowErrorMessage("Error Occured! " + "Invalid Account. The Account Provide does not contain in our records");
                }
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage("Error Occured! " + exp.Message);
            }
        }
    }
}