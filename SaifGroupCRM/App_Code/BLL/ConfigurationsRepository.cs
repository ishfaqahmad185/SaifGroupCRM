using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using CRM.Models;
using System.Configuration;
using SaifGroupCRM.Models;

namespace SaifGroupCRM.App_Code.BLL
{
    public class ConfigurationsRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        //public DataTable ConfigurationsGetAll(int UserId)
        //{

        //    powerDAL.ClearParameters();
        //    powerDAL.RequestText = "sp_GetAllConfigurationsData";
        //    powerDAL.RequestType = CommandType.StoredProcedure;
        //    powerDAL.AddParameter(new SqlParameter("@UserId", UserId));


        //    datatable = powerDAL.Fetch(datatable);
        //    if (datatable == null)
        //    {
        //        datatable = new DataTable();
        //    }
        //    return datatable;


        //}

        public CrmConfigurationsModal ConfigurationsGetAll( )
        {
            CrmConfigurationsModal crmConfigurationsModal = new CrmConfigurationsModal();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "sp_GetAllConfigurationsData";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new CrmConfigurationsModal();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    crmConfigurationsModal.CrmConfigurationsId = Convert.ToInt32(dataRow["CrmConfigurationsId"].ToString());
                    crmConfigurationsModal.IsPremium = Convert.ToBoolean(dataRow["IsPremium"].ToString());
                    crmConfigurationsModal.Leads = Convert.ToBoolean(dataRow["Leads"].ToString());
                    crmConfigurationsModal.ColdCallings = Convert.ToBoolean(dataRow["ColdCallings"].ToString());
                    crmConfigurationsModal.Inventory = Convert.ToBoolean(dataRow["Inventory"].ToString());
                    crmConfigurationsModal.FollowUps = Convert.ToBoolean(dataRow["FollowUps"].ToString());
                    



                }
            }
            return crmConfigurationsModal;


        }
        public bool UpdateConfigurations(CrmConfigurationsModal crmConfigurationsModal)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "sp_CrmConfigurations_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            //powerDAL.AddParameter(new SqlParameter("@CrmConfigurationsId", crmConfigurationsModal.CrmConfigurationsId));
            powerDAL.AddParameter(new SqlParameter("@Leads", crmConfigurationsModal.Leads));
            powerDAL.AddParameter(new SqlParameter("@Inventory", crmConfigurationsModal.Inventory));
            powerDAL.AddParameter(new SqlParameter("@ColdCallings", crmConfigurationsModal.ColdCallings));
            powerDAL.AddParameter(new SqlParameter("@FollowUps", crmConfigurationsModal.FollowUps));
            powerDAL.AddParameter(new SqlParameter("@IsPremium", crmConfigurationsModal.IsPremium));



           
            return powerDAL.Execute();

        }


        public DataTable IntegrationsGetAll(int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "sp_CrmIntegrations_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }

        public bool UpdateIntegrations(CrmIntegrations crmIntegrations)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "sp_CrmIntegrations_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            //powerDAL.AddParameter(new SqlParameter("@CrmConfigurationsId", crmConfigurationsModal.CrmConfigurationsId));
            powerDAL.AddParameter(new SqlParameter("@FbIntegration", crmIntegrations.FbIntegration));
            powerDAL.AddParameter(new SqlParameter("@WhatsAppIntegation", crmIntegrations.WhatsAppIntegation));
            powerDAL.AddParameter(new SqlParameter("@GoogleAdsIntegration", crmIntegrations.GoogleAdsIntegration));
            powerDAL.AddParameter(new SqlParameter("@WordPressIntegration", crmIntegrations.WordPressIntegration));
            powerDAL.AddParameter(new SqlParameter("@CustomWebsiteIntegration", crmIntegrations.CustomWebsiteIntegration));
            powerDAL.AddParameter(new SqlParameter("@TypeOfFormsIntegration", crmIntegrations.TypeOfFormsIntegration));
           




            return powerDAL.Execute();

        }
    }
}