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
    public partial class Whatsapp : System.Web.UI.Page
    {
        WhatsAppChatRepository whatsAppChatRepository = new WhatsAppChatRepository();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                WhatsappSettings whatsappSettings = whatsAppChatRepository.WhatsappConfigurationGet();

                if (whatsappSettings.IsConfigured)
                {
                    GetTemplateDDl();

                    divRowLeads.Visible = true;
                    divColdCalling.Visible = false;
                    divRowExcel.Visible = false;
                }
                else
                {
                    Response.Redirect("WhatsAppConfiguration.aspx?isNotConfigured=true");
                }


            }


        }

        protected async void btn_sendBulkMessage_Click(object sender, EventArgs e)
        {
            try
            {
                string templateId = "";


                DataTable dataTable = new DataTable();
                int countType = Convert.ToInt32(rdoSelectType.SelectedValue);
                if (countType == 1)
                {
                    if (ddlTemplate1.SelectedValue == "-1")
                    {
                        uc_msg.ShowErrorMessage("Kindly Select Atleast one template");
                        return;
                    }
                    else
                    {
                        templateId = ddlTemplate1.SelectedValue.ToString();
                    }
                    dataTable = whatsAppChatRepository.GetAllLeadWhatsappNo(1);
                }
                else if (countType == 2)
                {
                    if (ddlTemplate2.SelectedValue == "-1")
                    {
                        uc_msg.ShowErrorMessage("Kindly Select Atleast one template");
                        return;
                    }
                    else
                    {
                        templateId = ddlTemplate2.SelectedValue.ToString();
                    }
                    dataTable = whatsAppChatRepository.GetAllLeadWhatsappNo(2);

                }

                WhatsappHelper whatsappHelper = new WhatsappHelper();

                if (dataTable != null || dataTable.Rows.Count == 0)
                {

                    HttpResponseMessage response = new HttpResponseMessage();

                    foreach (DataRow dataRow in dataTable.Rows)
                    {
                        string whatsappName = dataRow["DisplayName"].ToString();
                        string WhatsappNo = GenericHelper.ConvertPhoneNo(dataRow["WhatappContact"].ToString()).Trim();
                        response = await whatsappHelper.SendWhatsapptemplate(templateId, whatsappName, WhatsappNo);
                    }

                    if (response.StatusCode.ToInt32() == 200)
                    {
                        uc_msg.ShowSuccessfullMessage("Template Send Successfully");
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


                    }
                }






            }
            catch (Exception)
            {

                throw;
            }
        }

        protected void rdoSelectType_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                int countType = Convert.ToInt32(rdoSelectType.SelectedValue);
                if (countType == 1)
                {
                    divRowLeads.Visible = true;
                    divColdCalling.Visible = false;
                    divRowExcel.Visible = false;

                }
                else if (countType == 2)
                {
                    divRowLeads.Visible = false;
                    divColdCalling.Visible = true;
                    divRowExcel.Visible = false;
                }
                else
                {
                    divRowLeads.Visible = false;
                    divColdCalling.Visible = false;
                    divRowExcel.Visible = true;
                }
            }
            catch (Exception)
            {

                throw;
            }
        }

        protected async void btnExcel_ClickAsync(object sender, EventArgs e)
        {
            try
            {
                string templateId = "";
                if (ddlTemplate3.SelectedValue == "-1")
                {
                    uc_msg.ShowErrorMessage("Kindly Select Atleast one template");
                    return;
                }
                else
                {
                    templateId = ddlTemplate3.SelectedValue.ToString();
                }
                string whatsappName = "";
                string WhatsappNo = "";
                int count = 0;
                WhatsappHelper whatsappHelper = new WhatsappHelper();
                HttpResponseMessage response = new HttpResponseMessage();
                if (uploadFile.HasFile && Path.GetExtension(uploadFile.FileName) == ".xlsx")
                {
                    ExcelPackage.LicenseContext = LicenseContext.Commercial;
                    using (var excel = new ExcelPackage(uploadFile.PostedFile.InputStream))
                    {
                        var tbl = new DataTable();
                        var ws = excel.Workbook.Worksheets.First();
                        var hasHeader = true;  // adjust accordingly
                                               // add DataColumns to DataTable
                        foreach (var firstRowCell in ws.Cells[1, 1, 1, ws.Dimension.End.Column])
                            tbl.Columns.Add(hasHeader ? firstRowCell.Text
                                : String.Format("Column {0}", firstRowCell.Start.Column));

                        // add DataRows to DataTable
                        int startRow = hasHeader ? 2 : 1;
                        for (int rowNum = startRow; rowNum <= ws.Dimension.End.Row; rowNum++)
                        {
                          

                            var wsRow = ws.Cells[rowNum, 1, rowNum, ws.Dimension.End.Column];
                            DataRow row = tbl.NewRow();
                            foreach (var cell in wsRow)
                            {
                                if (count == 0)
                                {
                                    whatsappName = cell.Text.ToString();
                                    count = 1;
                                }
                                else if (count == 1)
                                {
                                    WhatsappNo = GenericHelper.ConvertPhoneNo(cell.Text.ToString()).Trim();
                                    count = 0;
                                }

                            }
                         
                                     response = await whatsappHelper.SendWhatsapptemplate(templateId, whatsappName, WhatsappNo);

                                   

                                

                        }

                    }
                    if (response.StatusCode.ToInt32() == 200)
                    {

                        uc_msg.ShowSuccessfullMessage("Template Send Successfully");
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


                    }


                }
                else
                {

                }

            }
            catch (Exception exp)
            {

                throw;
            }
        }

        private void GetTemplateDDl()
        {
            DataTable dt = new DataTable();
            dt = whatsAppChatRepository.GetWhatsappTemplateDDL();
            ddlTemplate1.DataSource = dt;
            ddlTemplate1.DataTextField = "WhatsappTemplateName";
            ddlTemplate1.DataValueField = "WhatsappTemplateId";
            ddlTemplate1.DataBind();
            ddlTemplate1.Items.Insert(0, new ListItem("-Select-", "-1"));

            ddlTemplate2.DataSource = dt;
            ddlTemplate2.DataTextField = "WhatsappTemplateName";
            ddlTemplate2.DataValueField = "WhatsappTemplateId";
            ddlTemplate2.DataBind();
            ddlTemplate2.Items.Insert(0, new ListItem("-Select-", "-1"));

            ddlTemplate3.DataSource = dt;
            ddlTemplate3.DataTextField = "WhatsappTemplateName";
            ddlTemplate3.DataValueField = "WhatsappTemplateId";
            ddlTemplate3.DataBind();
            ddlTemplate3.Items.Insert(0, new ListItem("-Select-", "-1"));
        }



    }
}