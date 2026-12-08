using SaifGroupCRM.Models;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using ExtensionMethods;

namespace BLL
{
    public class WhatsAppChatRepository
    {
        private DataTable datatable = new DataTable();
        private PowerDACLib.PowerDAL powerDAL = new PowerDACLib.PowerDAL();

        public bool Insert(WhatsAppChat whatsAppChat)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsAppChat_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ChatText", whatsAppChat.ChatText));
            powerDAL.AddParameter(new SqlParameter("@ChatUser", whatsAppChat.ChatUser));
            powerDAL.AddParameter(new SqlParameter("@isClient", whatsAppChat.isClient));
            powerDAL.AddParameter(new SqlParameter("@ClientId", whatsAppChat.ClientId));
            powerDAL.AddParameter(new SqlParameter("@WhatsAppMessageId", whatsAppChat.WhatsAppMessageId));

            return powerDAL.Execute();


        } 

          public bool InsertWhatsapptemplate(WhatsappTemplate whatsappTemplate)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsappTemplateInsert";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@WhatsappTemplateId", whatsappTemplate.WhatsappTemplateId));
            powerDAL.AddParameter(new SqlParameter("@WhatsappTemplateName", whatsappTemplate.WhatsappTemplateName));
            powerDAL.AddParameter(new SqlParameter("@MediaUrl", whatsappTemplate.MediaUrl));
            powerDAL.AddParameter(new SqlParameter("@UserId", whatsappTemplate.UserId));
            powerDAL.AddParameter(new SqlParameter("@FileType", whatsappTemplate.FileType));
            powerDAL.AddParameter(new SqlParameter("@Language", whatsappTemplate.Language));

            return powerDAL.Execute();


        } 

        public DataTable GetWhatsappTemplateDDL()
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "SPWhatsappTemplate_GetAllDDL";
            powerDAL.RequestType = CommandType.StoredProcedure;

           

            datatable = powerDAL.Fetch(datatable);

            if(datatable == null)
            {
                return new DataTable();
            }
            
            return datatable;

        }

        public WhatsappTemplate GetWhatsappTemplateById(string id)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsappTemplate_GetByWhatsappId";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@WhatsappTemplateId", id));
            WhatsappTemplate whatsappTemplate = new WhatsappTemplate();


            datatable = powerDAL.Fetch(datatable);

            if (datatable == null)
            {
                return new WhatsappTemplate();
            }

            foreach(DataRow dataRow in datatable.Rows)
            {
                whatsappTemplate.TemplateId = Convert.ToInt32(dataRow["TemplateId"].ToString());

                whatsappTemplate.WhatsappTemplateId = dataRow["WhatsappTemplateId"].ToString();
                whatsappTemplate.WhatsappTemplateName = dataRow["WhatsappTemplateName"].ToString();
                whatsappTemplate.MediaUrl = dataRow["MediaUrl"].ToString();
                whatsappTemplate.FileType = dataRow["FileType"].ToString();
                whatsappTemplate.Language = dataRow["Language"].ToString();

            }
            return whatsappTemplate;
        }


        public int ClientGetByContactNumber(string ContactNo)
        {

            powerDAL.ClearParameters();
            powerDAL.RequestText = "spClient_GetByContactNumber";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ContactNo", ContactNo));
            
              datatable =   powerDAL.Fetch(datatable);
            int clientId = 0;
            if (datatable == null)
            {
                return clientId;
            }

            foreach(DataRow row in datatable.Rows)
            {
                clientId = Convert.ToInt32(row["ClientId"].ToString());
            }

            return clientId;
        }
        
        public List<WhatsAppChat> WhatsAppChatGetByClientId(int ClientId)
        {
            List<WhatsAppChat> balObj = new List<WhatsAppChat>();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsAppChat_GetByClientId";
            powerDAL.RequestType = CommandType.StoredProcedure;

            powerDAL.AddParameter(new SqlParameter("@ClientId", ClientId));
            
              datatable =   powerDAL.Fetch(datatable);
        
            if (datatable == null)
            {
                return new List<WhatsAppChat>();
            }

            foreach(DataRow row in datatable.Rows)
            {
                WhatsAppChat whatsAppChat = new WhatsAppChat();
                whatsAppChat.ClientId = Convert.ToInt32(row["ClientId"].ToString());
                whatsAppChat.ChatId = Convert.ToInt32(row["ChatId"].ToString());
                whatsAppChat.ChatUser = Convert.ToInt32(row["ChatUser"].ToString());
                whatsAppChat.isClient = Convert.ToBoolean(row["isClient"].ToString());
                whatsAppChat.ChatDate = Convert.ToDateTime(row["ChatDate"].ToString());
                whatsAppChat.SysDate = whatsAppChat.ChatDate.ToString("dd MMM, yyyy hh:mm tt");
                whatsAppChat.ChatText = row["ChatText"].ToString();
                whatsAppChat.UserName = row["UserName"].ToString();
        
        
                if (whatsAppChat.ChatDate.ToString("dd-MM-yyyy") == DateTime.Now.ToString("dd-MM-yyyy"))
                {
                    whatsAppChat.ChatDay = "Today";
                }else if (whatsAppChat.ChatDate.ToString("dd-MM-yyyy") == DateTime.Now.AddDays(-1).ToString("dd-MM-yyyy"))
                {
                    whatsAppChat.ChatDay = "Yesterday";
                }
                else
                {
                    whatsAppChat.ChatDay = whatsAppChat.SysDate;
                }
               


                balObj.Add(whatsAppChat);

            }

            return balObj;
        }

        public DataTable GetAllLeadWhatsappNo(int ContactType)
        {
            DataTable balObj = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "sp_GetAllLeadWhatsappNo";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@ContactType", ContactType));

            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                datatable = new DataTable();
            }

            return datatable;
        }  
        
        
        public bool WhatsappConfigurationInsert(string AccessToken,string ExpireIn,string UserId,int CreatedUser)
        {
            DataTable balObj = new DataTable();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsappConfiguration_Insert";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@AccessToken", AccessToken));
            powerDAL.AddParameter(new SqlParameter("@ExpireIn", ExpireIn));
            powerDAL.AddParameter(new SqlParameter("@UserId", UserId));
            powerDAL.AddParameter(new SqlParameter("@CreatedUser", CreatedUser));

            return powerDAL.Execute();
        }


        public bool WhatsappConfigurationDelete(int CreatedUser)
        {
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsappConfiguration_Delete";
            powerDAL.RequestType = CommandType.StoredProcedure;
            powerDAL.AddParameter(new SqlParameter("@CreatedUser", CreatedUser));
            return powerDAL.Execute();
        }


        public WhatsappSettings WhatsappConfigurationGet()
        {
            WhatsappSettings whatsappSettings= new WhatsappSettings();
            powerDAL.ClearParameters();
            powerDAL.RequestText = "spWhatsappConfiguration_Get";
            powerDAL.RequestType = CommandType.StoredProcedure;
         
            datatable = powerDAL.Fetch(datatable);
            if (datatable == null)
            {
                return new WhatsappSettings();
            }

            foreach(DataRow dataRow in datatable.Rows)
            {
                whatsappSettings.WhatsappConfigurationId = Convert.ToInt32(dataRow["WhatsappConfigurationId"].ToString());


                whatsappSettings.WhatsappAccountId = dataRow["WhatsappAccountId"].ToString();
                whatsappSettings.PhoneNoId = dataRow["PhoneNoId"].ToString();
                whatsappSettings.AccessToken = dataRow["AccessToken"].ToString();
                whatsappSettings.PermanemtAccessToken = dataRow["PermanemtAccessToken"].ToString();
                whatsappSettings.AppId = dataRow["AppId"].ToString();
                whatsappSettings.AppSecret = dataRow["AppSecret"].ToString();
                whatsappSettings.TokenExpiredIn = dataRow["TokenExpiredIn"].ToString();
                whatsappSettings.UserId = dataRow["UserId"].ToString();
                whatsappSettings.IsConfigured = Convert.ToBoolean(dataRow["IsConfigured"]);
            }
            return whatsappSettings;

        }


    }
}