
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using CRM.Models;
using BLL;
using System.Web.UI.WebControls;
using ExtensionMethods;
using System.Data;
using _Helper;
using System.Text;

namespace CRM.Portals.Clients
{


    public partial class ClientDetail : System.Web.UI.Page
    {
        UserRepository userRepository = new UserRepository();
        FollowUpRepository followUpRepository = new FollowUpRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)
                Page.Title = "Leads";
            {
                
                HttpCookie reqCookies = Request.Cookies["userInfo"];
                if (reqCookies != null)
                {

                }
                else
                {
                   Response.Redirect("~/Auth/Login.aspx");
                }
                int testParameter = Convert.ToInt32(Request.QueryString["ClientId"]);
                SetClientData(testParameter);
                LoadClientFollowup(testParameter);
            }

          
        }

        private void SetClientData(int id)
        {
            User user = userRepository.ClientGetById(id);
            hdnClientId2.Value = id.ToString();

            spnTeammemberName.InnerText = user.AssignName.ToString();
            spnLeadOwner.InnerText = user.AssignName.ToString();
            pLeadStatus.InnerText = user.StatusName.ToString();
            pClientName.InnerText = user.DisplayName.ToString();
            
            tdLeadsName.InnerText = user.DisplayName.ToString();
            spnLeadsStatusTd.InnerText = user.StatusName.ToString();
            spnLeadsEmailTd.InnerText = user.ClientMail.ToString();
            spnClientId.InnerText = user.ClientId.ToString();
            spnLeadsPhoneNoTd.InnerText = user.ClientContact.ToString();
            spnLeadsWhatsAppNoTd.InnerText = user.WhatsappContact.ToString();
            spnLeadsCreatedAt.InnerText = user.sysTime.ToString("yyyy MMMM, dd hh:mm tt");

          

            spnTeamNameTd.InnerText = user.AssignName.ToString();
            spnCompanyNameTd.InnerText = user.CompanyName.ToString();
            spnDesignationTd.InnerText = user.Designation.ToString();
            spnPhoneTd.InnerText = user.PhoneNo.ToString();
            spnEmailTd.InnerText = user.Email.ToString();
            RoleNameTd.InnerText = user.RoleName.ToString();
            FormName.InnerText = user.IntresetedIn.ToString();



            



            anotcontacted.Attributes.Remove("class");
            aattemptedcontact.Attributes.Remove("class");
            acontact.Attributes.Remove("class");
            aconverted.Attributes.Remove("class");
            alost.Attributes.Remove("class");
        
            if (user.StatusId == 1)
            {
                anotcontacted.Attributes.Add("class", "active");
            }
            else if (user.StatusId == 2)
            {
                aattemptedcontact.Attributes.Add("class", "active");
            }
            else if (user.StatusId == 3)
            {
                acontact.Attributes.Add("class", "active");
            }

            else if (user.StatusId == 4)
            {
                alost.Attributes.Add("class", "active");
            }

            else if (user.StatusId == 5)
            {
                aconverted.Attributes.Add("class", "active");
            }
        }

        private void LoadClientFollowup(int ClientId)
        {
            try
            {
                StringBuilder sb = new StringBuilder();
                DataTable dataTable = followUpRepository.FollowUpGetAllDetailByClientId(ClientId);
                foreach (DataRow dataRow in dataTable.Rows)
                {
                    spnTotalActivity.InnerText = dataRow["TotalActivity"].ToString();
                    spnPastActivity.InnerText = dataRow["PastActivity"].ToString();
                    spnUpCommingActivity.InnerText = dataRow["UpcommingActivity"].ToString();
                    spnTodatActivity.InnerText = dataRow["TodayActivity"].ToString();
                    spnOurDueActivity.InnerText = dataRow["OverDueActivity"].ToString();
                }

                DataTable dataTable1 = followUpRepository.FollowUpGetAllByClientId(ClientId);
                foreach (DataRow dataRow1 in dataTable1.Rows)
                {
                    string html = "";
                    if (Convert.ToDateTime(Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy")) < Convert.ToDateTime(DateTime.Now.ToString("dd-MMM-yyyy"))
                        && (Convert.ToInt32(dataRow1["Status"].ToString()) == 1 || Convert.ToInt32(dataRow1["Status"].ToString()) == 2))
                    {

                        html += "<div class='timeline'>";
                        html += "<a href='#' class='timeline-content bg-gradient-warning text-white'>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<h4>Activity Name: " + dataRow1["Message"].ToString() + "</h4>";
                        html += "<h4 class='title'>Activity Type: " + dataRow1["FollowupTypeName"].ToString() + "</h4>";
                        html += "<h4 class='title'>Ativity Status:  " + dataRow1["StatusName"].ToString() + "</h4>";
                        html += "<h4 class='title'>Assign To:  " + dataRow1["TeamName"].ToString() + "</h4>";
                        html += "<p class='description'>Detail: " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";



                    }
                    else if (Convert.ToInt32(dataRow1["Status"].ToString()) == 3)
                    {
                        html += "<div class='timeline '>";
                        html += "<a href='#' class='timeline-content '>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<h3 class='title'>" + dataRow1["Message"].ToString() + "</h3>";
                        html += "<h4 class='title'>" + dataRow1["FollowupTypeName"].ToString() + "</h4>";
                        html += "<h4 class='title'>" + dataRow1["StatusName"].ToString() + "</h4>";
                        html += "<h4 class='title'> " + dataRow1["TeamName"].ToString() + "</h4>";
                        html += "<p class='description'> " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }
                    else if (Convert.ToInt32(dataRow1["Status"].ToString()) == 4)
                    {
                        html += "<div class='timeline'>";
                        html += "<a href='#' class='timeline-content ' >";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<h3 class='title'>" + dataRow1["Message"].ToString() + "</h3>";
                        html += "<h4 class='title'>" + dataRow1["FollowupTypeName"].ToString() + "</h4>";
                        html += "<h4 class='title'>" + dataRow1["StatusName"].ToString() + "</h4>";
                        html += "<h4 class='title'> " + dataRow1["TeamName"].ToString() + "</h4>";
                        html += "<p class='description'> " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }
                    else
                    {
                        html += "<div class='timeline'>";
                        html += "<a href='#' class='timeline-content'>";
                        html += "<span class='year'>" + Convert.ToDateTime(dataRow1["FollowUpDate"].ToString()).ToString("dd-MMM-yyyy") + " " + Convert.ToDateTime(dataRow1["FollowUpTime"].ToString()).ToString("hh:mm tt") + "</span>";
                        html += "<h3 class='title'>" + dataRow1["Message"].ToString() + "</h3>";
                        html += "<h4 class='title'>" + dataRow1["FollowupTypeName"].ToString() + "</h4>";
                        html += "<h4 class='title'>" + dataRow1["StatusName"].ToString() + "</h4>";
                        html += "<h4 class='title'> " + dataRow1["TeamName"].ToString() + "</h4>";
                        html += "<p class='description'> " + dataRow1["Details"].ToString() + "</p>";
                        html += "</a></div>";
                    }
                    sb.Append(html);
                }
                divtimelineView.InnerHtml = sb.ToString();

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }



        }
        protected void btnPhone_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("tel:" + Number);

        }

        protected void btnWhatsapp_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String WhatsappNumber = user.WhatsappContact.ToString();
            if (WhatsappNumber.Length == 11)
            {
                if (WhatsappNumber[0] == '0')
                {
                    WhatsappNumber = WhatsappNumber.Remove(0, 1);
                    WhatsappNumber = "+92" + WhatsappNumber;
                }
            }
            //http://api.whatsapp.com/send?phone=+99999999999&&text=Hi
            Response.Redirect("https://api.whatsapp.com/send?phone=" + WhatsappNumber );
        }




        protected void btnEmail_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Email = Hashing.HashPassword(user.ClientMail.ToString());
            Response.Redirect("https://mail.google.com/mail/u/0/#inbox?compose=new");
        }

        protected void btnMessage_Click(object sender, EventArgs e)
        {
            int ClientId = Convert.ToInt32(hdnClientId2.Value);
            User user = userRepository.ClientGetById(ClientId);
            String Number = user.ClientContact.ToString();
            Response.Redirect("sms:" + Number);
            //< a href = "sms:/ phone number here /;?body=/ body text here /" > Link </ a >
        }


    }
}
