using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class ColdCallingRepository
    {
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        private DataTable datatable = new DataTable();
        public ColdCallingRepository()
        {

        }
        public DataTable ColdCallingGetAll( string ContactNo)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_CheckPhoneNo";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ContactNo", ContactNo));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }

        public bool Insert(ColdCallingModel coldCallingModel)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_Add";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@SNo", coldCallingModel.SNo));
            powerDAL.AddParameter(new SqlParameter("@Name", coldCallingModel.Name));
            powerDAL.AddParameter(new SqlParameter("@ContactNumber", coldCallingModel.ContactNumber));
            powerDAL.AddParameter(new SqlParameter("@Email", coldCallingModel.Email));
            powerDAL.AddParameter(new SqlParameter("@Address", coldCallingModel.Address));
            powerDAL.AddParameter(new SqlParameter("@Remarks", coldCallingModel.Remarks));
            powerDAL.AddParameter(new SqlParameter("@ProjectId", coldCallingModel.ProjectId));
            powerDAL.AddParameter(new SqlParameter("@Status", coldCallingModel.Status));
            powerDAL.AddParameter(new SqlParameter("@ConvertToLead", coldCallingModel.ConvertedToLead));
            powerDAL.AddParameter(new SqlParameter("@UserId", coldCallingModel.UserId));
            return powerDAL.Execute();
        }

        public DataTable ColdCalligDataGetAll(int AssignTo,int ProjectId,int PageNo,int PageSize)
        {
            try
            {
                DataTable dataTable = new DataTable();
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spColdCallingDataGetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@AssignTo", AssignTo));
                powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));
                powerDAL.AddParameter(new SqlParameter("@PageNo", PageNo));
                powerDAL.AddParameter(new SqlParameter("@PageSize", PageSize));


                dataTable = powerDAL.Fetch(dataTable);
                if (dataTable == null)
                {
                    dataTable = new DataTable();
                }
                return dataTable;

            }
            catch
            {
                throw;
            }
        }

        public ColdCallingModel ColdCallingGetById(int id)
        {
            ColdCallingModel coldCalling = new ColdCallingModel();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_GetById";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new ColdCallingModel();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    coldCalling.ColdCallingId = Convert.ToInt32(dataRow["ColdCallingId"].ToString());
                    coldCalling.SNo = Convert.ToInt32(dataRow["SNo"].ToString());
                    coldCalling.AssignedTo_Int = Convert.ToInt32(dataRow["AssignedTo"].ToString());
                    coldCalling.Name = dataRow["Name"].ToString();
                    coldCalling.Email = dataRow["Email"].ToString();
                    coldCalling.ContactNumber = dataRow["ContactNumber"].ToString();
                    coldCalling.Remarks = dataRow["Remarks"].ToString();
                    coldCalling.Status = dataRow["StatusName"].ToString();
                    coldCalling.ConvertedToLead = dataRow["ConvertToLead"].ToString();
                    coldCalling.Address = dataRow["Address"].ToString();
                    coldCalling.Email = dataRow["Email"].ToString();
                    coldCalling.AssignedTo = dataRow["TeamName"].ToString();
                    
                }
            }
            return coldCalling;


        }

        public bool InsertActivity(FollowUp followUp)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_AddActivity";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", followUp.ClientId));
            powerDAL.AddParameter(new SqlParameter("@TeamId", followUp.TeamId));
            powerDAL.AddParameter(new SqlParameter("@FollowUpType", followUp.FollowupType));
            powerDAL.AddParameter(new SqlParameter("@FollowUpDate", followUp.FollowUpDate));
            powerDAL.AddParameter(new SqlParameter("@FollowUpTime", followUp.FollowUpTime));
            powerDAL.AddParameter(new SqlParameter("@Message", followUp.Message));
            powerDAL.AddParameter(new SqlParameter("@Status", followUp.Status));
            powerDAL.AddParameter(new SqlParameter("@Details", followUp.Details));
            powerDAL.AddParameter(new SqlParameter("@UserId", followUp.UserId));

            return powerDAL.Execute();



        }

        public DataTable FollowUpGetAllDetailByColdCallingId(int ColdCallingId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spColdCallingFollowUps_GetDetail";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ColdCallingId", ColdCallingId));


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;

            }
            catch (Exception exp)
            {
                throw;
            }
        }


        public bool UpdateColdCalling(ColdCallingModel model)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "[spColdCalling_Update]";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", model.ColdCallingId));
            powerDAL.AddParameter(new SqlParameter("@Name", model.Name));
            powerDAL.AddParameter(new SqlParameter("@ContactNumber", model.ContactNumber));
            powerDAL.AddParameter(new SqlParameter("@Email", model.Email));
            powerDAL.AddParameter(new SqlParameter("@AssignedTo_Int", model.AssignedTo_Int));
            powerDAL.AddParameter(new SqlParameter("@UserId", model.UserId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", model.Remarks));
            return powerDAL.Execute();





        } 
        
        public bool UpdateClientStatusColdCalling(int ColdCallingId,int StatusId , int UserId,string Remarks)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_UpdateStatus";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", ColdCallingId));
            powerDAL.AddParameter(new SqlParameter("@StatusId", StatusId));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
         
            return powerDAL.Execute();





        }

        public bool Delete(int coldcallingId, int userId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spDelete_ColdCalling";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@ColdCallingId", coldcallingId));
                powerDAL.AddParameter(new SqlParameter("@UserId", userId));
                return powerDAL.Execute();


            }
            catch (Exception ex)
            {
                return false;
            }
        }

        public int GetTotalCount(int AssignTo)
        {
            int count = 0;

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCallingData_TotalUnAssign";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", AssignTo));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return count;
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    count = Convert.ToInt32(dataRow["TotalUnAssignData"].ToString());
                    

                }
                return count;
            }
          
        }

        public DataTable GetAllUnAssignClients(int AssignTo,int ProjectId)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCallingDataGetAllUnAssign";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", AssignTo));
            powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new DataTable();
            }
            else
            {
               
                return datatable;
            }
        }

        public DataTable GetAllAssignClients(int AssignTo, int ProjectId)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCallingDataGetAllAssign";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", AssignTo));
            powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new DataTable();
            }
            else
            {

                return datatable;
            }
        }


        public DataTable GetAllColdCallingClientsByProjectId(int projectId,string detail)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCallingDataGetAllByProjectId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ProjectId", projectId));
            powerDAL.AddParameter(new SqlParameter("@Detail", detail));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new DataTable();
            }
            else
            {

                return datatable;
            }
        }
        public void ConvertColdCallingUser(int coldCallingId, int userId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_convertLead";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", coldCallingId));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
            powerDAL.Execute();
        }

        public void AddAssignColdCallingUser(int coldCallingId,int assignProject, int assignUser,int userId,string Remarks)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_UpdateAssignTo";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", coldCallingId));
            powerDAL.AddParameter(new SqlParameter("@AssignForProject", assignProject));
            powerDAL.AddParameter(new SqlParameter("@AssignUser", assignUser));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.Execute();
        } 
        
        public void DeleteColdCallingData(int coldCallingId,int userId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_DeleteColdCallingData";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ColdCallingId", coldCallingId));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
       
            powerDAL.Execute();
        }

        

    }
}