using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class TaskRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public TaskRepository()
        {

        }
        public bool TaskDelete(int id, int UserId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTask_Delete";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("TaskId", id));
                powerDAL.AddParameter(new SqlParameter("UserId", UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }
        public bool UpdateTask(TaskModel task)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spTask_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@TaskId", task.TaskId));
            powerDAL.AddParameter(new SqlParameter("@TaskName", task.TaskName));
            powerDAL.AddParameter(new SqlParameter("@AssignedTo", task.AssignedTo));
            powerDAL.AddParameter(new SqlParameter("@Category", task.Category));
            powerDAL.AddParameter(new SqlParameter("@DueDate", task.DueDate));
            powerDAL.AddParameter(new SqlParameter("@Progress", task.Progress));
            powerDAL.AddParameter(new SqlParameter("@Status", task.Status));
            powerDAL.AddParameter(new SqlParameter("@Priority", task.Priority));
            powerDAL.AddParameter(new SqlParameter("@RelatedTo", task.RelatedTo));
            powerDAL.AddParameter(new SqlParameter("@Details", task.Details));
            powerDAL.AddParameter(new SqlParameter("@UserId", task.UserId));
            
            return powerDAL.Execute();



        }
        public DataTable TaskGetAll()
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spTask_GetAll";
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

        public TaskModel TaskGetById(int id)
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
                    return new TaskModel();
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
                return task;

            }
            catch
            {
                throw;
            }
        }
        public bool Insert(TaskModel task)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spTask_Add";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@TaskName", task.TaskName));
            powerDAL.AddParameter(new SqlParameter("@AssignedTo", task.AssignedTo));
            powerDAL.AddParameter(new SqlParameter("@Category", task.Category));
            powerDAL.AddParameter(new SqlParameter("@DueDate", task.DueDate));
            powerDAL.AddParameter(new SqlParameter("@Progress", task.Progress));
            powerDAL.AddParameter(new SqlParameter("@Status", task.Status));
            powerDAL.AddParameter(new SqlParameter("@Priority", task.Priority));
            powerDAL.AddParameter(new SqlParameter("@RelatedTo", task.RelatedTo));
            powerDAL.AddParameter(new SqlParameter("@Details", task.Details));
            powerDAL.AddParameter(new SqlParameter("@UserId", task.UserId));

            return powerDAL.Execute();



        }


    }
   
}