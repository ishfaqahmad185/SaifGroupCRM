using CRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace BLL
{
    public class EmailRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();
        public EmailRepository()
        {

        }

        public EmailTemplate GetEmailTemplateId(int MessageId)
        {
            EmailTemplate emailTemplate = new EmailTemplate();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spEmailTemplate_GetByMessageId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@MessageId", MessageId));


            datatable = powerDAL.Fetch(datatable);
           
           
            foreach (DataRow dataRow in datatable.Rows)
            {
                emailTemplate.MessageId = Convert.ToInt32(dataRow["MessageId"]);
                emailTemplate.MessageFor = dataRow["MessageFor"].ToString();
                emailTemplate.Subject = dataRow["Subject"].ToString();
                emailTemplate.FromEmail = dataRow["From_Email"].ToString();
                emailTemplate.FromName = dataRow["From_Name"].ToString();

            }
            return emailTemplate;
        }


    }
    }
