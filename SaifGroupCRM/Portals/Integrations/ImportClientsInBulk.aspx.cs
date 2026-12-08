using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Configuration;
using BLL;
using System.Data.OleDb;
using ExtensionMethods;
using System.Drawing;
using CRM.Models;



namespace CRM.Portals.Integrations
{
    public partial class ImportClientsInBulk : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();

       
        ColdCallingRepository coldCallingRepository = new ColdCallingRepository();
        UserRepository userRepository=new UserRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Page.IsPostBack)
            {
                Page.Title = "Import Bulk Clients";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {
                    
                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }

                divColdCallingGrid.Visible = false;

                string domainName = HttpContext.Current.Request.Url.GetLeftPart(UriPartial.Authority);

                lnkDownloadFile.HRef = domainName + "/assets/SimpleExcelFile/ClientsSimpleFiles.csv";



            }
           

        }


       


        protected void btnfileUpload_Click(object sender, EventArgs e)
        {
            try
            {
            
                DataTable tbl = grvColdCalling.DataSource as DataTable;
                
               // Se convierte el DataSource 
             


                foreach (GridViewRow item in grvColdCalling.Rows)
                {
                    if (item.Cells[9].Text.Trim() == "" || item.Cells[9].Text.Trim() == "&nbsp;")
                    {
                        User user = new User();
                        user.ClientFirstName = item.Cells[0].Text.Trim().ToString(); 
                        user.ClientLastName = item.Cells[1].Text.Trim().ToString();
                        user.DisplayName = item.Cells[2].Text.Trim().ToString();
                        user.ClientMail = item.Cells[3].Text.Trim().ToString();
                        user.ClientMail2 = item.Cells[6].Text.Trim().ToString();
                        user.ClientContact = item.Cells[4].Text.Trim().ToString();
                        user.ClientContact2 = item.Cells[7].Text.Trim().ToString();
                        user.WhatsappContact = item.Cells[5].Text.Trim().ToString();
                        user.AssignTo = -1;
                        user.ProjectId = 18;
                        user.Remarks = item.Cells[8].Text.Trim().ToString();
                        user.Address="-";
                        user.CreatedTime = DateTime.Now.ToString();
                        user.LeadId = (-1).ToString();
                        user.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                        user.AddedFrom = "BulkImpott";
                        int result = userRepository.Insert(user);



                    }
                    else
                    {

                    }
                }
                grvColdCalling.DataSource = null;
                grvColdCalling.DataBind();
                divShowData.Visible = true;
              
                btnfileUpload.Visible = false;
                divColdCallingGrid.Visible = false;

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

            

        }

       


        protected void btnShowFile_Click(object sender, EventArgs e)
        {
            string pathString;


            if (upColdCallingFile.HasFile)
            {


                pathString = string.Format("~/UploadFiles/BulkClients/");

                if (!Directory.Exists(Server.MapPath(pathString)))
                {
                    Directory.CreateDirectory(Server.MapPath(pathString));
                }
                foreach (HttpPostedFile postedFile in upColdCallingFile.PostedFiles)
                {
                    string GetFileNameWithoutExtension = Path.GetFileNameWithoutExtension(postedFile.FileName);
                    string GetExtension = Path.GetExtension(postedFile.FileName);
                    string FileName = null;
                    string contentType = postedFile.ContentType;
                    string datetimeinMilli = DateTime.Now.ToString("MMddyyyyHHmmssfff") + "-" + Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    FileName = GetFileNameWithoutExtension + datetimeinMilli.ToString() + GetExtension;

                    ViewState.Add("FileName", FileName);
                    upColdCallingFile.SaveAs(Server.MapPath(pathString + FileName));
                    //readData(FileName, Server.MapPath(pathString + FileName));
                    //return;
                    ReadCSVFile();


                }
            }
            else
            {
                uc_msg.ShowErrorMessage("please select your file.");
                return;
            }
            
        }
     
        private string ValidateFileForMandatory(DataTable dt)
        {
            string emptyList = "";
            string allList = "";
            //string[] columnsToKeep = { "ColdCallingId", "Name", "ContactNumber", "Email", "Adress", "Status", "AssignedTo", "ConvertToLead"};
            string[] columnsToKeep = { "Name", "ContactNumber"};
            //string[] columnsToKeep = { "ColdCallingId" };
            foreach (string colName in columnsToKeep)
            {
                if (dt.Columns.Contains("" + colName + ""))
                {
                    int c = 0;
                    int index = 1;
                    foreach (DataRow dr in dt.Rows)
                    {

                        if (dr["" + colName + ""].ToString() == "")
                        {
                            if (c == 0)
                            {
                                emptyList += emptyList + colName + " is mandatory in  ";
                                c = c + 1;
                            }

                            emptyList += "Line" + index.ToString() + ", ";
                        }
                        else
                        {
                        }

                        index = (index + 1);
                    }

                    if (emptyList != "")
                    {
                        allList += emptyList + "<br />";
                        emptyList = "";
                    }
                }
                else
                {
                }
            }

            return allList;
        }
        private void ReadCSVFile()
        {
       
            //Creating object of datatable  
            DataTable tblcsv = new DataTable();
            //creating columns  
           
            tblcsv.Columns.Add("ClientFirstName", typeof(String));
            tblcsv.Columns.Add("ClientLastName", typeof(String));
            tblcsv.Columns.Add("DisplayName", typeof(String));
            tblcsv.Columns.Add("ClientMail", typeof(String));
            tblcsv.Columns.Add("ClientContact", typeof(String));
            tblcsv.Columns.Add("WhatappContact", typeof(String));
            tblcsv.Columns.Add("ClientMail2", typeof(String));
            tblcsv.Columns.Add("ClientContact2", typeof(String));
           
            tblcsv.Columns.Add("Remarks", typeof(String));
            tblcsv.Columns.Add("Duplicate In", typeof(String));
         



            //getting full file path of Uploaded file  
            //string CSVFilePath = Path.GetFullPath(upColdCallingFile.PostedFile.FileName);
            string pathString = string.Format("~/UploadFiles/BulkClients/");
           

            string CSVFilePath;
            CSVFilePath = Server.MapPath(pathString + ViewState["FileName"]);

            //Reading All text  
            string ReadCSV = File.ReadAllText(CSVFilePath);
            bool isFirst = true;
            //spliting row after new line  
            foreach (string csvRow in ReadCSV.Split('\n'))
            {
                if (isFirst)
                {
                    isFirst = false;
                    continue;
                }
                if (!string.IsNullOrEmpty(csvRow))
                {
                    //Adding each row into datatable  
                    tblcsv.Rows.Add();
                    int count = 0;
                    foreach (string FileRec in csvRow.Split(','))
                    {
                        tblcsv.Rows[tblcsv.Rows.Count - 1][count] = FileRec;
                        count++;
                    }
                }               
            }

            Bindgrid(tblcsv);
            divShowData.Visible = false;
            divColdCallingGrid.Visible = true;
            DataTable dt = (DataTable)grvColdCalling.DataSource;
          
           
            string erorlist = ValidateFileForMandatory(tblcsv);

            if (erorlist != "")
            {
                //divbtn.Visible = false;
                uc_msg.ShowErrorMessage(erorlist);

            }
            else
            {
                //erorlist = ValidateFileInDatabase(dt);
                if (erorlist != "")
                {
                    //divbtn.Visible = false;
                    uc_msg.ShowErrorMessage(erorlist);
                }
                else
                {
                    //erorlist = ValidateFileInStasus(dt);
                    if (erorlist != "")
                    {
                        //divbtn.Visible = false;
                        uc_msg.ShowErrorMessage(erorlist);
                    }
                    else
                    {



                     
                        ViewState["DataTable"] = dt;
                        //divbtn.Visible = true;
                    }


                }
            }
        }

      

        private void Bindgrid(DataTable tblcsv)
        {
            grvColdCalling.DataSource = tblcsv;
            grvColdCalling.DataBind();

            txtTotalClients.Text = grvColdCalling.Rows.Count.ToString();
            if (!string.IsNullOrEmpty(txtTotalDuplicateClients.Text)) { 
            txtTotalNotDuplicateClients.Text = (Convert.ToInt32(txtTotalClients.Text) - Convert.ToInt32(txtTotalDuplicateClients.Text)).ToString();
            }
            else
            {
                txtTotalNotDuplicateClients.Text = (Convert.ToInt32(txtTotalClients.Text)).ToString();
            }

        }

        //protected void RepeaterColdCalling_ItemCommand(object source, RepeaterCommandEventArgs e)
        //{

        //}


        protected string FormatColorRow(string Duplicate)
        {
            Boolean duplicate = Convert.ToBoolean(Duplicate);
            if (duplicate)
            {
                return "style=backGround-color:yellow";
            }
            else
            {
                return "style=backGround-color:none";

            }
        }

        protected void grvColdCalling_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {
                

               
                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    string contactNo = e.Row.Cells[4].Text;
                    DataTable dataTable = userRepository.ClientsChecKPhoneGetAll(contactNo);
                    
                    e.Row.Cells[9].Text =dataTable.Rows[0]["ExistIn"].ToString();
                   

                    if (dataTable.Rows.Count > 0)
                    {
                        if (string.IsNullOrEmpty(txtTotalDuplicateClients.Text.Trim()))
                        {
                            txtTotalDuplicateClients.Text = "1";

                        }
                        else
                        {
                            txtTotalDuplicateClients.Text = (Convert.ToInt32(txtTotalDuplicateClients.Text) + 1).ToString();
                        }
                        e.Row.BackColor = Color.LightGoldenrodYellow;
                        
                    }
                   

                }
                else
                {
                    e.Row.Cells[8].Text = "";
                }

            }
            catch (Exception)
            {

               
            }
        }

        

        protected void grvColdCalling_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {

            grvColdCalling.PageIndex = e.NewPageIndex;
            ReadCSVFile();
        }
    }
}
