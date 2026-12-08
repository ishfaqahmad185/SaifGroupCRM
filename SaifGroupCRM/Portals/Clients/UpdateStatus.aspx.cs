using BLL;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Clients
{
    public partial class UpdateStatus : System.Web.UI.Page
    {
        UserRepository userRepository = new UserRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {
                    Request.Cookies["userInfo"]["UserName"] = reqCookies["UserName"].ToString();
                    Request.Cookies["userInfo"]["UserId"] = reqCookies["UserId"].ToString();
                    Request.Cookies["userInfo"]["IsSuperUser"] = reqCookies["IsSuperUser"].ToString();
                    Request.Cookies["userInfo"]["RoleId"] = reqCookies["RoleId"].ToString();
                }

                GetClientList();

            }
        }


        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {

                User user = new User();
                user.ClientFirstName = txtFirstName.Text;
                user.ClientLastName = txtLastName.Text;
                user.DisplayName = txtDisplayName.Text;
                user.ClientMail = txtEmail.Text;
                user.ClientContact = txtMobile.Text;
                user.WhatsappContact = txtWhatsapp.Text;
                user.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);


                userRepository.Insert(user);
                txtFirstName.Text = "";
                txtLastName.Text = "";
                txtDisplayName.Text = "";
                txtEmail.Text = "";
                txtMobile.Text = "";
                txtWhatsapp.Text = "";
                Uc_Msg2.ShowSuccessfullMessage("Client Added SuccessFully");
                GetClientList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);


            }
            catch (Exception exp)
            {
                Uc_Msg2.ShowErrorMessage(exp.Message);

            }



        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            //e.CommandArgument contains your id
            if (e.CommandName.ToLower() == "editclient")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                User user = userRepository.ClientGetById(id);
                txtUpdateFirstName.Text = user.ClientFirstName.ToString();
                txtUpdateLastName.Text = user.ClientLastName.ToString();
                txtUpdateDisplayName.Text = user.DisplayName.ToString();
                txtUpdateClientEmail.Text = user.ClientMail.ToString();
                txtUpdateClientContact.Text = user.ClientContact.ToString();
                txtUpdateWhatsappNumber.Text = user.WhatsappContact.ToString();
                hdnClientId.Value = user.ClientId.ToString();
                // ScriptManager.RegisterStartupScript(this,this.GetType(), "pop", "<script src='https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js'></script>< script src = 'http://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js' ></ script ><script>alert('hello');$('#update_lead').modal('show');</script> ", true);
                //  ScriptManager.RegisterStartupScript(this,this.GetType(), "pop", "<script src='https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js'></script>< script src = 'http://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js' ></ script ><script>alert('hello');$('#update_lead').modal('show');</script> ", true);
                // ScriptManager.RegisterClientScriptBlock(this,this.GetType(), "pop", "<script src='https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js'></script>< script src = 'http://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js' ></ script ><script>alert('hello');$('#update_lead').modal('show');</script> ", false);
                //  ScriptManager.RegisterClientScriptBlock(this,this.GetType(), "pop", "<script src='https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js'></script>< script src = 'http://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js' ></ script ><script>alert('hello');$('#update_lead').modal('show');</script> ", false);
                //  ClientScript.RegisterStartupScript(this.GetType(), "pop", "<script src='https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js'></script>< script src = 'http://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js' ></ script ><script>alert('hello');$('#update_lead').modal('show');</script> ", true);

                //ClientScript.RegisterStartupScript(this.GetType(), "Popup", "openModelPopup();", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openModal();", true);
                //ScriptManager.RegisterClientScriptBlock(this.GetType(), "Popup", "openModelPopup();", true);
            }
            else if (e.CommandName.ToLower() == "deleteclient")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                  
                    userRepository.Delete(id);
                    GetClientList();
                    uc_msg.ShowSuccessfullMessage("Client Delete Successfully");

                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }






            }

        }
        public void GetClientList()
        {
            Repeater1.DataSource = userRepository.ClientsGetAll();
            Repeater1.DataBind();
        }

        protected void txtUpdateFirstName_TextChanged(object sender, EventArgs e)
        {
            txtUpdateDisplayName.Text = txtUpdateFirstName.Text.Trim() + " " + txtUpdateLastName.Text.Trim();
        }

        protected void btnUpdateClient_Click(object sender, EventArgs e)
        {
            try
            {
                User usr = new User();
                usr.ClientId = hdnClientId.Value.ToInt32();
                usr.ClientFirstName = txtUpdateFirstName.Text.Trim();
                usr.ClientLastName = txtUpdateLastName.Text.Trim();
                usr.ClientMail = txtUpdateClientEmail.Text.Trim();
                usr.DisplayName = txtUpdateDisplayName.Text.Trim();

                usr.ClientContact = txtUpdateClientContact.Text.Trim();
                usr.WhatsappContact = txtUpdateWhatsappNumber.Text.Trim();
                usr.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                userRepository.UpdateClient(usr);
                uc_msgUpdate.ShowSuccessfullMessage("Client Updated SuccessFully");
                GetClientList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateModal();", true);


            }
            catch (Exception exp)
            {

                uc_msgUpdate.ShowErrorMessage(exp.Message);
            }

        }

        protected void txtFirstName_TextChanged(object sender, EventArgs e)
        {
            txtDisplayName.Text = txtFirstName.Text.Trim() + " " + txtLastName.Text.Trim();
        }
    }
}