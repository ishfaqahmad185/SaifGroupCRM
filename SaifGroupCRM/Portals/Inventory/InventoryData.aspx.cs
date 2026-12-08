
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL;
using CRM.App_Code.BLL;
using CRM.Model;
using CRM.Models;
using ExtensionMethods;

namespace CRM.Portals.Inventory
{
    public partial class InventoryData : System.Web.UI.Page
    {
        InventoryRepository inventoryRepository = new InventoryRepository();
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)

            {
                Page.Title = "Inventory";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }

                
               
                if (Request.Cookies["userInfo"]["RoleId"].ToInt32()==1|| Request.Cookies["userInfo"]["RoleId"].ToInt32() == 2)
                {

                }
                else
                {
                    divInventory.Visible = false;
                }

                
                GetAllProjectData();
                BindFloor();
                BindStatus();
                GetInventoryList();
            }
        }

        protected void ddlselectproject_SelectedIndexChanged(object sender, EventArgs e)
        {
            GetInventoryList();
            BindFloor();
            BindStatus();
        }
        public void GetInventoryList()
        {
           int projectId=ddlselectproject.SelectedValue.ToInt32();
            string Floor=ddlSelectfloor.SelectedValue.ToString();
            string Status=ddlselectstatus.SelectedValue.ToString();
         
           
            RepeaterInventoryData.DataSource = inventoryRepository.InventoryDataGetAll(projectId,Floor,Status);
            RepeaterInventoryData.DataBind();
        }


        private void BindFloor()
        {
            int ProjectId=ddlselectproject.SelectedValue.ToInt32();
            ddlSelectfloor.DataSource = inventoryRepository.InventryGetAllFloorByProject(ProjectId);
            ddlSelectfloor.DataTextField = "Floor";
            ddlSelectfloor.DataValueField = "Floor";
            ddlSelectfloor.DataBind();
            ddlSelectfloor.Items.Insert(0, new ListItem("-Select-", ""));
        }
        private void BindStatus()
        {
            int ProjectId= ddlselectproject.SelectedValue.ToInt32();
            string Floor= ddlSelectfloor.SelectedValue.ToString();
            ddlselectstatus.DataSource = inventoryRepository.InventoryGetAllStatusGetbyProject(ProjectId, Floor);
            ddlselectstatus.DataTextField = "status";
            ddlselectstatus.DataValueField = "status";
            ddlselectstatus.DataBind();
            ddlselectstatus.Items.Insert(0, new ListItem("-Select-", ""));

        }
        protected void btnupdatestatus_click(object sender, EventArgs e)
        {
            try
            {
                if (ddlnewinventorystatus.SelectedIndex > 0)
                {

                    int InventoryId = hdnupdatestatusinventoryid.Value.ToInt32();
                    string Status = ddlnewinventorystatus.SelectedValue;
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();

                    inventoryRepository.InventoryUpdateStatus(InventoryId, Status, UserId);
                    uc_msgUpdateInventoryDataStatus.ShowSuccessfullMessage("InventoryData Status Updated SuccessFully");
                    GetInventoryList();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateInventoryDataStatusModal();", true);
                }
                else
                {
                    uc_msgUpdateInventoryDataStatus.ShowErrorMessage("Kindly Select Status ");

                }



            }
            catch (Exception exp)
            {

                uc_msgUpdateInventoryDataStatus.ShowErrorMessage(exp.Message);
            }
            

        }

       
     




      

        private void GetAllProjectData()
        {
            try
            {
                ddlselectproject.DataSource = genericDDLRepository.ProjectDDL();

                ddlselectproject.DataTextField = "CompanyName";
                ddlselectproject.DataValueField = "CompanyId";
                ddlselectproject.DataBind();
                ddlselectproject.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void ddlSelectfloor_SelectedIndexChanged(object sender, EventArgs e)
        {
            GetInventoryList();
            BindStatus();
        }

        protected void ddlselectstatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            GetInventoryList();
        }

        protected void RepeaterInventoryData_RowDataBound(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName.ToLower() == "updatestatus")
                {

                    int id = Convert.ToInt32(e.CommandArgument);
                    InventoryExcel inventory = inventoryRepository.InventoryDataGetById(id);

                    //updatetxtsno.Text = inventoryExcel.SNo.ToString();
                    updatetxtproject.Text = inventory.project.ToString();
                    updatetxtfloor.Text = inventory.floor.ToString();
                    updatetxtunit.Text = inventory.Unit.ToString();
                    updatetxtsizesqurefeet.Text = inventory.Size_sq_ft.ToString();
                    updatetxtrate.Text = inventory.Rate.ToString();
                    updatetxtdownpayment.Text = inventory.Down_payment.ToString();
                    updatetxtinstallment.Text = inventory.Installment.ToString();
                    txtoldstatusinventory.Text = inventory.Status.ToString();
                    hdnupdatestatusinventoryid.Value = inventory.InventoryId.ToString();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateInventoryDataStatusModal();", true);

                } else if(e.CommandName.ToLower()== "deleteinventry")
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    Boolean check = inventoryRepository.DeleteInventry(id,UserId);
                    GetInventoryList();
                } 
            }


            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        protected void chckchanged(object sender, EventArgs e)

        {
            

            CheckBox chckheader = (CheckBox)RepeaterInventoryData.HeaderRow.FindControl("CheckBox1");

            foreach (GridViewRow row in RepeaterInventoryData.Rows)

            {

                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckheader.Checked == true)

                {
                   
                    chckrw.Checked = true;
                    

                }
                else

                {
                    chckrw.Checked = false;
                    
                }

            }

        }

        protected void chckchanged2(object sender, EventArgs e)

        {
            int count = 0;
         

            foreach (GridViewRow row in RepeaterInventoryData.Rows)

            {

                CheckBox chckrw = (CheckBox)row.FindControl("CheckBox2");

                if (chckrw.Checked == true)

                {

                }
                else

                {
                    count = count + 1;
                
                }

            }

            if (count > 0)
            {
                CheckBox chckheader = (CheckBox)RepeaterInventoryData.HeaderRow.FindControl("CheckBox1");
                chckheader.Checked = false;
            }
            else
            {
                CheckBox chckheader = (CheckBox)RepeaterInventoryData.HeaderRow.FindControl("CheckBox1");
                chckheader.Checked = true;
            }

        }

        protected void btnDeleteBulk_Click(object sender, EventArgs e)
        {
            try
            {
               
                
                int userId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                string InventryIdList = "";
                int count = 0;
                foreach (GridViewRow row in RepeaterInventoryData.Rows)
                {
                    CheckBox chk = (CheckBox)row.FindControl("CheckBox2");


                    if (chk.Checked)
                    {
                        HiddenField hdnInventoryId = (HiddenField)row.FindControl("hdnInventoryId");
                  
                        if (count == 0)
                        {
                            InventryIdList = hdnInventoryId.Value;
                            count++;
                        }
                        else
                        {
                            InventryIdList += ","+ hdnInventoryId.Value;
                        }

                    }
                }

                Boolean check = inventoryRepository.DeleteBulkInventry(InventryIdList, userId);

                GetInventoryList();


            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }
    }
}