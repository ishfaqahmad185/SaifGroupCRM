using System;
using System.Data;
using System.Data.SqlClient;

using CRM.Models;
using ExtensionMethods;

namespace BLL
{
    public class UserRepository
    {
        

        // private DBHelper _dbHelper = null;

        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public UserRepository()
        {

        }
        public bool Delete(int id)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spDelete_Client";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@ClientId", id));
                return powerDAL.Execute();


            }
            catch (Exception ex)
            {
                return false;
            }
        }
        public int Insert(User user)
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spAdd_Client";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@ClientFirstName", user.ClientFirstName));
                powerDAL.AddParameter(new SqlParameter("@ClientLastName", user.ClientLastName));
                powerDAL.AddParameter(new SqlParameter("@DisplayName", user.DisplayName));
                powerDAL.AddParameter(new SqlParameter("@ProjectId", user.ProjectId));
                powerDAL.AddParameter(new SqlParameter("@ClientMail", user.ClientMail));
                powerDAL.AddParameter(new SqlParameter("@ClientContact", user.ClientContact));
                powerDAL.AddParameter(new SqlParameter("@WhatsappContact", user.WhatsappContact));
                powerDAL.AddParameter(new SqlParameter("@AssignTo", user.AssignTo));
                powerDAL.AddParameter(new SqlParameter("@UserId", user.UserId));
                powerDAL.AddParameter(new SqlParameter("@ClientMail2", user.ClientMail2));
                powerDAL.AddParameter(new SqlParameter("@ClientContact2", user.ClientContact2));
                powerDAL.AddParameter(new SqlParameter("@AddedFromLeads", user.AddedFromLeads));
                powerDAL.AddParameter(new SqlParameter("@Address", user.Address));
                powerDAL.AddParameter(new SqlParameter("@CreatedTime", user.CreatedTime));
                powerDAL.AddParameter(new SqlParameter("@LeadId", user.LeadId));
                powerDAL.AddParameter(new SqlParameter("@AddFrom", user.AddedFrom));
                
                powerDAL.AddParameter(new SqlParameter("@Remarks", user.Remarks));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                if (datatable.Rows.Count > 0)
                    return Convert.ToInt32(datatable.Rows[0]["ClientId"].ToString());
                else
                    return -1;
            
          
            
               



            

            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }


        public int GetTotalCount(int AssignTo)
        {
            int count = 0;

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_TotalUnAssign";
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

        public bool UpdateClient(User user)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClients_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ClientId", user.ClientId));
            powerDAL.AddParameter(new SqlParameter("@ProjectId", user.ProjectId));
            powerDAL.AddParameter(new SqlParameter("@ClientFirstName", user.ClientFirstName));
            powerDAL.AddParameter(new SqlParameter("@ClientLastName", user.ClientLastName));
            powerDAL.AddParameter(new SqlParameter("@DisplayName", user.DisplayName));
            powerDAL.AddParameter(new SqlParameter("@ClientMail", user.ClientMail));
            powerDAL.AddParameter(new SqlParameter("@ClientContact", user.ClientContact));
            powerDAL.AddParameter(new SqlParameter("@ClientContact2", user.ClientContact2));
            powerDAL.AddParameter(new SqlParameter("@WhatappContact", user.WhatsappContact));
            powerDAL.AddParameter(new SqlParameter("@AssignTo", user.AssignTo));
            powerDAL.AddParameter(new SqlParameter("@UserId", user.UserId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", user.Remarks));
            return powerDAL.Execute();




           
        }
        public bool UpdateStatus(int ClientId,int StatusId , int UserId,string Remarks)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClients_StatusUpdate";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));
            powerDAL.AddParameter(new SqlParameter("@StatusId", StatusId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            return powerDAL.Execute();





        }
        public bool ChangeProjectInBluk(int projectId, string listClientId, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_ChangeProjectInBluk";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ProjectId", projectId));
            powerDAL.AddParameter(new SqlParameter("@InventoryIdList", listClientId));
            powerDAL.AddParameter(new SqlParameter("@UpdatedBy", UserId));
            return powerDAL.Execute();





        }

        public bool TransferClientsManual(int TransferFrom,int TransferTo,string Remarks, string listClientId, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_TransferInBluk";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TransferFrom", TransferFrom));
            powerDAL.AddParameter(new SqlParameter("@TransferTo", TransferTo));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.AddParameter(new SqlParameter("@InventoryIdList", listClientId));
            powerDAL.AddParameter(new SqlParameter("@UpdatedBy", UserId));
            return powerDAL.Execute();





        }

        public bool TransferClientsByCounts(int TransferFrom, int TransferTo, string Remarks, int count, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_TransferInBlukByCount";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TransferFrom", TransferFrom));
            powerDAL.AddParameter(new SqlParameter("@TransferTo", TransferTo));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.AddParameter(new SqlParameter("@NoOfClients", count));
            powerDAL.AddParameter(new SqlParameter("@UpdatedBy", UserId));
            return powerDAL.Execute();





        }

        public bool UpdateAssignTo(int ClientId, int AssignTo, int UserId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClients_AssignUpdate";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));
            powerDAL.AddParameter(new SqlParameter("@AssignTo", AssignTo));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            return powerDAL.Execute();





        }
        public DataTable ClientsGetAll()
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spSelect_Clients";
                powerDAL.RequestType = CommandType.StoredProcedure;


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;

            
        } 
        
        public DataTable GetAllUnAssignLeads()
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spGetAllUnAssignLeads";
                powerDAL.RequestType = CommandType.StoredProcedure;


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                { 
                    datatable = new DataTable();
                }
        
            return datatable;

            
        }
        public DataTable GetAllLeads()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spGetAllLeads";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
          
            return datatable;


        }
        public DataTable GetAllLostLeads()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spGetAllLostLeads";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
          
            return datatable;


        }

        public DataTable ClientsDDLGetByTeamId(int Id)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClientsDDL_GetByTeamId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", Id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }

            return datatable;


        }
        public DataTable GetAllSuccessLeads()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spGetAllSuccessLeads";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
          

            return datatable;


        }
        public DataTable ClientsGetByTeamId(int TeamId,int StatusId,int PageNo,int PageSize,string ClientName,string ClientContact, int Status, string Facebookpage,int AssignTo,int ProjectId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_ClientsByTeamId";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));
            powerDAL.AddParameter(new SqlParameter("@StatusId", StatusId));
            powerDAL.AddParameter(new SqlParameter("@PageNo", PageNo));
            powerDAL.AddParameter(new SqlParameter("@PageSize", PageSize));
            powerDAL.AddParameter(new SqlParameter("@ClientName", ClientName));
            powerDAL.AddParameter(new SqlParameter("@ClientContactNo", ClientContact));
            powerDAL.AddParameter(new SqlParameter("@Status", Status));
            powerDAL.AddParameter(new SqlParameter("@Facebookpage", Facebookpage));
            powerDAL.AddParameter(new SqlParameter("@AssignTo", AssignTo));
            powerDAL.AddParameter(new SqlParameter("@ProjectId", ProjectId));
            datatable = powerDAL.Fetch(datatable);
            datatable = datatable.DefaultView.ToTable(true);
            if (datatable == null)
            {
                datatable = new DataTable();
            }


            return datatable;


        }  
        
        public DataTable GetExportToExcelClients()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spExportClientsToExcel";
            powerDAL.RequestType = CommandType.StoredProcedure;

           
            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }


            return datatable;


        }
        public User ClientGetById(int id)
        {
            User user = new User();
            DataTable datatable = new DataTable();
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spClient_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@ClientId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return new User();
                }
                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        user.ClientId = Convert.ToInt32(dataRow["ClientId"].ToString());
                        user.ClientFirstName = dataRow["ClientFirstName"].ToString();
                        user.ClientLastName = dataRow["ClientLastName"].ToString();
                        user.DisplayName = dataRow["DisplayName"].ToString();
                        user.ClientMail = dataRow["ClientMail"].ToString();
                        user.ClientContact = dataRow["ClientContact"].ToString();
                        user.WhatsappContact = dataRow["WhatappContact"].ToString();
                        user.StatusId = Convert.ToInt32(dataRow["StatusId"].ToString());
                        user.StatusName = dataRow["StatusName"].ToString();
                        user.AssignName = dataRow["TeamName"].ToString();
                        user.CompanyName = dataRow["CompanyName"].ToString();
                        user.Designation = dataRow["Designation"].ToString();
                        user.Email = dataRow["Email"].ToString();
                        user.PhoneNo = dataRow["PhoneNo"].ToString();
                        user.RoleName = dataRow["RoleName"].ToString();
                        user.IntresetedIn = dataRow["FormName"].ToString()+ " from page ( " + dataRow["PageName"].ToString() + " )";
                        user.Remarks = dataRow["Remarks"].ToString();
                        user.ClientType = dataRow["ClientType"].ToString();
                        user.sysTime =Convert.ToDateTime( dataRow["CreatedAt"].ToString());
                        user.CreatedDate = Convert.ToDateTime(dataRow["CreatedAt"]).ToString("yyyy MMMM, dd hh:mm tt");
                    if (!string.IsNullOrEmpty(dataRow["AssignDate"].ToString()))
                    {
                        user.AssignDate = Convert.ToDateTime(dataRow["AssignDate"]).ToString("dd-MMM-yyyy hh:mm tt");
                    }
                    else
                    {
                        user.AssignDate = "";
                    }
                       
                        user.AssignTo= Convert.ToInt32(dataRow["AssignTo"].ToString());
                        user.ProjectId= Convert.ToInt32(dataRow["ProjectId"].ToString());

                    }
                }
                return user;

            
        }

        public DataTable GetAllUnAssignClients(int AssignTo)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsGetAllUnAssign";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", AssignTo));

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
        
        
        public DataTable GetAllClientsByProjectId(int AssignTo)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsGetAllByProjectId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ProjectId", AssignTo));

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

        public DataTable GetAllClientsByUserId(int AssignTo)
        {
            DataTable datatable = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadsGetAllByLeadsOwner";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@UserId", AssignTo));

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

        public void AddAssignLeadsUser(int leadId, int assignUser, int userId, string Remarks)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeads_UpdateAssignTo";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@LeadId", leadId));
            powerDAL.AddParameter(new SqlParameter("@AssignUser", assignUser));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", Remarks));
            powerDAL.Execute();
        }



        public void LeadShareAdd(int leadId,int shareWith,int shareBy,int userId,string remarks)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spLeadShare_Add";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@LeadId", leadId));
            powerDAL.AddParameter(new SqlParameter("@ShareWith", shareWith));
            powerDAL.AddParameter(new SqlParameter("@ShareBy", shareBy));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
            powerDAL.AddParameter(new SqlParameter("@Remarks", remarks));
            powerDAL.Execute();
        }   
        
        public void ClientTypeUpdate(int clientId,string clientType,int userId)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClientTypeUpdate";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", clientId));
            powerDAL.AddParameter(new SqlParameter("@ClientType", clientType));
        
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));
      
            powerDAL.Execute();
        }

        public int GetProjectByFacebookPageId(string pageId)
        {
            int projectId = 18;
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spGetProjectBy_PageId";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@PageId", pageId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {

            }
            else
            {
                foreach (DataRow row in datatable.Rows)
                {
                    projectId = Convert.ToInt32(row["ProjectId"]);
                }
            }

            return projectId;
        }

        public DataTable ClientsChecKPhoneGetAll(string ContactNo)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClients_CheckPhoneNo";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ContactNo", ContactNo));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }

    }
}
