<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SuccessMsg.aspx.cs" Inherits="CRM.Auth.SuccessMsg" %>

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
        <title>Success - Saif Group</title>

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
                          <form runat="server"> 
                        <h3 class="account-title text-white">Password Change SuccessFully</h3>
                        <p class="text-white">Your Password Change successfully Kindly click the Login back button to login again</p>
                        <p class="text-white"><asp:LinkButton CssClass="btn btn-gradient-primary" runat="server" ID="btnLoginBack" href="/Auth/Login.aspx" ><i class="fa fa-sign-in fa-2x"></i> Login Back</asp:LinkButton></p>
                       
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
