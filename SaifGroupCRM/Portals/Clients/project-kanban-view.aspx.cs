using CRM.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL;
using System.Data;
using System.Text;
using _Helper;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.Script.Serialization;

namespace CRM.Portals
{
    public partial class project_kanban_view : System.Web.UI.Page
    {
        UserRepository userRepository = new UserRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Page.Title = "Projects Kanban View";
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
            }

        }
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            List<User> users = GetAllUser();

            NotContacted(users);
            AttemptedContact(users);
            Contact(users);
            CloseLost(users);
            Converted(users);
        }

        
        private void NotContacted(List<User> users)
        {
            var NotContacted = users.FindAll(m => m.StatusId == 1).ToList();

            StringBuilder sb = new StringBuilder();

            foreach (var user in NotContacted)
            {
                string html = "";
                html += "<article class='kanban-entry grab' id='item1' draggable='true'><div class='kanban-entry-inner'>";
                html += "<div class='kanban-label card bg-gradient-info card-img-holder text-white h-100' onclick='GetClientProfile("+user.ClientId +")'>";
                html += "<img src='../../assets/img/circle.png' class='card-img-absolute' alt='circle-image'>";
                html += "<h2 data-toggle='modal' data-target='#CRMs'>" + user.DisplayName + "</h2>";
                html += "<ul class='list-unstyled'>";
                html += "<li>" + user.AssignName + "</li>";
                html += "<li>" + user.ClientContact + "</li>";
                html += " </ul></div></div></article>";
                sb.Append(html);
            }
            h4NotContacted.InnerText = "Not Contacted (" + NotContacted.Count() + ")";
            TODO.InnerHtml = sb.ToString();
        }
        private void AttemptedContact(List<User> users)
        {
            var AttemptedContact = users.FindAll(m => m.StatusId == 2).ToList();

            StringBuilder sb = new StringBuilder();

            foreach (var user in AttemptedContact)
            {
                string html = "";
                html += "<article class='kanban-entry grab' id='item1' draggable='true'><div class='kanban-entry-inner'>";
                html += "<div class='kanban-label card bg-gradient-warning card-img-holder text-white h-100'  onclick='GetClientProfile(" + user.ClientId + ")'>";
                html += "<img src='../../assets/img/circle.png' class='card-img-absolute' alt='circle-image'>";
                html += "<h2 data-toggle='modal' data-target='#CRMs'>" + user.DisplayName + "</h2>";
                html += "<ul class='list-unstyled'>";
                html += "<li>" + user.AssignName + "</li>";
                html += "<li>" + user.ClientContact + "</li>";
                html += " </ul></div></div></article>";
                sb.Append(html);
            }
            h4AttemptedContacted.InnerText = "Attempted (" + AttemptedContact.Count() + ")";

            DOING.InnerHtml = sb.ToString();
        }
        private void Contact(List<User> users)
        {
            var Contact = users.FindAll(m => m.StatusId == 3).ToList();

            StringBuilder sb = new StringBuilder();

            foreach (var user in Contact)
            {
                string html = "";
                html += "<article class='kanban-entry grab' id='item1' draggable='true'><div class='kanban-entry-inner'>";
                html += "<div class='kanban-label card bg-gradient-purple card-img-holder text-white h-100'  onclick='GetClientProfile(" + user.ClientId + ")'>";
                html += "<img src='../../assets/img/circle.png' class='card-img-absolute' alt='circle-image'>";
                html += "<h2 data-toggle='modal' data-target='#CRMs'>" + user.DisplayName + "</h2>";
                html += "<ul class='list-unstyled'>";
                html += "<li>" + user.AssignName + "</li>";
                html += "<li>" + user.ClientContact + "</li>";
                html += " </ul></div></div></article>";
                sb.Append(html);
            }
            h4Contacted.InnerText = "Contact ( " + Contact.Count() + " )";

            DONE.InnerHtml = sb.ToString();
        }
        private void CloseLost(List<User> users)
        {
            var CloseLost = users.FindAll(m => m.StatusId == 4).ToList();

            StringBuilder sb = new StringBuilder();

            foreach (var user in CloseLost)
            {
                string html = "";
                html += "<article class='kanban-entry grab' id='item1' draggable='true'><div class='kanban-entry-inner'>";
                html += "<div class='kanban-label card bg-gradient-danger card-img-holder text-white h-100'  onclick='GetClientProfile(" + user.ClientId + ")'>";
                html += "<img src='../../assets/img/circle.png' class='card-img-absolute' alt='circle-image'>";
                html += "<h2 data-toggle='modal' data-target='#CRMs'>" + user.DisplayName + "</h2>";
                html += "<ul class='list-unstyled'>";
                html += "<li>" + user.AssignName + "</li>";
                html += "<li>" + user.ClientContact + "</li>";
                html += " </ul></div></div></article>";
                sb.Append(html);
            }
            h4LostContacted.InnerText = "Closed Lost ( " + CloseLost.Count() + " )";

            closed.InnerHtml = sb.ToString();
        }
        private void Converted(List<User> users)
        {
            var Convertd = users.FindAll(m => m.StatusId == 5).ToList();

            StringBuilder sb = new StringBuilder();

            foreach (var user in Convertd)
            {
                string html = "";
                html += "<article class='kanban-entry grab' id='item1' draggable='true'><div class='kanban-entry-inner'>";
                html += "<div class='kanban-label card bg-gradient-teal card-img-holder text-white h-100'  onclick='GetClientProfile(" + user.ClientId + ")'>";
                html += "<img src='../../assets/img/circle.png' class='card-img-absolute' alt='circle-image'>";
                html += "<h2 data-toggle='modal' data-target='#CRMs'>" + user.DisplayName + "</h2>";
                html += "<ul class='list-unstyled'>";
                html += "<li>" + user.AssignName + "</li>";
                html += "<li>" + user.ClientContact + "</li>";
                html += " </ul></div></div></article>";
                sb.Append(html);
            }
            h4Converted.InnerText = "Converted ( " + Convertd.Count() + " )";

            convertedLeads.InnerHtml = sb.ToString();
        }
        private List<User> GetAllUser()
        {
            try
            {
                List<User> users= new List<User>();

                DataTable dt = userRepository.ClientsGetAll();
                foreach(DataRow dataRow in dt.Rows)
                {
                    User user = new User();
                    user.ClientId = Convert.ToInt32(dataRow["ClientId"].ToString());
                    user.ClientFirstName = dataRow["ClientFirstName"].ToString();
                    user.ClientLastName = dataRow["ClientLastName"].ToString();
                    user.DisplayName = dataRow["DisplayName"].ToString();
                    user.ClientMail = dataRow["ClientMail"].ToString();
                    user.ClientContact = dataRow["ClientContact"].ToString();
                    user.WhatsappContact = dataRow["WhatappContact"].ToString();
                    user.StatusId = Convert.ToInt32(dataRow["StatusId"].ToString());
                    user.StatusName = dataRow["StatusName"].ToString();
                    user.AssignName = dataRow["AssignTo"].ToString();
                    users.Add(user);
                }

                return users;
            }
            catch (Exception exp)
            {

                return new List<User>();
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static User ClientProfile(int clientId)
        {
            try
            {
                UserRepository userRepository1 = new UserRepository();
                User user = new User();
                int id = Convert.ToInt32(clientId);
               
                 user = userRepository1.ClientGetById(id);
            

                var json = new JavaScriptSerializer().Serialize(user);
                return user;
            }
            catch (Exception)
            {

                return new User();
            }
        }


        protected void btnPhone_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnField.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("tel:" + Number);

        }

        protected void btnWhatsapp_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnField.Value);
            User user = userRepository.ClientGetById(ClientId);
            String WhatsappNumber = user.WhatsappContact.ToString();
            //SendMessage("923335013401","testing auto sms");
            //"&text=" + "Your text here"
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("https://api.whatsapp.com/send?phone=" + WhatsappNumber + "&&text=Hi");
        }




        protected void btnEmail_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnField.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Email = Hashing.HashPassword(user.ClientMail.ToString());
            Response.Redirect("https://mail.google.com/mail/u/0/#inbox?compose=new");
        }

        protected void btnMessage_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnField.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("sms:" + Number + ";?body=/ body text here /");
            //< a href = "sms:/ phone number here /;?body=/ body text here /" > Link </ a >
        }
    }
}