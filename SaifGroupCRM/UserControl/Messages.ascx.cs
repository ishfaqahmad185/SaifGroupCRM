using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


    public partial class UserControl_Messages : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        public void ShowSuccessfullMessage(string message)
        {
            ShowMessages(messageId: 1, messageText: message);
        }

        public void ShowErrorMessage(string message)
        {
            ShowMessages(messageId: 2, messageText: message);
        }

        public void ShownInformationMessage(string message)
        {
            ShowMessages(messageId: 3, messageText: message);
        }

        public void ShowWarningMessage(string message)
        {
            ShowMessages(messageId: 4, messageText: message);
        }

        public void ShowDefaultErrorMessage()
        {
            ShowMessages(messageId: 2, messageText: "Error Occured, please try later or contact the administrator.");
        }



        private void ShowMessages(int messageId, string messageText)
        {
            div_msg.Visible = true;

            string msg = "";
            switch (messageId)
            {
                case 1:
                    {
                        div_msg.Attributes.Add("class", "alert alert-success ");
                        //lbl_Msg.CssClass = "success_text";
                        msg = "<strong>Success!</strong> ";
                        break;
                    }
                case 2:
                    {
                        div_msg.Attributes.Add("class", "alert alert-danger ");
                        //'lbl_Msg.CssClass = "error_text"
                        msg = "<strong>Error!</strong> ";
                        break;
                    }

                case 3:
                    {
                        div_msg.Attributes.Add("class", "alert alert-info ");
                        //'lbl_Msg.CssClass = "info_text"
                        msg = "<strong>Info!</strong> ";
                        break;
                    }

                case 4:
                    {
                        div_msg.Attributes.Add("class", "alert alert-warning ");
                        // 'lbl_Msg.CssClass = "warning_text"
                        msg = "<strong>Warning!</strong> ";
                        break;
                    }
                default:
                    { break; }
            }
            ltl_Msg.Text = msg + messageText;
        }

        public void HideMessages()
        {
            div_msg.Visible = false;
            ltl_Msg.Text = "";
        }
    }
