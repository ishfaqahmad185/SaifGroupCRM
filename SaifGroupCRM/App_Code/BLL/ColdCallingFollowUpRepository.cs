using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class ColdCallingFollowUpRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public ColdCallingFollowUpRepository()
        {
                
        }
        public DataTable ColdCallingFollowUpGetAllDetailByClientId(int ColdCallingId)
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

        public DataTable ColdCallingFollowUpGetAllByClientId(int ColdCallingId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spClientFollowUps_GetByColdCallingId";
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

        public bool UpdateColdCallingFollowUpStatus(int status, int followUpId, string Remarks, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFollowupColdCalling_UpdateStatus";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@Status", status));
            powerDAL.AddParameter(new SqlParameter("@FollowupId", followUpId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));

            return powerDAL.Execute();



        }



    }

}