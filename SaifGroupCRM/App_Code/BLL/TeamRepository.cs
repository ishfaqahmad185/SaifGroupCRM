using CRM.Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;



namespace BLL
{
    public class TeamRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public TeamRepository()
        {


        }

        public bool Delete(Team team)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spDelete_Team";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("TeamId", team.TeamId));
                powerDAL.AddParameter(new SqlParameter("UserId", team.UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }
        public bool Insert(Team team)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAdd_Team";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@FirstName", team.FirstName));
            powerDAL.AddParameter(new SqlParameter("@LastName", team.LastName));
            powerDAL.AddParameter(new SqlParameter("@Designation", team.Designation));
            powerDAL.AddParameter(new SqlParameter("@Email", team.Email));
            powerDAL.AddParameter(new SqlParameter("@PhoneNo", team.PhoneNo));
            powerDAL.AddParameter(new SqlParameter("@WhatsappNo", team.WhatsappNo));
            powerDAL.AddParameter(new SqlParameter("@CompanyName", team.CompanyName));
            powerDAL.AddParameter(new SqlParameter("@RoleId", team.RoleId));
            powerDAL.AddParameter(new SqlParameter("@Password", team.Password));
            powerDAL.AddParameter(new SqlParameter("@UserId", team.UserId));
            powerDAL.AddParameter(new SqlParameter("@IsSupuser", team.IsSuperUser));

            return powerDAL.Execute();



        }

        public DataTable ManageTeamGetAll(int RoleId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spSelect_ManageTeam";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@RoleId", RoleId));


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
        
        public DataTable GetAllDeletedTeamMember()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTeam_GetAllDeletedTeamMember";
                powerDAL.RequestType = CommandType.StoredProcedure;
               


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

        public DataTable TeamMemberGetByTeamId(int TeamId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTeamMemberGetByTeamId";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));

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
        public bool UpdateManageTeam(Team team)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spUpdate_Team";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", team.TeamId));
            powerDAL.AddParameter(new SqlParameter("@FirstName", team.FirstName));
            powerDAL.AddParameter(new SqlParameter("@LastName", team.LastName));
            powerDAL.AddParameter(new SqlParameter("@Designation", team.Designation));
            powerDAL.AddParameter(new SqlParameter("@Email", team.Email));
            powerDAL.AddParameter(new SqlParameter("@PhoneNo", team.PhoneNo));
            powerDAL.AddParameter(new SqlParameter("@WhatsappNo", team.WhatsappNo));
            powerDAL.AddParameter(new SqlParameter("@CompanyName", team.CompanyName));
            powerDAL.AddParameter(new SqlParameter("@RoleId", team.RoleId));
            powerDAL.AddParameter(new SqlParameter("@UserId", team.UserId));
            powerDAL.AddParameter(new SqlParameter("@IsSupuser", team.IsSuperUser));

            return powerDAL.Execute();





        }

        public bool UpdateTeamProfile(Team team)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spUpdate_TeamProfile";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TeamId", team.TeamId));
            powerDAL.AddParameter(new SqlParameter("@FirstName", team.FirstName));
            powerDAL.AddParameter(new SqlParameter("@LastName", team.LastName));
            powerDAL.AddParameter(new SqlParameter("@Designation", team.Designation));

            powerDAL.AddParameter(new SqlParameter("@PhoneNo", team.PhoneNo));
            powerDAL.AddParameter(new SqlParameter("@WhatsappNo", team.WhatsappNo));
            powerDAL.AddParameter(new SqlParameter("@CompanyName", team.CompanyName));

            powerDAL.AddParameter(new SqlParameter("@UserId", team.UserId));
            return powerDAL.Execute();





        }

        public List<Team> GetAllAdminAndSuperUser()
        {
            List<Team> teamList = new List<Team>();
            DataTable datatable = new DataTable();


            powerDAL.ClearParameters();
            powerDAL.RequestText = "spManageTeam_GetAllAdminAndSuperUser";
            powerDAL.RequestType = CommandType.StoredProcedure;



            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new List<Team>();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    teamList.Add(BindTeam(dataRow));
                }
                return teamList;
            }

        }
        public Team ManageTeamGetById(int id)
        {
            Team team = new Team();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spManageTeam_GetById";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TeamId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new Team();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    team = BindTeam(dataRow);
                }

                return team;
            }



        }
        public Team ManageTeamGetByEmail(string Email)
        {
            Team team = new Team();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spManageTeam_GetByEmail";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@Email", Email));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new Team();
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    team = BindTeam(dataRow);
                }

                return team;
            }



        }

        private Team BindTeam(DataRow dataRow)
        {
            Team team = new Team();

            team.TeamId = Convert.ToInt32(dataRow["TeamId"].ToString());
            team.FirstName = dataRow["FirstName"].ToString();
            team.LastName = dataRow["LastName"].ToString();
            team.Designation = dataRow["Designation"].ToString();
            team.Email = dataRow["Email"].ToString();
            team.PhoneNo = dataRow["PhoneNo"].ToString();
            team.WhatsappNo = dataRow["WhatsappNo"].ToString();
            team.CompanyName = dataRow["CompanyName"].ToString();
            team.RoleId = Convert.ToInt32(dataRow["RoleId"].ToString());
            team.Password = dataRow["Password"].ToString();
            team.IsSuperUser = Convert.ToBoolean(dataRow["IsSuperUser"]);


            return team;
        }

        public IEnumerable<Team> TeamMemberGetByTeamLeadId(int TeamId)
        {
            List<Team> teamlist = new List<Team>();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spTeamMemberGetByTeamLeadId";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return teamlist;
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    Team team = new Team();
                    team.TeamId = Convert.ToInt32(dataRow["TeamId"].ToString());
                    team.FirstName = dataRow["TeamName"].ToString();
                    team.Email = dataRow["Email"].ToString();
                    team.PhoneNo = dataRow["PhoneNo"].ToString();
                    team.IsSuperUser = Convert.ToBoolean(dataRow["IsSuperUser"]);

                    teamlist.Add(team);
                }
            }
            return teamlist;


        }
        public bool InsertAssignedToHOD(int HODID, int NormalUserId, int userId)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAdd_AssignTo";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TeamLeadId", HODID));
            powerDAL.AddParameter(new SqlParameter("@TeamMemberId", NormalUserId));
            powerDAL.AddParameter(new SqlParameter("@UserId", userId));


            return powerDAL.Execute();
        }

        public DataTable HODandNormalUserGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spAssignUser_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;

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

        public DataTable HODandTeamLeadGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spAssignUserHOD_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;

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
        public bool AssignToDelete(int AssignId, int UserId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spDelete_AssignTo";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("AssignId", AssignId));
                powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }

        public bool UpdateTeamPassword(int TeamId, string Password)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTeam_UpdatePassword";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@TeamId", TeamId));
                powerDAL.AddParameter(new SqlParameter("@Password", Password));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }


    }
}