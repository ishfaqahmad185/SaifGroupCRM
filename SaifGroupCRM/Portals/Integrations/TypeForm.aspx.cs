using _Helper;
using BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace CRM.Portals.Integrations
{
    public partial class TypeForm : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                string domainName = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority);

                txtWebhookUrl.Text = domainName+ "/api/TypoForm?licensecode=1J85JEtSfrDDj0WSl&formtype=typeform";
                

            }


        }

       
    }
}