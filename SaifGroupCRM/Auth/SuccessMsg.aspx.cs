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
    public partial class SuccessMsg : System.Web.UI.Page
    {
      
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
            }
        }

      
    }
}