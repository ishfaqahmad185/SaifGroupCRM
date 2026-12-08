using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;

namespace BLL
{
    public class GenericDDLRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public GenericDDLRepository()
        {

        }
        public  DataTable ProjectDDL()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCompanies_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }

        public DataTable ProjectGetAllUnLinkDDL()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spProject_GetAllUnLink";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }  
        
        public DataTable FacebookPageGetAllUnLinkDDL()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFacebookPage_GetAllUnLink";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }
        public  DataTable StatusGetAll()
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
        
        public  DataTable ColdCallingStatusGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCallingStatus_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;


        }
        public DataTable RoleGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spRoles_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;

           
            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;

       
        }
        public DataTable FollowUpStatusGetAll()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFollowUpStatus_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if(datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;
        
        }
        public DataTable ColdCallingFollowUpStatusGetAll()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spColdCalling_FollowupStatus";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if(datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;
        
        }
        public DataTable FollowUpTypeGetAll()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spFollowUpType_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;

            datatable = powerDAL.Fetch(datatable);
            if(datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;
        }
        public DataTable TeamLeadRole()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_AssignToTeamLead";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if(datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        } 
        public DataTable HODRole()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_AssignToHOD";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if(datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }
        public DataTable NormalUserRole()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_AssignToTeamMember";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if(datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        } 
        
        public DataTable TeamLeadGetAll()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_TeamLead";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if(datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }
        public DataTable TeamNameFollowUpType()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_TeamName";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }

        public DataTable TeamNameTask()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_TeamName";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);

            if (datatable == null)
            {
                datatable = new DataTable();
            }
            return datatable;

        }
        public DataTable ClientNameFollowUpType()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_ClientNamee";
            powerDAL.RequestType = CommandType.StoredProcedure;
            datatable = powerDAL.Fetch(datatable);
            
                if(datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }

        public DataTable TaskAssignedToGetAll()
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTaskAssignedTo_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;
                datatable = powerDAL.Fetch(datatable);
            
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }
           
        public DataTable TaskCategoryGetAll()
        {
           
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTaskCategory_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;
                datatable = powerDAL.Fetch(datatable);
            
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }
           
        


        public DataTable TaskStatusGetAll()
        {
           
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTaskStatus_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;

                datatable = powerDAL.Fetch(datatable);
            
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                return datatable;
            
        }
           
       


        public DataTable TaskPriorityGetAll()
        {
            
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTaskPriority_GetAll";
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
