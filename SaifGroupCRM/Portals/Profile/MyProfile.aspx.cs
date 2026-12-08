using BLL;
using CRM.Model;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRM.Portals.Profile
{
    public partial class MyProfile : System.Web.UI.Page
    {
        TeamRepository teamRepository = new TeamRepository();
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.Title = "Profile";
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

                Team team = new Team();
                int UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                if (UserId > 0)
                {
                    team = teamRepository.ManageTeamGetById(UserId);
                    if (team.TeamId > 0)
                    {
                        hdrName.InnerText = team.FirstName + " " + team.LastName;
                        hdrEmail.InnerText = team.Email;
                        hrdJoinDate.InnerText = "Date of Join : "+DateTime.UtcNow.ToString("dd-MMM-yy");
                        hdnRoleId.Value = team.RoleId.ToString();
                        hdnTeamId.Value = team.TeamId.ToString();
                        string TextName = team.FirstName.ToString().Substring(0, 1) + team.LastName.ToString().Substring(0, 1);
                        System.Drawing.Image image = DrawText(TextName, "Bookman Old Style", Color.White, Color.DarkGreen);
                        byte[] imgBytes = turnImageToByteArray(image);
                        string imgString = Convert.ToBase64String(imgBytes);
                        imgMenu.ImageUrl = String.Format("data:image/Bmp;base64,{0}", imgString);
                        txtfname.Text = team.FirstName;
                        txtlname.Text = team.LastName;
                        txtPhone.Text = team.PhoneNo;
                        txtWhatapp.Text = team.WhatsappNo;
                        hdrDesignation.InnerText = team.Designation;
                        txtCompany.Text = team.CompanyName;
                        txtdesignation.Text = team.Designation;
                        
                        //txtMenuName.InnerText = team.FirstName + " " + team.LastName;
                        //txtMenuDesignation.InnerText = team.Designation;
                        //imgMenu.ImageUrl = String.Format("data:image/Bmp;base64,{0}", imgString);
                    }
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            try
            {
                Team team = new Team();
                team.TeamId = Convert.ToInt32(hdnTeamId.Value);
                team.FirstName = txtfname.Text.Trim();
                team.LastName = txtlname.Text.Trim();
                team.Designation = txtdesignation.Text.Trim();
                team.Email = hdrEmail.InnerText.Trim();

                team.PhoneNo = txtPhone.Text.Trim();
                team.WhatsappNo = txtWhatapp.Text.Trim();
                team.CompanyName = txtCompany.Text.Trim();
                team.RoleId = Convert.ToInt32(hdnRoleId.Value);
                team.UserId = Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]);
                teamRepository.UpdateTeamProfile(team);
                hdrName.InnerText = txtfname.Text.Trim() + txtlname.Text.Trim();
                uc_msg.ShowSuccessfullMessage("Profile Updated SuccessFully");
                //Response.Redirect("../Profile/MyProfile.aspx");

            }
            catch (Exception exp)
            {

                uc_msg.ShowErrorMessage(exp.Message);
            }

        }



        private byte[] turnImageToByteArray(System.Drawing.Image img)
        {
            MemoryStream ms = new MemoryStream();
            img.Save(ms, System.Drawing.Imaging.ImageFormat.Bmp);
            return ms.ToArray();
        }
        private System.Drawing.Image DrawText(String text, string fontName, Color textColor, Color backColor)
        {
            //create a new image of the right size
            System.Drawing.Image img = new Bitmap(80, 80);

            Graphics drawing = Graphics.FromImage(img);
            Font font = new Font(fontName, 28);
            //paint the background
            drawing.Clear(backColor);

            //create a brush for the text
            Brush textBrush = new SolidBrush(textColor);

            drawing.DrawString(text, font, textBrush, 5, 15);

            drawing.Save();

            textBrush.Dispose();
            drawing.Dispose();

            return img;

        }

    }
}