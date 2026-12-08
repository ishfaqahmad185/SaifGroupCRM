using _Helper;
using BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using Newtonsoft.Json;
using OfficeOpenXml;
using SaifGroupCRM.Helper;
using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading;
using System.Web;
using System.Web.Script.Services;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace CRM.Portals.Integrations
{
    public partial class WhatsappSingle : System.Web.UI.Page
    {
        WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                if (whatsappSettings.IsConfigured)
                {

                    txtPhoneNo.Text = String.Empty;
                    txtMessage.Text = String.Empty;
               
                }
                else
                {
                    Response.Redirect("WhatsAppConfiguration.aspx?isNotConfigured=true");
                }

               
            }


        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            try
            {
                txtPhoneNo.Text = String.Empty;
                txtMessage.Text = String.Empty;
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected async void btnSendMessage_Click(object sender, EventArgs e)
        {
            try
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();
                string WhatsappNo = GenericHelper.ConvertPhoneNo(txtPhoneNo.Text.Trim());

                string messageData = txtMessage.Text.ToString();
                var response = await WhatsappHelper.SendWhatsappMessage(WhatsappNo,messageData);
             
                       

                        if (response.StatusCode.ToInt32() == 200)
                        {
                            txtPhoneNo.Text = string.Empty;
                            txtMessage.Text = string.Empty;
                            uc_msg.ShowSuccessfullMessage("Message Send Successfully");
                        }
                        else
                        {
                            ErrorModel errorModel = new ErrorModel();

                            var data = response.Content.ReadAsStringAsync().Result;
                            errorModel = JsonConvert.DeserializeObject<ErrorModel>(data);
                            if (errorModel.error.error_user_msg != null)
                            {
                                uc_msg.ShowErrorMessage(errorModel.error.error_user_msg);
                            }
                            else
                            {
                                uc_msg.ShowErrorMessage(errorModel.error.message);
                            }
                            return;

                        }
                    

                  
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
    }
}