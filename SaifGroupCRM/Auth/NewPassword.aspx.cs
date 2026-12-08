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
using ExtensionMethods;

namespace CRM.Auth
{
    public partial class NewPassword : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

            }
        }

        protected void btnNewPassword_Click(object sender, EventArgs e)
        {
            try
            {
                int UserId = Session["ResetUser"].ToInt32();
                string Password = Hashing.HashPassword(TxtPassword.Text.Trim());

                bool check = teamRepository.UpdateTeamPassword(UserId, Password);
                Session.Clear();
                Session["ResetUser"] = "0";
                Response.Redirect("~/Auth/SuccessMsg.aspx");


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }
    }
}