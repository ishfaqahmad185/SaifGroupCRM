<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgetPassword.aspx.cs" Inherits="CRM.Auth.ForgetPassword" %>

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
    <title>Forget Password - The 99 Marketing</title>

    <!-- Favicon -->
     <link rel="shortcut icon" type="image/x-icon" href="../assets/img/favicon.png">

  
    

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
<body class="account-page" >
     
    <div class="main-wrapper">
        <div class="account-content">

            <div class="container">

                <!-- Account Logo -->
                
                <!-- /Account Logo -->

                <div class="account-box">
                    <div class="account-wrapper">
                        <div class="account-logo">
                    <a href="../Dashboard/Dashboard.aspx">
                        <img src="../assets/img/logo2.png" alt="Dreamguy's Technologies"></a>
                </div>
                        <h3 class="account-title">Forget Password</h3>
                        <p class="account-subtitle">Get back you Account</p>

                        <!-- Account Form -->
                        <form runat="server" method="post">
                             <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <!-- Main Wrapper -->
     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                             <div class="form-group row">
                <div class="col-sm-12 m-2">
              <asp:ValidationSummary ID="vsForgetPassword" runat="server" ValidationGroup="vgForgetPassword" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana" />

                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>
                         
                            <div class="form-group">
                                <label>Email Address</label>
                                <asp:TextBox runat="server" ID="txtEmail" TextMode="Email" class="form-control" placeholder="Enter Email" required="required"></asp:TextBox>
                           <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ForeColor="Red"  CssClass="error" ToolTip="Email Required"
                               ErrorMessage="Email Required." Display="Dynamic"  ValidationGroup="vgForgetPassword">&nbsp;</asp:RequiredFieldValidator>
                             <asp:RegularExpressionValidator ID="rgeAddEmail" runat="server" ControlToValidate="txtEmail"
                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                CssClass="error" ErrorMessage="Email is enter wrong ." ToolTip="Email is Enter Wrong."
                                                ValidationGroup="vgForgetPassword" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
                                </div>
                         

                            <div class="form-group text-center">
                                <asp:Button runat="server" ID="btnForgetPassword" class="btn btn-primary account-btn" ValidationGroup="vgForgetPassword" OnClick="btnForgetPassword_Click" Text="Forget Password"></asp:Button>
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
    
</body>
</html>
