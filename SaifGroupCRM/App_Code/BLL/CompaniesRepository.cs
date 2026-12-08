using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace CRM.App_Code.BLL
{
    public class CompaniesRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public CompaniesRepository()
        {

        }
        public bool Delete(Company company)
        {
            try
            {
                powerDAL.ClearParameters();
                powerDAL.RequestText = "spCompany_Delete";
                powerDAL.RequestType = CommandType.StoredProcedure;

                powerDAL.AddParameter(new SqlParameter("@CompanyId", company.CompanyId));
                return powerDAL.Execute();


            }
            catch (Exception ex)
            {
                return false;
            }
        }
        public bool UpdateCompany(Company company)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spCompany_Update";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@CompanyId", company.CompanyId));
            powerDAL.AddParameter(new SqlParameter("@CompanyName", company.CompanyName));
            powerDAL.AddParameter(new SqlParameter("@CompanyTitle", company.CompanyTitle));
            powerDAL.AddParameter(new SqlParameter("@CompanyPhone", company.CompanyPhone));
            powerDAL.AddParameter(new SqlParameter("@CompanyWebsite", company.CompanyWebsite));
            powerDAL.AddParameter(new SqlParameter("@CompanyLinkedin", company.CompanyLinkedin));
            powerDAL.AddParameter(new SqlParameter("@CompanyFacebook", company.CompanyFacebook));
            powerDAL.AddParameter(new SqlParameter("@CompanyTwitter", company.CompanyTwitter));
            powerDAL.AddParameter(new SqlParameter("@CompanyEmail", company.CompanyEmail));
            powerDAL.AddParameter(new SqlParameter("@CompanyAddress", company.CompanyAddress));
            powerDAL.AddParameter(new SqlParameter("@CompanyDescription", company.CompanyDescription));
            powerDAL.AddParameter(new SqlParameter("@UserId", company.UserId));
            return powerDAL.Execute();

        }
        public bool Insert(Company company)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spAdd_Company";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@CompanyName", company.CompanyName));
            powerDAL.AddParameter(new SqlParameter("@CompanyTitle", company.CompanyTitle));
            powerDAL.AddParameter(new SqlParameter("@CompanyPhone", company.CompanyPhone));
            powerDAL.AddParameter(new SqlParameter("@CompanyWebsite", company.CompanyWebsite));
            powerDAL.AddParameter(new SqlParameter("@CompanyLinkedin", company.CompanyLinkedin));
            powerDAL.AddParameter(new SqlParameter("@CompanyFacebook", company.CompanyFacebook));
            powerDAL.AddParameter(new SqlParameter("@CompanyTwitter", company.CompanyTwitter));
            powerDAL.AddParameter(new SqlParameter("@CompanyEmail", company.CompanyEmail));
            powerDAL.AddParameter(new SqlParameter("@CompanyAddress", company.CompanyAddress));
            powerDAL.AddParameter(new SqlParameter("@CompanyJoiningDate", company.CompanyJoiningDate));
            powerDAL.AddParameter(new SqlParameter("@CompanyDescription", company.CompanyDescription));
            powerDAL.AddParameter(new SqlParameter("@UserId", company.UserId));





            return powerDAL.Execute();




            //return _dbHelper.ExecuteDataTable("USP_projects_Insert", string.Empty, paramCollection, CommandType.StoredProcedure);
        }

        public Company CompaniesGetById(int id)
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
                return new Company();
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
            return company;


        }
        public DataTable CompaniesGetAll()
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

    }
}     