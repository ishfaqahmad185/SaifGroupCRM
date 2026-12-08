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

namespace CRM.Auth
{
    public partial class Login : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null) {
                    if (Request.Browser["IsMobileDevice"] == "true")
                    {
                        Response.Redirect("~/Portals/Clients/Clients.aspx");
                    }
                    else
                    {
                        Response.Redirect("~/Portals/Dashboard/Dashboard.aspx");
                    }
                }
                else
                {

                }
              


            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            try
            {
                Team team = new Team();
                Status sts = new Status();
                string Email = txtEmail.Text.Trim();
                string Password = txtPassword.Text.Trim();
                team = teamRepository.ManageTeamGetByEmail(Email);
                if (team.TeamId > 0) {
                    sts = Hashing.ValidatePassword(Password, team.Password);
                    if (sts.Success)
                    {
                        

                        HttpCookie userInfo = new HttpCookie("userInfo");
                        userInfo["UserName"] = team.FirstName.ToString() + " " + team.LastName.ToString();
                        userInfo["RoleId"] = team.RoleId.ToString();
                        userInfo["UserId"] = team.TeamId.ToString();
                        userInfo["IsSuperUser"] = team.IsSuperUser.ToString();
                        userInfo.Expires.AddDays(30);
                        Response.Cookies.Add(userInfo);
                        if (Request.Browser["IsMobileDevice"] == "true")
                        {
                            Response.Redirect("~/Portals/Clients/Clients.aspx");
                        }
                        else
                        {
                            Response.Redirect("~/Portals/Dashboard/Dashboard.aspx");
                        }

                    }
                    else
                    {
                        uc_msg.ShowErrorMessage("Invalid User Password");
                    }
                }
                else
                {
                    uc_msg.ShowErrorMessage("Invalid User Email");
                }
                

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage("Error Occured! " + exp.Message);
            }
        }
    }
}