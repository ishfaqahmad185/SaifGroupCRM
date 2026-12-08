using _Helper;
using BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;
using Newtonsoft.Json;
using OfficeOpenXml;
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

using SaifGroupCRM.Helper;

namespace CRM.Portals.Integrations
{
    public partial class WhatsappTemplate : System.Web.UI.Page
    {
        WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                if (whatsappSettings.IsConfigured)
                {
                    GetDataTable();
                }
                else
                {
                    Response.Redirect("WhatsAppConfiguration.aspx?isNotConfigured=true");
                }

              

            }


        }

        private async void GetDataTable()
        {
            try
            {
                WhatsappMessageTemplate whatsappMessageTemplate = new WhatsappMessageTemplate();
                WhatsappSettings whatsappSettings=whatsAppChatRepository.WhatsappConfigurationGet();


       
                        var response = await WhatsappHelper.GetWhatsappMessageTemplate();

                        if (response.IsSuccessStatusCode)
                        {

                            var data = response.Content.ReadAsStringAsync();

                            whatsappMessageTemplate = JsonConvert.DeserializeObject<WhatsappMessageTemplate>(data.Result);

                            rptWhatsappMessageTemplate.DataSource = whatsappMessageTemplate.data;
                            rptWhatsappMessageTemplate.DataBind();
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

        protected async void rptWhatsappMessageTemplate_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();
                ErrorModel error = new ErrorModel();
                if (e.CommandName.ToLower() == "deletetemplate")
                {
                    string id=e.CommandArgument.ToString();


                            var response = await WhatsappHelper.DeleteWhatsappMessageTemplate(id);

                            if (response.IsSuccessStatusCode)
                            {
                                uc_msg.ShowSuccessfullMessage("Template Deleted Successfully");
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

                      
                    GetDataTable();
                }
            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
    }
}