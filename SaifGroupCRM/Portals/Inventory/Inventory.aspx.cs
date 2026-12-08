using BLL;
using CRM.App_Code.BLL;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Inventory
{
    public partial class Inventory : System.Web.UI.Page
    {
        //ProjectFileRepository ProjectFileRepository = new ProjectFileRepository();
        InventoryRepository InventoryRepository = new InventoryRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                Page.Title = "Inventory";

            {

                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                divInventoryGrid.Visible = false;
            }
        }

      
        protected void btnShowFile_Click(object sender, EventArgs e)
        {

            string pathString;


            if (ExcelFile.HasFile)
            {


                pathString = string.Format("~/UploadFiles/InventoryFiles/");
                if (!Directory.Exists(Server.MapPath(pathString)))
                {
                    Directory.CreateDirectory(Server.MapPath(pathString));
                }

                foreach (HttpPostedFile postedFile in ExcelFile.PostedFiles)
                {
                    string GetFileNameWithoutExtension = Path.GetFileNameWithoutExtension(postedFile.FileName);
                    string GetExtension = Path.GetExtension(postedFile.FileName);
                    string FileName = null;
                    string contentType = postedFile.ContentType;
                    string datetimeinMilli = "-"+DateTime.Now.ToString("MMddyyyyHHmmssfff") + "-" + Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                    FileName = GetFileNameWithoutExtension + datetimeinMilli.ToString() + GetExtension;

                    ViewState.Add("FileName", FileName);
                    ExcelFile.SaveAs(Server.MapPath(pathString + FileName));
                    //readData(FileName, Server.MapPath(pathString + FileName));
                    //return;
                    ReadCsvFile();


                }
            }
            else
            {
                uc_msg.ShowErrorMessage("please select your file.");
                return;
            }

        }

        protected void btnfileUpload_Click(object sender, EventArgs e)
        {

            //DataTable dt = (DataTable)ViewState["DataTable"];
            //int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
            //coldCallingRepository.Insert(dt, userId);

            foreach (GridViewRow item in grvInventory.Rows)
            {
                InventoryExcel inventoryExcel = new InventoryExcel();
                inventoryExcel.SNo = item.Cells[0].Text.Trim().ToInt32();
                inventoryExcel.project = item.Cells[1].Text.Trim().ToString();
                inventoryExcel.floor = item.Cells[2].Text.Trim().ToString();
                inventoryExcel.Unit = item.Cells[3].Text.Trim().ToString();
                inventoryExcel.Size_sq_ft = item.Cells[4].Text.Trim().ToString();
                inventoryExcel.Rate = item.Cells[5].Text.Trim().ToString();
                inventoryExcel.Down_payment = item.Cells[6].Text.Trim().ToString();
                inventoryExcel.Installment = item.Cells[7].Text.Trim().ToString();
                inventoryExcel.Status = item.Cells[8].Text.Trim().ToString();
                inventoryExcel.duplicate = item.Cells[9].Text.Trim().ToString();
                inventoryExcel.UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                if (item.Cells[9].Text.Trim() == "" || item.Cells[9].Text.Trim() == "&nbsp;")
                {
                    InventoryRepository.Insert(inventoryExcel);
                }
                else
                {
                    InventoryRepository.Update(inventoryExcel);
                }
            }

            grvInventory.DataSource = null;
            grvInventory.DataBind();
            divInventoryGrid.Visible = false;

        }

        private void ReadCsvFile()
        {
            int count = 0;
            int exceptionNo = 0;
            try
            {


                //Creating object of datatable  
                DataTable tblcsv = new DataTable();
                //creating columns  		

                tblcsv.Columns.Add("S #", typeof(int));//
                tblcsv.Columns.Add("project", typeof(String));
                tblcsv.Columns.Add("floor", typeof(String));
                tblcsv.Columns.Add("Unit", typeof(String));
                tblcsv.Columns.Add("Size sq ft", typeof(String));
                tblcsv.Columns.Add("Rate", typeof(String));
                tblcsv.Columns.Add("Down payment", typeof(String));
                tblcsv.Columns.Add("Installment", typeof(String));
                tblcsv.Columns.Add("Status", typeof(String));
                tblcsv.Columns.Add("duplicate", typeof(string));
                //tblcsv.Columns.Add("Size (sq ft)", typeof(DateTime));
                //getting full file path of Uploaded file  
                //string pathString = string.Format("~/Uploads/ExcelFiles/");
                string pathString = string.Format("~/UploadFiles/InventoryFiles/");
                string CSVFilePath;
                CSVFilePath = Server.MapPath(pathString + ViewState["FileName"]);

                //Reading All text  
                String ReadCSV = File.ReadAllText(CSVFilePath);

                string ext = Path.GetExtension(CSVFilePath);
                if (ext != ".csv")
                {
                    //divbtn.Visible = false;
                    uc_msg.ShowErrorMessage("You can only upload csv file.");
                    return;
                }
                //spliting row after new line  
                bool isFirst = true;
                foreach (string csvRow in (ReadCSV.Split(new string[] { "\r\n" }, StringSplitOptions.None)))
                {
                    if (isFirst)
                    {
                        isFirst = false;
                        continue;
                    }
                    if (!string.IsNullOrEmpty(csvRow) && !csvRow.Substring(0, 7).Contains(",,,,,,,,,"))
                    {
                        //Adding each row into datatable  
                        tblcsv.Rows.Add();
                        count = 0;
                        foreach (string FileRec in csvRow.Split(','))
                        {
                            if (tblcsv.Columns[count].DataType == typeof(DateTime))
                            {
                                exceptionNo = 1;
                                if ((FileRec.Trim()) == string.Empty)
                                {
                                    tblcsv.Rows[tblcsv.Rows.Count - 1][count] = Convert.ToDateTime("01-Jan-0001 00:00:00");
                                }
                                else
                                {
                                    tblcsv.Rows[tblcsv.Rows.Count - 1][count] = Convert.ToDateTime(FileRec.Trim());
                                }





                            }
                            else
                            {
                                exceptionNo = 0;
                                tblcsv.Rows[tblcsv.Rows.Count - 1][count] = FileRec.Trim();
                            }
                            count++;


                        }
                    }
                    
                    

                }

                Bindgrid(tblcsv);

                divInventoryGrid.Visible = true;

                //GetCompaniesList(tblcsv);


                DataTable dt = (DataTable)grvInventory.DataSource;
                //DataTable dt = (DataTable)Repeater2.DataSource;
                string erorlist = ValidateFileForMandatory(tblcsv);
                //ExcelFileData(tblcsv);
                if (erorlist != "")
                {
                    //divbtn.Visible = false;
                    uc_msg.ShowErrorMessage(erorlist);

                }
                else
                {


                    //erorlist = ValidateFileInDatabase(tblcsv);


                    if (erorlist != "")
                    {
                        //divbtn.Visible = false;
                        uc_msg.ShowErrorMessage( erorlist);
                    }
                    else
                    {
                        //erorlist = ValidateFileInStasus(dt);
                        if (erorlist != "")
                        {
                            //divbtn.Visible = false;
                            uc_msg.ShowErrorMessage( erorlist);
                        }
                        else
                        {



                            uc_msg.ShowSuccessfullMessage( dt.Rows.Count + " Inventory  has been successfully validated.");
                            ViewState["DataTable"] = dt;
                            //divbtn.Visible = true;
                        }


                    }
                }
            }
            catch (Exception ex)
            {
                if (exceptionNo == 1)
                {
                    //divbtn.Visible = false;
                    uc_msg.ShowErrorMessage( "Invalid date at Line :" + count.ToString());
                }
                else
                {
                    //divbtn.Visible = false;
                    uc_msg.ShowErrorMessage( ex.Message);
                }
            }
        }


        protected void btnImport_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = (DataTable)ViewState["DataTable"];
                if (dt != null || dt.Rows.Count > 0)
                {
                    ExcelFileData(dt);
                }
                else
                {
                    uc_msg.ShowErrorMessage("something is wrong in file.");
                }
            }
            catch (Exception ex)
            {

                uc_msg.ShowErrorMessage(ex.Message);
            }


        }

        private void ExcelFileData(DataTable ExcelDataTable)
        {
            InventoryRepository inventoryRepository = new InventoryRepository();
            try
            {

                DataSet ds = new DataSet();
                //invoices.user_id = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                ExcelDataTable.TableName = "@ExcelFileData";
                ds.Tables.Add(ExcelDataTable);
                bool result=inventoryRepository.InsertExcelData(ExcelDataTable);
                 
                if (result ==true)
                {
                    uc_msg.ShowSuccessfullMessage( result.ToString() + " invoices has been successfully updated.");
                    ViewState["DataTable"] = null;
                    //divbtn.Visible = false;

                }
                else if (result == false)
                {
                    uc_msg.ShowErrorMessage("something is wrong in file.");
                }
               

            }
            catch (Exception ex)
            {

                uc_msg.ShowErrorMessage(ex.Message);
            }
        }

        private void Bindgrid(DataTable csvdt)
        {
            grvInventory.DataSource = csvdt;
            grvInventory.DataBind();
        }

        private string ValidateFileForMandatory(DataTable dt)
        {
            string emptyList = "";
            string allList = "";
            //string[] columnsToKeep = { "S #", "project", "floor", "Unit", "Size (sq ft)", "Rate", "Down payment", "Installment", "Status" };
            string[] columnsToKeep = { "S #", "project", "floor", "Unit" };
            //string[] columnsToKeep = { "S #" };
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


        protected void grvInventory_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            try
            {


                if (e.Row.RowType == DataControlRowType.DataRow)
                {
                    int SNo = Convert.ToInt32(e.Row.Cells[0].Text);
                    string project = e.Row.Cells[1].Text;
                    string floor = e.Row.Cells[2].Text;
                    string unit = e.Row.Cells[3].Text;
                    DataTable dataTable = InventoryRepository.InventoryGetAll(SNo,project,floor,unit);

                    e.Row.Cells[9].Text = dataTable.Rows[0]["ExistIn"].ToString();


                    if (dataTable.Rows.Count > 0)
                    {
                        e.Row.BackColor = Color.LightGoldenrodYellow;
                    }


                }
                else
                {
                    e.Row.Cells[9].Text = "";
                }

            }
            catch (Exception ex)
            {

                uc_msg.ShowErrorMessage(ex.Message);
            }
        }

    }
}