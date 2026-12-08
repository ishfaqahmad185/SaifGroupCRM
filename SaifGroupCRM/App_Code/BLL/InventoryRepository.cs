using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace CRM.App_Code.BLL
{
    
    public class InventoryRepository
    {
        
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public InventoryRepository()
        {

        }
        public bool InsertExcelData(DataTable dt)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "InsertInventoryExcel";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@myTableType", dt));
            return powerDAL.Execute();



        }


         public bool Insert(InventoryExcel inventoryExcel)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spInventoryInsert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@SNo", inventoryExcel.SNo));
            powerDAL.AddParameter(new SqlParameter("@project", inventoryExcel.project));
            powerDAL.AddParameter(new SqlParameter("@floor", inventoryExcel.floor));
            powerDAL.AddParameter(new SqlParameter("@Unit", inventoryExcel.Unit));
            powerDAL.AddParameter(new SqlParameter("@Size_sq_ft", inventoryExcel.Size_sq_ft));
            powerDAL.AddParameter(new SqlParameter("@Rate", inventoryExcel.Rate));
            powerDAL.AddParameter(new SqlParameter("@Down_payment", inventoryExcel.Down_payment));
            powerDAL.AddParameter(new SqlParameter("@Installment", inventoryExcel.Installment));
            powerDAL.AddParameter(new SqlParameter("@Status", inventoryExcel.Status));
            powerDAL.AddParameter(new SqlParameter("@UserId", inventoryExcel.UserId));
            return powerDAL.Execute();
        }

        public bool DeleteInventry(int inventryId,int Updatedby)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spInventry_Delete";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@InventryId", inventryId));
            powerDAL.AddParameter(new SqlParameter("@UpdatedBy", Updatedby));
       
            return powerDAL.Execute();
        } 
        
        public bool DeleteBulkInventry(string inventryIdList,int Updatedby)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spInventory_BulkDelete";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@InventoryIdList", inventryIdList));
            powerDAL.AddParameter(new SqlParameter("@UpdatedBy", Updatedby));
       
            return powerDAL.Execute();
        }

        public bool Update(InventoryExcel inventoryExcel)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spInventoryUpdate";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@SNo", inventoryExcel.SNo));
            powerDAL.AddParameter(new SqlParameter("@project", inventoryExcel.project));
            powerDAL.AddParameter(new SqlParameter("@floor", inventoryExcel.floor));
            powerDAL.AddParameter(new SqlParameter("@Unit", inventoryExcel.Unit));
            powerDAL.AddParameter(new SqlParameter("@Size_sq_ft", inventoryExcel.Size_sq_ft));
            powerDAL.AddParameter(new SqlParameter("@Rate", inventoryExcel.Rate));
            powerDAL.AddParameter(new SqlParameter("@Down_payment", inventoryExcel.Down_payment));
            powerDAL.AddParameter(new SqlParameter("@Installment", inventoryExcel.Installment));
            powerDAL.AddParameter(new SqlParameter("@Status", inventoryExcel.Status));
            powerDAL.AddParameter(new SqlParameter("@UserId", inventoryExcel.UserId));
            return powerDAL.Execute();
        }


        public DataTable InventoryGetAll(int SNo,string project,string floor,string Unit)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spInventory_Check";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@SNo", SNo));
            powerDAL.AddParameter(new SqlParameter("@project", project));
            powerDAL.AddParameter(new SqlParameter("@floor", floor));
            powerDAL.AddParameter(new SqlParameter("@Unit", Unit));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }

        public DataTable InventoryDataGetAll(int ProjectId,string Floor,string Status)
        {
            try
            {
                powerDAL.ClearParameters();
                
                powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));
                powerDAL.AddParameter(new SqlParameter("@Floor", Floor));
                powerDAL.AddParameter(new SqlParameter("@Status", Status));
                powerDAL.RequestText = "spInventoryDataGetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            }
            catch (Exception)
            {


                throw;
            }
        }

        public DataTable InventryGetAllFloorByProject(int ProjectId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));
                powerDAL.RequestText = "spInventryGetAllFloorByProject";
                powerDAL.RequestType = CommandType.StoredProcedure;

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            }
            catch (Exception)
            {


                throw;
            }
        }

        public DataTable InventoryGetAllStatusGetbyProject(int ProjectId,string Floor)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));
                powerDAL.AddParameter(new SqlParameter("@Floor", Floor));
                powerDAL.RequestText = "spInventoryGetAllStatusGetbyProject";
                powerDAL.RequestType = CommandType.StoredProcedure;

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            }
            catch (Exception)
            {


                throw;
            }
        }


        public InventoryExcel InventoryDataGetById(int id)
        {
            InventoryExcel inventoryExcel = new InventoryExcel();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spInventory_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@InventoryId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return new InventoryExcel();
                }

                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        inventoryExcel.InventoryId = Convert.ToInt32(dataRow["InventoryId"].ToString());
                        inventoryExcel.SNo = Convert.ToInt32(dataRow["SNo"].ToString());
                        inventoryExcel.project = dataRow["project"].ToString();
                        inventoryExcel.floor = dataRow["floor"].ToString();
                        inventoryExcel.Unit = dataRow["Unit"].ToString();
                        inventoryExcel.Size_sq_ft = dataRow["Size_sq_ft"].ToString();
                        inventoryExcel.Rate = dataRow["Rate"].ToString();
                        inventoryExcel.Down_payment = dataRow["Down_payment"].ToString();
                        inventoryExcel.Installment = dataRow["Installment"].ToString();
                        inventoryExcel.Status = dataRow["Status"].ToString();


                    }
                }
                return inventoryExcel;

            }
            catch
            {
                throw;
            }
        }
        public bool InventoryUpdateStatus(int InventoryId, String Status, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spinventory_UpdateStatus";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@InventoryId", InventoryId));
            powerDAL.AddParameter(new SqlParameter("@Status", Status));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            return powerDAL.Execute();





        }
        //  public bool UpdateInventoryData(InventoryExcel inventoryExcel)
        //{

        //    powerDAL.ClearParameters();
        //    powerDAL.RequestText = "spInventoryData_Update";
        //    powerDAL.RequestType = CommandType.StoredProcedure;
        //    powerDAL.AddParameter(new SqlParameter("@InventoryId", inventoryExcel.InventoryId));
        //    powerDAL.AddParameter(new SqlParameter("@SNo", inventoryExcel.SNo));
        //    powerDAL.AddParameter(new SqlParameter("@project", inventoryExcel.project));
        //    powerDAL.AddParameter(new SqlParameter("@floor", inventoryExcel.floor));
        //    powerDAL.AddParameter(new SqlParameter("@Unit", inventoryExcel.Unit));
        //    powerDAL.AddParameter(new SqlParameter("@Size_sq_ft", inventoryExcel.Size_sq_ft));
        //    powerDAL.AddParameter(new SqlParameter("@Rate", inventoryExcel.Rate));
        //    powerDAL.AddParameter(new SqlParameter("@Down_payment", inventoryExcel.Down_payment));
        //    powerDAL.AddParameter(new SqlParameter("@Installment", inventoryExcel.Installment));   
        //    powerDAL.AddParameter(new SqlParameter("@Status", inventoryExcel.Status));   
        //    powerDAL.AddParameter(new SqlParameter("@UserId", inventoryExcel.UserId));
        //    return powerDAL.Execute();



        //}


    }
}