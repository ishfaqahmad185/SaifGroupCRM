using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace CRM.App_Code.BLL
{
    public class StatusesRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public StatusesRepository()
        {


        }
        public bool Insert(ConfigStatuses statuses)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spStatuses_Add";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@StatusName", statuses.StatusName));
            powerDAL.AddParameter(new SqlParameter("@StatusDescriptions", statuses.StatusDescriptions));
            powerDAL.AddParameter(new SqlParameter("@UserId", statuses.UserId));

            return powerDAL.Execute();



        }
        public bool Delete(int id,int UserId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spStatuses_Delete";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("StatusId", id));
                powerDAL.AddParameter(new SqlParameter("UserId", UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }
        public DataTable StatusGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spStatus_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }
    }
}