using BLL;
using CRM.Model;
using CRM.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace CRM.App_Code.BLL
{
    public class AppRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        UserRepository userRepository = new UserRepository();
        User user = new User();

        TeamRepository TeamRepository = new TeamRepository();
        Team Team = new Team();

        FollowUpRepository followUp = new FollowUpRepository();
        FollowUp FollowUp = new FollowUp();

        #region Clients

        public bool InsertClientFromApp(int ClientId, string ClientFirstName, string ClientLastName,
            string DisplayName, string ClientMail, string ClientContact, string WhatsappContact, int UserId
            , int StatusId, string StatusName, int AssignTo, string AssignName, string CompanyName, string Designation
            , string Email, string PhoneNo, string RoleName, DateTime sysTime)
        {


            user.ClientId = ClientId;
            user.ClientFirstName = ClientFirstName;
            user.ClientLastName = ClientLastName;
            user.DisplayName = DisplayName;
            user.ClientMail = ClientMail;
            user.ClientContact = ClientContact;
            user.WhatsappContact = WhatsappContact;
            user.UserId = UserId;
            user.StatusId = StatusId;
            user.StatusName = StatusName;
            user.AssignTo = AssignTo;
            user.AssignName = AssignName;
            user.CompanyName = CompanyName;
            user.Designation = Designation;
            user.Email = Email;
            user.PhoneNo = PhoneNo;
            user.RoleName = RoleName;
            user.sysTime = sysTime;

             userRepository.Insert(user);
            return true;


        }

        public bool UpdateClientFromApp(int ClientId, string ClientFirstName, string ClientLastName,
            string DisplayName, string ClientMail, string ClientContact, string WhatsappContact, int UserId
            , int StatusId, string StatusName, int AssignTo, string AssignName, string CompanyName, string Designation
            , string Email, string PhoneNo, string RoleName, DateTime sysTime)
        {


            user.ClientId = ClientId;
            user.ClientFirstName = ClientFirstName;
            user.ClientLastName = ClientLastName;
            user.DisplayName = DisplayName;
            user.ClientMail = ClientMail;
            user.ClientContact = ClientContact;
            user.WhatsappContact = WhatsappContact;
            user.UserId = UserId;
            user.StatusId = StatusId;
            user.StatusName = StatusName;
            user.AssignTo = AssignTo;
            user.AssignName = AssignName;
            user.CompanyName = CompanyName;
            user.Designation = Designation;
            user.Email = Email;
            user.PhoneNo = PhoneNo;
            user.RoleName = RoleName;
            user.sysTime = sysTime;
            return userRepository.UpdateClient(user);
        }

        public bool DeleteClientFromApp(int clientId)
        {
            
            return userRepository.Delete(clientId);
        }

        public string GetClientsApp()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spSelect_Clients";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "no record found";
            }
            var Json_dataNew = JsonConvert.SerializeObject(datatable);
            return Json_dataNew;
        }


        public string ClientGetById(int id)
        {
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClient_GetById";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "no record found";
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
                    user.sysTime = Convert.ToDateTime(dataRow["CreatedAt"].ToString());
                    user.AssignTo = Convert.ToInt32(dataRow["AssignTo"].ToString());

                }
            }
            var json_newdata = JsonConvert.SerializeObject(datatable);
            return json_newdata;


        }
        #endregion

        #region Activities
        public string ActivityGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spActivity_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);

            var json_newData = JsonConvert.SerializeObject(datatable);
            if (json_newData == "[]")
            {
                return "No record found";
            }
            return json_newData;


        }
        public string ActivityGetAllByclientId(ActivitiesLog activities)
        {

            powerDAL.ClearParameters();

            powerDAL.RequestText = "spActivity_GetAllByClientId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@clientId", activities.ClientId));


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "no record found";
            }
            var json_newData = JsonConvert.SerializeObject(datatable);
            return json_newData;


        }

        #endregion

        #region Follow Up's
        public string FollowUpGetAll()
        {
            //FollowUpRepository followUp = new FollowUpRepository();
            //DataTable dataTable = new DataTable();
            //dataTable = followUp.FollowUpGetAll();

            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spSelect_FollowUp";
                powerDAL.RequestType = CommandType.StoredProcedure;


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
                var Json_dataNew = JsonConvert.SerializeObject(datatable);
                return Json_dataNew;

            }
            catch
            {
                throw;
            }
        }

        public bool InsertFollowUpFromApp(int ClientId, int TeamId, int FollowupType,
            DateTime FollowUpDate, DateTime FollowUpTime, string Message,
            string Details, int Status, int UserId, int StatusId, string StatusName)
        {
            FollowUp.ClientId = ClientId;
            FollowUp.TeamId = TeamId;
            FollowUp.FollowupType = FollowupType;
            FollowUp.FollowUpDate = FollowUpDate;
            FollowUp.FollowUpTime = FollowUpTime;
            FollowUp.Message = Message;
            FollowUp.Details = Details;
            FollowUp.Status = Status;
            FollowUp.UserId = UserId;
            FollowUp.StatusId = StatusId;
            FollowUp.StatusName = StatusName;
            return followUp.Insert(FollowUp);

        }

        public bool updateFollowUpFromApp(int FollowupId, int ClientId, int TeamId,
            int FollowupType, DateTime FollowUpDate, DateTime FollowUpTime, string Message,
            string Details, int Status, int UserId, int StatusId, string StatusName)
        {
            FollowUp.FollowupId = FollowupId;
            FollowUp.ClientId = ClientId;
            FollowUp.TeamId = TeamId;
            FollowUp.FollowupType = FollowupType;
            FollowUp.FollowUpDate = FollowUpDate;
            FollowUp.FollowUpTime = FollowUpTime;
            FollowUp.Message = Message;
            FollowUp.Details = Details;
            FollowUp.Status = Status;
            FollowUp.UserId = UserId;
            FollowUp.StatusId = StatusId;
            FollowUp.StatusName = StatusName;
            return followUp.UpdateFollowUp(FollowUp);
        }


        public bool UpdateFollowUpStatusFromApp(int FollowupId, int StatusId, int UserId)
        {
            return followUp.UpdateStatus(FollowupId, StatusId, UserId);
        }

        public string FollowUpGetById(int id)
        {
            FollowUp followUp = new FollowUp();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spFollowUp_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@FollowupId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "No Data Found";
                }

                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        followUp.FollowupId = Convert.ToInt32(dataRow["FollowupId"].ToString());
                        followUp.ClientId = Convert.ToInt32(dataRow["ClientId"].ToString());
                        followUp.TeamId = Convert.ToInt32(dataRow["TeamId"].ToString());
                        followUp.FollowupType = Convert.ToInt32(dataRow["FollowupType"].ToString());
                        followUp.FollowUpDate = Convert.ToDateTime(dataRow["FollowUpDate"].ToString());
                        followUp.FollowUpTime = Convert.ToDateTime(dataRow["FollowUpTime"].ToString());
                        followUp.Message = dataRow["Message"].ToString();
                        followUp.Status = Convert.ToInt32(dataRow["Status"].ToString());
                        followUp.Details = dataRow["Details"].ToString();
                        followUp.StatusName = dataRow["StatusName"].ToString();


                    }
                }
                var Json_dataNew = JsonConvert.SerializeObject(datatable);
                return Json_dataNew;

            }
            catch
            {
                throw;
            }
        }

        public bool FollowUpDeleteFromApp(int id, int UserId)
        {
            return followUp.FollowUpsDelete(id, UserId);
        }

        #endregion

        #region Team

        public bool InsertTeamFromApp(string FirstName, string LastName, string Designation,
            string Email, string PhoneNo, string WhatsappNo, string CompanyName, int RoleId, string Password,
            int UserId)
        {
            Team.FirstName = FirstName;
            Team.LastName = LastName;
            Team.Designation = Designation;
            Team.Email = Email;
            Team.PhoneNo = PhoneNo;
            Team.WhatsappNo = WhatsappNo;
            Team.CompanyName = CompanyName;
            Team.RoleId = RoleId;
            Team.Password = Password;
            Team.UserId = UserId;
            return TeamRepository.Insert(Team);
        }
        public bool UpdateTeamFromApp(int TeamId, string FirstName, string LastName, string Designation,
            string Email, string PhoneNo, string WhatsappNo, string CompanyName, int RoleId, string Password,
            int UserId)
        {
            Team.TeamId = TeamId;
            Team.FirstName = FirstName;
            Team.LastName = LastName;
            Team.Designation = Designation;
            Team.Email = Email;
            Team.PhoneNo = PhoneNo;
            Team.WhatsappNo = WhatsappNo;
            Team.CompanyName = CompanyName;
            Team.RoleId = RoleId;
            Team.Password = Password;
            Team.UserId = UserId;
            return TeamRepository.UpdateManageTeam(Team);
        }
        public string ManageTeamGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spSelect_ManageTeam";
                powerDAL.RequestType = CommandType.StoredProcedure;


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "No record found";
                }
                var Json_newData = JsonConvert.SerializeObject(datatable);
                return Json_newData;

            }
            catch
            {
                throw;
            }
        }
        public string ManageTeamGetById(int id)
        {
            Team team = new Team();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spManageTeam_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@TeamId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "no record found";
                }
                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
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

                    }
                }
                var json_data = JsonConvert.SerializeObject(datatable);
                return json_data;

            }
            catch
            {
                throw;
            }
        }
        public string ManageTeamGetByEmail(string Email)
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
                return "No REcord found";
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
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

                }
            }

            var json_newdata = JsonConvert.SerializeObject(datatable);
            return json_newdata;


        }
        #endregion

        #region Companies

        public string CompaniesGetAll()
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCompanies_GetAll";
            powerDAL.RequestType = CommandType.StoredProcedure;


            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "No record found ";
            }
            var json_data = JsonConvert.SerializeObject(datatable);
            return json_data;


        }

        public string CompaniesGetById(int id)
        {
            Company company = new Company();
            DataTable datatable = new DataTable();

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCompanies_GetById";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@CompanyId", id));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return "no record found";
            }
            else
            {
                foreach (DataRow dataRow in datatable.Rows)
                {
                    company.CompanyId = Convert.ToInt32(dataRow["CompanyId"].ToString());
                    company.CompanyName = dataRow["CompanyName"].ToString();
                    company.CompanyTitle = dataRow["CompanyTitle"].ToString();
                    company.CompanyPhone = dataRow["CompanyPhone"].ToString();
                    company.CompanyWebsite = dataRow["CompanyWebsite"].ToString();
                    company.CompanyLinkedin = dataRow["CompanyLinkedin"].ToString();
                    company.CompanyFacebook = dataRow["CompanyFacebook"].ToString();
                    company.CompanyTwitter = dataRow["CompanyTwitter"].ToString();
                    company.CompanyEmail = dataRow["CompanyEmail"].ToString();
                    company.CompanyAddress = dataRow["CompanyAddress"].ToString();
                    company.CompanyJoiningDate = Convert.ToDateTime(dataRow["CompanyJoiningDate"].ToString());
                    company.CompanyDescription = dataRow["CompanyDescription"].ToString();


                }
            }
            var json_data = JsonConvert.SerializeObject(datatable);

            return json_data;


        }
        #endregion

        #region tasks

        public string TaskGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTask_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "No Record found";
                }
                var json_data = JsonConvert.SerializeObject(datatable);
                return json_data;

            }
            catch
            {
                throw;
            }
        }

        public string TaskGetById(int id)
        {
            TaskModel task = new TaskModel();
            DataTable datatable = new DataTable();
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTask_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@TaskId", id));

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "no record found";
                }

                else
                {
                    foreach (DataRow dataRow in datatable.Rows)
                    {
                        task.TaskId = Convert.ToInt32(dataRow["TaskId"].ToString());
                        task.TaskName = dataRow["TaskName"].ToString();
                        task.AssignedTo = Convert.ToInt32(dataRow["AssignedTo"].ToString());
                        task.Category = Convert.ToInt32(dataRow["Category"].ToString());
                        task.DueDate = Convert.ToDateTime(dataRow["DueDate"].ToString());
                        task.Progress = dataRow["Progress"].ToString();
                        task.Status = Convert.ToInt32(dataRow["Status"].ToString());
                        task.Priority = Convert.ToInt32(dataRow["Priority"].ToString());
                        task.RelatedTo = dataRow["RelatedTo"].ToString();
                        task.Details = dataRow["Details"].ToString();
                    }
                }
                var json_data = JsonConvert.SerializeObject(datatable);
                return json_data;

            }
            catch
            {
                throw;
            }
        }
        #endregion

        #region assign to 

        public string HODandNormalUserGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spAssignUser_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;

                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    return "No record found";
                }
                var json_Data = JsonConvert.SerializeObject(datatable);
                return json_Data;
            }
            catch
            {

                throw;
            }
        }

        #endregion


    }
}