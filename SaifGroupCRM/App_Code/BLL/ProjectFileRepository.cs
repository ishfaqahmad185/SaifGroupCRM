using CRM.Models;
using ExtensionMethods;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class ProjectFileRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public ProjectFileRepository()
        {

        }
        public DataTable ProjectFileGetAll(int projectId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spProjectFile_GetAll";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ProjectId", projectId));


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

        public DataTable ProjectFileGetAllByType(int projectId, string fileType)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spProjectFile_GetAllByType";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ProjectId", projectId));
                powerDAL.AddParameter(new SqlParameter("@FileType", fileType));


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

        public ProjectFile ProjectFileGetById(int projectFileId)
        {
            try
            {
                ProjectFile projectFile = new ProjectFile(); 
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spProjectFile_GetById";
                powerDAL.RequestType = CommandType.StoredProcedure;
                powerDAL.AddParameter(new SqlParameter("@ProjectFileId", projectFileId));


                datatable = powerDAL.Fetch(datatable);
                if (datatable == null)
                {
                    datatable = new DataTable();
                }
               foreach(DataRow row in datatable.Rows)
                {
                    projectFile.ProjectFileId = Convert.ToInt32(row["ProjectFileId"]);
                    projectFile.ProjectId = Convert.ToInt32(row["ProjectId"]);
                    projectFile.FileName = row["FileName"].ToString();
                    projectFile.FileURL = row["FileURL"].ToString();
                    projectFile.FileType = row["FileType"].ToString();
                    projectFile.Description = row["Description"].ToString();
                    projectFile.UniqueName = row["UniqueName"].ToString();
                    projectFile.CompanyName = row["CompanyName"].ToString();
                    projectFile.ProjectURL = row["ProjectURL"].ToString();
                }

               return projectFile;

            }
            catch
            {
                throw;
            }
        }

        public bool Insert(ProjectFile projectFile)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spProjectFileAdd";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ProjectId", projectFile.ProjectId));
            powerDAL.AddParameter(new SqlParameter("@FileName", projectFile.FileName));
            powerDAL.AddParameter(new SqlParameter("@FileURL", projectFile.FileURL));
            powerDAL.AddParameter(new SqlParameter("@FileType", projectFile.FileType));
            powerDAL.AddParameter(new SqlParameter("@Description", projectFile.Description));
            powerDAL.AddParameter(new SqlParameter("@UniqueName", Guid.NewGuid().ToString()));
            powerDAL.AddParameter(new SqlParameter("@UserId", projectFile.UserId));
            
            return powerDAL.Execute();



        }

        public bool DeleteProjectFile(int id, int UserId)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spProjectFileDelete";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@ProjectFileId", id));
                powerDAL.AddParameter(new SqlParameter("@UserId ", UserId));
                return powerDAL.Execute();
            }
            catch (Exception)
            {

                throw;
            }
        }
    }
}