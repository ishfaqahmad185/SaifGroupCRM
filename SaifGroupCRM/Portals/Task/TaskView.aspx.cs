using BLL;
using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Task
{
    public partial class TaskView : System.Web.UI.Page
    {
        GenericDDLRepository genericDDLRepository = new GenericDDLRepository();
        TaskRepository taskRepository = new TaskRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Title = "Task";
            if (!IsPostBack)
            {
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                LoadAssignedTo();
                LoadCategory();
                LoadStatus();
                LoadPriority();
                GetTaskList();

            }
        }
        private void LoadAssignedTo()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.TeamNameTask();
                ddlAssignedTo.DataSource = dt;
                ddlAssignedTo.DataTextField = "TeamName";
                ddlAssignedTo.DataValueField = "TeamId";
                ddlAssignedTo.DataBind();
                ddlAssignedTo.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlUpdateAssignedTo.DataSource = dt;
                ddlUpdateAssignedTo.DataTextField = "TeamName";
                ddlUpdateAssignedTo.DataValueField = "TeamId";
                ddlUpdateAssignedTo.DataBind();
                ddlUpdateAssignedTo.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        private void LoadCategory()
        {
            try 
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.FollowUpTypeGetAll();
                ddlCategory.DataSource = dt;
                ddlCategory.DataTextField = "FollowupTypeName";
                ddlCategory.DataValueField = "FollowupTypeId";
                ddlCategory.DataBind();
                ddlCategory.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlUpdateCategory.DataSource = dt;
                ddlUpdateCategory.DataTextField = "FollowupTypeName";
                ddlUpdateCategory.DataValueField = "FollowupTypeId";
                ddlUpdateCategory.DataBind();
                ddlUpdateCategory.Items.Insert(0, new ListItem("-Select-", "-1"));


            }
            catch (Exception exp)
            {
                uc_msg.ShowErrorMessage(exp.Message);

            }
        }
        private void LoadStatus()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.TaskStatusGetAll();
                ddlStatus.DataSource = dt;
                ddlStatus.DataTextField = "StatusName";
                ddlStatus.DataValueField = "StatusId";
                ddlStatus.DataBind();
                ddlStatus.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlUpdateStatus.DataSource = dt;
                ddlUpdateStatus.DataTextField = "StatusName";
                ddlUpdateStatus.DataValueField = "StatusId";
                ddlUpdateStatus.DataBind();
                ddlUpdateStatus.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        private void LoadPriority()
        {
            try
            {
                DataTable dt = new DataTable();
                dt = genericDDLRepository.TaskPriorityGetAll();
                ddlPriority.DataSource = dt;
                ddlPriority.DataTextField = "PriorityName";
                ddlPriority.DataValueField = "PriorityId";
                ddlPriority.DataBind();
                ddlPriority.Items.Insert(0, new ListItem("-Select-", "-1"));

                ddlUpdatePriority.DataSource = dt;
                ddlUpdatePriority.DataTextField = "PriorityName";
                ddlUpdatePriority.DataValueField = "PriorityId";
                ddlUpdatePriority.DataBind();
                ddlUpdatePriority.Items.Insert(0, new ListItem("-Select-", "-1"));

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }
        }

        public void GetTaskList()
        {
            Page.Title = "Task";
            TaskModel task = new TaskModel();
            RepeaterTask.DataSource = taskRepository.TaskGetAll();
            RepeaterTask.DataBind();
        }
        protected void btnUpdate_Click(object sender, EventArgs e)
        {

            try
            {

                TaskModel task = new TaskModel();
                task.TaskId = hdnTaskId.Value.ToInt32();
                task.TaskName = txtUpdateTaskname.Text;
                task.AssignedTo = Convert.ToInt32(ddlUpdateAssignedTo.SelectedValue);
                task.Category = Convert.ToInt32(ddlUpdateCategory.SelectedValue);
                task.DueDate = DateTime.ParseExact(txtUpdateDuedate.Text, "dd/MM/yyyy", null);
                task.Progress = txtUpdateProgress.Text;
                task.Status = Convert.ToInt32(ddlUpdateStatus.SelectedValue);
                task.Priority = Convert.ToInt32(ddlUpdatePriority.SelectedValue);
                task.RelatedTo = txtUpdateRelatedTo.Text;
                task.Details = txtUpdateDetail.Text;


                task.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                taskRepository.UpdateTask(task);
                uc_msgUpdateStatus.ShowSuccessfullMessage("Task Updated SuccessFully");
                GetTaskList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseUpdateTaskModal();", true);
                


            }
            catch (Exception exp)
            {

                uc_msgUpdateStatus.ShowErrorMessage(exp.Message);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {

            try
            {

                TaskModel task = new TaskModel();
                task.TaskName = txtTaskName1.Text;
                task.AssignedTo = Convert.ToInt32(ddlAssignedTo.SelectedValue);
                task.Category = Convert.ToInt32(ddlCategory.SelectedValue);
                task.DueDate = DateTime.ParseExact(txtDueDate.Text, "dd/MM/yyyy", null);
                task.Progress = txtProgress2.Text;
                task.Status = Convert.ToInt32(ddlStatus.SelectedValue);
                task.Priority = Convert.ToInt32(ddlPriority.SelectedValue);
                task.RelatedTo = txtRelatedTo.Text;
                task.Details = txtDetail.Text;


                task.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);

                taskRepository.Insert(task);

                txtTaskName1.Text = string.Empty;
                Convert.ToInt32(ddlAssignedTo.SelectedValue);
                Convert.ToInt32(ddlCategory.SelectedValue);
                txtDueDate.Text = string.Empty;
                txtProgress2.Text = string.Empty;
                Convert.ToInt32(ddlStatus.SelectedValue);
                Convert.ToInt32(ddlPriority.SelectedValue);
                txtRelatedTo.Text = string.Empty;
                txtDetail.Text = string.Empty;
                Uc_Msg2.ShowSuccessfullMessage("Task Added SuccessFully");
                GetTaskList();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "CloseModal();", true);




            }
            catch (Exception exp)
            {

                Uc_Msg2.ShowErrorMessage(exp.Message);
            }
        }
        protected void RepeaterTask_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName.ToLower() == "edittask")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    TaskModel task = taskRepository.TaskGetById(id);
                    txtUpdateTaskname.Text = task.TaskName.ToString();
                    ddlUpdateAssignedTo.SelectedValue = task.AssignedTo.ToString();
                    ddlUpdateCategory.SelectedValue = task.Category.ToString();
                    txtUpdateDuedate.Text = task.DueDate.ToString("dd/MM/yyyy");
                    txtUpdateProgress.Text = task.Progress.ToString();
                    ddlUpdateStatus.SelectedValue = task.Status.ToString();
                    ddlUpdatePriority.SelectedValue = task.Priority.ToString();
                    txtUpdateRelatedTo.Text = task.RelatedTo.ToString();
                    txtUpdateDetail.Text = task.Details.ToString();
                    hdnTaskId.Value = task.TaskId.ToString();



                    ScriptManager.RegisterStartupScript(this, this.GetType(), "Pop", "openUpdateTaskModal();", true);
                    
                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }
                



            }
            else if (e.CommandName.ToLower() == "deletetask")
            {
                try
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    int UserId = Request.Cookies["userInfo"]["UserId"].ToInt32();
                    taskRepository.TaskDelete(id, UserId);

                    GetTaskList();
                    uc_msg.ShowSuccessfullMessage("Task Delete Successfull");
                }
                catch (Exception exp)
                {

                    uc_msg.ShowErrorMessage(exp.Message);
                }

                uc_msg.ShowSuccessfullMessage("Task Deleted Successfully");
            }
        }


        }
    }
