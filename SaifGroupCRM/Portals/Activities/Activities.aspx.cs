using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using CRM.Models;
using BLL;

namespace CRM.Portals.Activities
{
    public partial class Activities : System.Web.UI.Page
    {
        ActivitylogRepository ActivitylogRepository = new ActivitylogRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Title = "Activities";
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                GetActivityList();
            }
        }

        public void GetActivityList()
        {
            Repeater1.DataSource = ActivitylogRepository.ActivityGetAll();
            Repeater1.DataBind();
        }
    }
}