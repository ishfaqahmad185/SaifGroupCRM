using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace CRM.App_Code.BLL
{
    public class CCMCSettingsRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public CCMCSettingsRepository()
        {


        }
        public bool Insert(CCMCSettingsModel cCMCSettings)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMCSettings_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@Calls", cCMCSettings.Calls));
            powerDAL.AddParameter(new SqlParameter("@ClientRegistrations", cCMCSettings.ClientRegistrations));
            powerDAL.AddParameter(new SqlParameter("@Meating", cCMCSettings.Meating));
            powerDAL.AddParameter(new SqlParameter("@Conversions", cCMCSettings.Conversions));
            powerDAL.AddParameter(new SqlParameter("@UserId", cCMCSettings.UserId));

            return powerDAL.Execute();
        }

        public DataTable CCMCSettingsGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMCSettings_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;
        }

        public bool UpdateCCMCSettings(CCMCSettingsModel cCMCSettingsModel)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMCSettings_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@CCMCSettingsId", cCMCSettingsModel.CCMCSettingsId));
            powerDAL.AddParameter(new SqlParameter("@Calls", cCMCSettingsModel.Calls));
            powerDAL.AddParameter(new SqlParameter("@ClientRegistrations", cCMCSettingsModel.ClientRegistrations));
            powerDAL.AddParameter(new SqlParameter("@Meating", cCMCSettingsModel.Meating));
            powerDAL.AddParameter(new SqlParameter("@Conversions", cCMCSettingsModel.Conversions));
  
            powerDAL.AddParameter(new SqlParameter("@UserId", cCMCSettingsModel.UserId));
            return powerDAL.Execute();

        }

        public CCMCSettingsModel CCMCSettingsGetById(int id)
        {
            CCMCSettingsModel cCMCSettingsModel = new CCMCSettingsModel();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMCSettings_GetById";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@CCMCSettingsId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new CCMCSettingsModel();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    cCMCSettingsModel.CCMCSettingsId = Convert.ToInt32(dataRow["CCMCSettingsId"].ToString());
                    cCMCSettingsModel.Calls = Convert.ToInt32(dataRow["Calls"].ToString());
                    cCMCSettingsModel.ClientRegistrations = Convert.ToInt32(dataRow["ClientRegistrations"].ToString());
                    cCMCSettingsModel.Meating = Convert.ToInt32(dataRow["Meating"].ToString());
                    cCMCSettingsModel.Conversions = Convert.ToInt32(dataRow["Conversions"].ToString());
                   


                }
            }
            return cCMCSettingsModel;


        }
        
        public CCMCSettingsModel CCMCReportData(int id,string FromDate,string ToDate)
        {
            CCMCSettingsModel cCMCSettingsModel = new CCMCSettingsModel();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMC_GetReportData";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TeamId", id));
            powerDAL.AddParameter(new SqlParameter("@FromDate", FromDate));
            powerDAL.AddParameter(new SqlParameter("@ToDate", ToDate));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new CCMCSettingsModel();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    cCMCSettingsModel.Calls = Convert.ToInt32(dataRow["TotalCalls"].ToString());
                    cCMCSettingsModel.Meating = Convert.ToInt32(dataRow["TotalMeetings"].ToString());
                    cCMCSettingsModel.ClientRegistrations = Convert.ToInt32(dataRow["TotalNewClients"].ToString());
                    cCMCSettingsModel.Conversions = Convert.ToInt32(dataRow["TotalConverted"].ToString());
                   


                }
            }
            return cCMCSettingsModel;


        }

        public DataTable GetDetailFollowups(int ProcedureType,string Type, int TeamId,string FormDate,string ToDate)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCCMCReports_GetFollowupDetail";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@Type", Type));
            powerDAL.AddParameter(new SqlParameter("@ProcedureType", ProcedureType));
            powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));
            powerDAL.AddParameter(new SqlParameter("@FromDate", FormDate));
            powerDAL.AddParameter(new SqlParameter("@ToDate", ToDate));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new DataTable();
            }

            return datatable;
        }

    }
}