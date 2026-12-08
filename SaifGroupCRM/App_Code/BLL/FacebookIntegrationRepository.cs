using CRM.Model;
using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class FacebookIntegrationRepository
    {
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public  bool Insert(string FacebookPageId, string FacebookPageName, string FacebookPageToken,string FacebookUserId,string FacebookUserAccessToken,int CrBy)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFacebookIntegrationInsert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@FacebookPageId", FacebookPageId));
            powerDAL.AddParameter(new SqlParameter("@FacebookPageName", FacebookPageName));
            powerDAL.AddParameter(new SqlParameter("@FacebookPageToken", FacebookPageToken));
            powerDAL.AddParameter(new SqlParameter("@FacebookUserId", FacebookUserId));
            powerDAL.AddParameter(new SqlParameter("@FacebookUserAccessToken", FacebookUserAccessToken));
            powerDAL.AddParameter(new SqlParameter("@CreatedBy", CrBy));
           

            return powerDAL.Execute();



        } 
        public  bool DeleteIntegration(string FacebookUserId,int CrBy)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFacebookIntegrations_DeleteDataById";
            powerDAL.RequestType = CommandType.StoredProcedure;

           
            powerDAL.AddParameter(new SqlParameter("@FacebookUserId", FacebookUserId));
            powerDAL.AddParameter(new SqlParameter("@CreatedBy", CrBy));
           

            return powerDAL.Execute();



        }

        public bool IntegrationSubscribeApp(int integrationId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFacebookIntegrations_UpdateSubscribeApp";
            powerDAL.RequestType = CommandType.StoredProcedure;


            powerDAL.AddParameter(new SqlParameter("@IntegrationId", integrationId));
      


            return powerDAL.Execute();



        }
        public IEnumerable<FacebookIntegration> FacebookIntegrationGetByUserId(int UserId)
        {
            List<FacebookIntegration> facebookIntegrationsList = new List<FacebookIntegration>();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFacebookIntegration_GetByUserId";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return  new List<FacebookIntegration>();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    FacebookIntegration facebookIntegration = new FacebookIntegration();
                    facebookIntegration.FacebookIntegrationId = Convert.ToInt32(dataRow["FacebookIntegrationId"].ToString());
                    facebookIntegration.FacebookPageId = dataRow["FacebookPageId"].ToString();
                    facebookIntegration.FacebookPageName = dataRow["FacebookPageName"].ToString();
                    facebookIntegration.FacebookPageToken = dataRow["FacebookPageToken"].ToString();
                    facebookIntegration.FacebookUserId = dataRow["FacebookUserId"].ToString();
                    facebookIntegration.FacebookUserAccessToken = dataRow["FacebookUserAccessToken"].ToString();
                    facebookIntegration.CreatedBy = Convert.ToInt32(dataRow["CreatedBy"].ToString());
                    facebookIntegration.SubscribeApp = Convert.ToBoolean(dataRow["SubscribeApp"]);
                  
                    facebookIntegrationsList.Add(facebookIntegration);
                }
            }
            return facebookIntegrationsList;


        }

        public FacebookIntegration FacebookIntegrationGetById(string id)
        {
            FacebookIntegration team = new FacebookIntegration();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spFacebookIntegration_GetByPageId";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@PageId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return new FacebookIntegration();
                }
                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        team.FacebookIntegrationId = Convert.ToInt32(dataRow["FacebookIntegrationId"].ToString());
                        team.FacebookPageId = dataRow["FacebookPageId"].ToString();
                        team.FacebookPageName = dataRow["FacebookPageName"].ToString();
                        team.FacebookPageToken = dataRow["FacebookPageToken"].ToString();
                        team.FacebookUserId = dataRow["FacebookUserId"].ToString();
                        team.FacebookUserAccessToken = dataRow["FacebookUserAccessToken"].ToString();
                       
                    }
                }
                return team;

            }
            catch
            {
                throw;
            }
        }

        public bool FbPageLinkToProjectsInsert(int ProjectId, string FacebookPageId, int CrBy)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFbPageLinkToProjects_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ProjectId",ProjectId ));
            powerDAL.AddParameter(new SqlParameter("@FacebookPageId", FacebookPageId));
            powerDAL.AddParameter(new SqlParameter("@UserId", CrBy));
   


            return powerDAL.Execute();



        } 
        
        public bool FbPageLinkToProjectsDelete(int ProjectFbPageId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFbPageLinkToProjects_Delete";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ProjectFbPageId", ProjectFbPageId));
            
   


            return powerDAL.Execute();



        }

        public DataTable GetAllLinkProject()
        {
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFbPageLinkToProjects_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;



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

    }
}