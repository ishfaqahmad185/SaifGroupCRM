<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NewPassword.aspx.cs" Inherits="CRM.Auth.NewPassword" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
    <meta name="description" content="CRMS - Bootstrap Admin Template">
    <meta name="keywords" content="admin, estimates, bootstrap, business, corporate, creative, management, minimal, modern, accounts, invoice, html5, responsive, CRM, Projects">
    <meta name="author" content="Dreamguys - Bootstrap Admin Template">
    <meta name="robots" content="noindex, nofollow">
        <title>New Password - Saif Group</title>

    <!-- Favicon -->
     <link rel="shortcut icon" type="image/x-icon" href="../assets/img/favicon.png">

    <!-- Favicon -->
   

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="../assets/css/bootstrap.min.css">

    <!-- Fontawesome CSS -->
    <link rel="stylesheet" href="../assets/css/font-awesome.min.css">

    <!-- Feathericon CSS -->
    <link rel="stylesheet" href="../assets/css/feather.css">

    <!--font style-->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@200;300;400;500;600&display=swap" rel="stylesheet">

    <!-- Main CSS -->
    <link rel="stylesheet" href="../assets/css/style.css">

    <!-- HTML5 shim and Respond.js IE8 support of HTML5 elements and media queries -->
    <!--[if lt IE 9]>
			<script src="assets/js/html5shiv.min.js"></script>
			<script src="assets/js/respond.min.js"></script>
		<![endif]-->
    <style>
        .biNew {
            margin-left: 5px;
            margin-top: 14px;
        }
    </style>
</head>
<body class="account-page" style="background-color: #6e7b84">
     
    <div class="main-wrapper">
        <div class="account-content">

            <div class="container">

                <!-- Account Logo -->
             
                <!-- /Account Logo -->

                <div class="account-box" style="background-color: #033456">
                    <div class="account-wrapper">
                        <div class="account-logo">
                    <a href="../Dashboard/Dashboard.aspx">
                        <img src="../assets/img/logo2.png" alt="Dreamguy's Technologies"></a>
                </div>
                        <h3 class="account-title text-white">Reset Password</h3>
                      

                        <!-- Account Form -->
                        <form runat="server" method="post">
                             <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <!-- Main Wrapper -->
     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                             <div class="form-group row">
                <div class="col-sm-12 m-2">
              <asp:ValidationSummary ID="vsNewPassword" runat="server" ValidationGroup="vgNewPassword" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana" />

                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>
                         
                            
                            <div class="form-group row">
                                        <div class="col-sm-12">
                                            <label class="col-form-label text-white">Password</label>

                                                <div class="input-group" id="show_hide_password1">
                                                    <asp:TextBox class="form-control txtpasswordField" ID="TxtPassword" TextMode="Password" placeholder="Password" runat="server"/>
                                                  <div class="input-group-addon">

                                                        <i class="fa fa-eye-slash biNew text-white" id="togglePassword1"></i>
                                                    </div>
                                              <asp:RequiredFieldValidator ID="rfvTxtPassword" runat="server" ControlToValidate="TxtPassword" ErrorMessage="Password Required." Display="None" ValidationGroup="vgNewPassword">&nbsp;</asp:RequiredFieldValidator>
                                                    
                                                    <asp:RegularExpressionValidator ID="Regex2" runat="server" Display="None" ControlToValidate="TxtPassword" ValidationGroup="vgNewPassword"
                                                        ValidationExpression="^.*(?=.{8,})(?=.*[a-z])(?=.*\d)(?=.*[A-Z])(?=(.*(\W|_)){1,}).*$"
                                                        ErrorMessage="Minimum 8 characters atleast 1 Alphabet, 1 Number and 1 Special Character" ForeColor="Red" />


                                                </div>
                                         
                                        </div>
                                        <div class="col-sm-12">
                                            <label class="col-form-label text-white">Confirm Password</label>
                                           

                                                <div class="input-group" id="show_hide_password">
                                                    <input type="password" class="form-control txtConfirmPassword" id="TxtConfirmPassword" placeholder="Confirm Password" runat="server" />
                                                    <div class="input-group-addon">

                                                        <i class="fa fa-eye-slash biNew text-white" id="togglePassword"></i>
                                                    </div>
                                                    <asp:RequiredFieldValidator ID="RFVConfirmPassword" runat="server" ControlToValidate="TxtConfirmPassword" ErrorMessage="Confirm Password Required." Display="Dynamic" ValidationGroup="vgNewPassword">&nbsp;</asp:RequiredFieldValidator>
                                                    <asp:CompareValidator CssClass="error" runat="server" ValidationGroup="vgNewPassword" ControlToCompare="TxtPassword" ControlToValidate="TxtConfirmPassword"
                                                        ForeColor="Red" ErrorMessage="Your passwords do not match up!" Display="None" ToolTip="Password does not match"></asp:CompareValidator>


                                                </div>
                                           

                                        </div>
                                    </div>

                            <div class="form-group text-center">
                                <asp:Button runat="server" ID="btnNewPassword" class="btn btn-primary account-btn" ValidationGroup="vgNewPassword" OnClick="btnNewPassword_Click" Text="Reset Password"></asp:Button>
                            </div>
                            
                       
                            </ContentTemplate></asp:UpdatePanel>
                            </form>
                        <!-- /Account Form -->

                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- /Main Wrapper -->

    <!-- jQuery -->
    <script src="../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->
    <script src="../assets/js/popper.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>

    <!-- Custom JS -->

   <script type="text/javascript">

     
       const togglePassword = document.querySelector('#togglePassword');
       const password = document.querySelector('.txtConfirmPassword');
       togglePassword.addEventListener('click', function (e) {
           // toggle the type attribute
           const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
           password.setAttribute('type', type);
           // toggle the eye / eye slash icon
           if (type === 'text') {
               $("#togglePassword").removeClass("fa-eye-slash");
               $("#togglePassword").addClass("fa-eye");

           } else {
               $("#togglePassword").addClass("fa-eye-slash");
               $("#togglePassword").removeClass("fa-eye");
           }

       });
       const togglePassword1 = document.querySelector('#togglePassword1');
       const password1 = document.querySelector('.txtpasswordField');
       togglePassword1.addEventListener('click', function (e) {
           // toggle the type attribute
           const type = password1.getAttribute('type') === 'password' ? 'text' : 'password';
           password1.setAttribute('type', type);
           // toggle the eye / eye slash icon
           if (type === 'text') {
               $("#togglePassword1").removeClass("fa-eye-slash");
               $("#togglePassword1").addClass("fa-eye");

           } else {
               $("#togglePassword1").addClass("fa-eye-slash");
               $("#togglePassword1").removeClass("fa-eye");
           }
       });

   </script>
</body>
</html>
