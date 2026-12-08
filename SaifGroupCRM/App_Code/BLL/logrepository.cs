using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace FacebookLeadAdsWebhooks.Repository
{

    public class logrepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public bool InsertActivityLogs(string LogType,string LogMessage, string LogValue)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLogXXX_InsertData";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@LogType", LogType));
            powerDAL.AddParameter(new SqlParameter("@LogMessage", LogMessage));
            powerDAL.AddParameter(new SqlParameter("@LogValue", LogValue));
          
            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));




            return powerDAL.Execute();




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }
        public int InsertLeadsData(string CreatedTime, string Id, string FieldData,string PageName,string FormName)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsData_insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@CreatedTime", CreatedTime));
            powerDAL.AddParameter(new SqlParameter("@Id", Id));
            powerDAL.AddParameter(new SqlParameter("@FieldData", FieldData));
            powerDAL.AddParameter(new SqlParameter("@PageName", PageName));
            powerDAL.AddParameter(new SqlParameter("@FormName", FormName));

            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            if (datatable.Rows.Count > 0)
                return Convert.ToInt32(datatable.Rows[0]["LeadDataId"].ToString());
            else
                return -1;




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }

        public int InsertLeadsJsonDataLog(string LogType, string LogText)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsLogJsonData_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@LogType", LogType));
            powerDAL.AddParameter(new SqlParameter("@LogText", LogText));
            

            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            if (datatable.Rows.Count > 0)
                return Convert.ToInt32(datatable.Rows[0]["LeadLogId"].ToString());
            else
                return -1;




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }

        public Boolean UpdateLeadsJsonDataLog(int LogId,int UpdateData, string FormResponse, string LeadResponse)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsLogJsonData_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@LogId", LogId));
            powerDAL.AddParameter(new SqlParameter("@UpdateData", UpdateData));
            powerDAL.AddParameter(new SqlParameter("@FormResponse", FormResponse));
            powerDAL.AddParameter(new SqlParameter("@LeadResponse", LeadResponse));


            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));

           return powerDAL.Execute();
            




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }
        public int InsertLeadsFormData(string Id, string csvData, string Locale, string name, string status)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsFormsData_insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@Id", Id));
            powerDAL.AddParameter(new SqlParameter("@CsvExportUrl", csvData));
            powerDAL.AddParameter(new SqlParameter("@Locale", Locale));
            powerDAL.AddParameter(new SqlParameter("@Name", name));
            powerDAL.AddParameter(new SqlParameter("@Status", status));

            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            if (datatable.Rows.Count > 0)
                return Convert.ToInt32(datatable.Rows[0]["LeadFormId"].ToString());
            else
                return -1;
          


         




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }


        public bool LeadsLogAdd(string LeadLogText, int LeadDataId, int LeadsFormId,int LeadsClientId,int LogDataId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsLog_Add";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@LeadLogText", LeadLogText));
            powerDAL.AddParameter(new SqlParameter("@LeadDataId", LeadDataId));
            powerDAL.AddParameter(new SqlParameter("@LeadsFormId", LeadsFormId));
            powerDAL.AddParameter(new SqlParameter("@LeadsClientId", LeadsClientId));
            powerDAL.AddParameter(new SqlParameter("@LogDataId", LogDataId));

            //powerDAL.AddParameter(new SqlParameter("@activitiesLogId", activitiesLog.activitiesLogId));




            return powerDAL.Execute();




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }
    }
}