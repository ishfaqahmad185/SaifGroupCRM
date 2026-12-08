using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class FollowUpRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public FollowUpRepository()
        {
                
        }
        public bool FollowUpsDelete(int id,int UserId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spDelete_FollowUp";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("FollowupId", id));
                powerDAL.AddParameter(new SqlParameter("UserId",UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }
        public DataTable FollowUpGetAll(int TeamId,int StatusId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spSelect_FollowUp";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));
                powerDAL.AddParameter(new SqlParameter("@StatusId", StatusId));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;

            }
            catch
            {
                throw;
            }
        }

        public bool UpdateStatus(int FollowupId, int StatusId, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFollowUp_StatusUpdate";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@FollowupId", FollowupId));
            powerDAL.AddParameter(new SqlParameter("@StatusId", StatusId));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            return powerDAL.Execute();





        }
        public FollowUp FollowUpGetById(int id)
        {
            FollowUp followUp = new FollowUp();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spFollowUp_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@FollowupId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return new FollowUp();
                }

                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        followUp.FollowupId = Convert.ToInt32(dataRow["FollowupId"].ToString());
                        followUp.ClientId = Convert.ToInt32(dataRow["ClientId"].ToString());
                        followUp.TeamId = Convert.ToInt32(dataRow["TeamId"].ToString());
                        followUp.FollowupType = Convert.ToInt32(dataRow["FollowupType"].ToString());
                        followUp.FollowUpDate = Convert.ToDateTime(dataRow["FollowUpDate"].ToString());
                        followUp.FollowUpTime = Convert.ToDateTime(dataRow["FollowUpTime"].ToString());
                        followUp.Message = dataRow["Message"].ToString();
                        followUp.Status = Convert.ToInt32(dataRow["Status"].ToString());
                        followUp.Details = dataRow["Details"].ToString();
                        followUp.StatusName = dataRow["StatusName"].ToString();
                        

                    }
                }
                return followUp;

            }
            catch
            {
                throw;
            }
        }
        public bool UpdateFollowUp(FollowUp followUp)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spUpdate_FollowUp";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@FollowupId", followUp.FollowupId));
            powerDAL.AddParameter(new SqlParameter("@ClientId", followUp.ClientId));
            powerDAL.AddParameter(new SqlParameter("@TeamId", followUp.TeamId));
            powerDAL.AddParameter(new SqlParameter("@FollowupType", followUp.FollowupType));
            powerDAL.AddParameter(new SqlParameter("@FollowUpDate", followUp.FollowUpDate));
            powerDAL.AddParameter(new SqlParameter("@FollowUpTime", followUp.FollowUpTime));
            powerDAL.AddParameter(new SqlParameter("@Message", followUp.Message));
            powerDAL.AddParameter(new SqlParameter("@Status", followUp.Status));
            powerDAL.AddParameter(new SqlParameter("@Details", followUp.Details));   
            powerDAL.AddParameter(new SqlParameter("@UserId", followUp.UserId));
            return powerDAL.Execute();



        }


        public bool Insert(FollowUp followUp)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAdd_FollowUp";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", followUp.ClientId));
            powerDAL.AddParameter(new SqlParameter("@TeamId", followUp.TeamId));
            powerDAL.AddParameter(new SqlParameter("@FollowUpType", followUp.FollowupType));
            powerDAL.AddParameter(new SqlParameter("@FollowUpDate", followUp.FollowUpDate));
            powerDAL.AddParameter(new SqlParameter("@FollowUpTime", followUp.FollowUpTime));
            powerDAL.AddParameter(new SqlParameter("@Message", followUp.Message));
            powerDAL.AddParameter(new SqlParameter("@CallType", followUp.CallType));
            powerDAL.AddParameter(new SqlParameter("@Status", followUp.Status));
            powerDAL.AddParameter(new SqlParameter("@Details", followUp.Details));
            powerDAL.AddParameter(new SqlParameter("@UserId", followUp.UserId));

            return powerDAL.Execute();



        }

        public DataTable FollowUpGetAllDetailByClientId(int ClientId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spClientFollowUps_GetDetail";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));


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



        public DataTable FollowUpGetAllByClientId(int ClientId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spClientFollowUps_GetByClientId";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));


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
        public DataTable InitialFollowUpGetByClientId(int ClientId)
        {
           
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spClientInitialFollowUps_GetByClientId";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;

           
        }

        public bool UpdateFollowUpStatus(int status,int followUpId,string Remarks, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFollowup_UopdateStatus";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@Status", status));
            powerDAL.AddParameter(new SqlParameter("@FollowupId", followUpId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
           
            return powerDAL.Execute();



        }


    }

}