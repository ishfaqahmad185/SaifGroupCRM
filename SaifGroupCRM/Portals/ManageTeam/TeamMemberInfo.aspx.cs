using _Helper;
using BLL;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.ManageTeam
{
    public partial class TeamMemberInfo : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int RoleId = ForgetPasswordHelper.DecodeDataFrom64(Request.QueryString["data-id"].ToString()).ToInt32();
                LoadData(RoleId);
            }
        }

        private void LoadData(int RoleId)
        {
            try
            {
                RepeaterTeamMemberInfo.DataSource=teamRepository.ManageTeamGetAll(RoleId);
                RepeaterTeamMemberInfo.DataBind();
            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);
                throw;
            }
        }

        protected void RepeaterTeamMemberInfo_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = e.CommandArgument.ToInt32();
            if(e.CommandName.ToLower()== "clientdetail")
            {
                string user = ForgetPasswordHelper.EncodeDataToBase64(userId.ToString());

                Response.Redirect("~/Portals/Clients/Clients.aspx?teammember=" + user);
            }

        }
    }
}