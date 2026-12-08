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
using ExtensionMethods;

namespace CRM.Auth
{
    public partial class ConfirmOTP : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        EmailRepository emailRepository = new EmailRepository();
       

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["OTPCODE"].ToInt32() > 0)
                {

                }
                else
                {
                    Session.Clear();
                    Response.Redirect("~/Auth/Login.aspx");
                }
            }
        }


        protected void btnConfirmOTp_Click(object sender, EventArgs e)
        {
            try
            {
                int Code = txtOTPCode.Text.Trim().ToInt32();
              int  UserId = Session["ResetUser"].ToInt32();
               int  OtpCode = Session["OTPCODE"].ToInt32();
                
                if (Code == OtpCode) {

                    Session["OTPCODE"] = -1;
                    Response.Redirect("~/Auth/NewPassword.aspx");

                }
                else {
                    uc_msg.ShowErrorMessage("Invalid OTP Code. Kindly Provide a valid OTP code sended to Your Email");

                }



            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage( exp.Message);
            }
        }
    }
}