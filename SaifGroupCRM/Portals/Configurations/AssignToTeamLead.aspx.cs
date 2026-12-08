using BLL;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Configurations
{
    public partial class AssignToTeamLead : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                Page.Title = "Team";
            HttpCookie reqCookies = Request.Cookies["userInfo"];
            if (reqCookies != null)
            {

            }
            else
            {
               Response.Redirect("~/Auth/Login.aspx");
            }
        }
    }
}