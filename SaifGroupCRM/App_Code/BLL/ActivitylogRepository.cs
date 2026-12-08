using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using CRM.Models;

namespace BLL
{
    public class ActivitylogRepository
    {
        // private DBHelper _dbHelper = null;

        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public DataTable ActivityGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spActivity_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }
        public DataTable ActivityGetAllByclientId(ActivitiesLog activities)
        {

            powerDAL.ClearParameters();
            
            powerDAL.RequestText = "spActivity_GetAllByClientId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@clientId", activities.ClientId));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }


        public bool InsertActivityLogs(ActivitiesLog activitiesLog)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAdd_Clients";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", activitiesLog.ClientId));
            powerDAL.AddParameter(new SqlParameter("@user_id", activitiesLog.user_id));
            powerDAL.AddParameter(new SqlParameter("@statusId", activitiesLog.statusId));
            powerDAL.AddParameter(new SqlParameter("@activity", activitiesLog.activity));
            powerDAL.AddParameter(new SqlParameter("@description", activitiesLog.description));
            powerDAL.AddParameter(new SqlParameter("@comments", activitiesLog.comments));
            powerDAL.AddParameter(new SqlParameter("@f_key", activitiesLog.f_key));
            powerDAL.AddParameter(new SqlParameter("@table_name", activitiesLog.table_name));
            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));




            return powerDAL.Execute();




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }

    }


}