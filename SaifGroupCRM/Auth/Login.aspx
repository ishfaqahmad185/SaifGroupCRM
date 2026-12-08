<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CRM.Auth.Login" %>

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
    <meta name="facebook-domain-verification" content="v8jowzx6yg320lukru1fq7wqra2q5x" />
    <title>Login - Saif Group</title>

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

        .text-blue {
            color: #082D34 !important;
        }

        .text-gold {
            color: #C29518 !important;
        }

        .bg-gold {
            background-color: #C29518 !important;
        }

        input[type="text"] {
            background: transparent;
            border: none;
        }

        .w-80 {
            width: 80% !important;
        }

        @media (min-width: 2px) and (max-width: 1024px){
            .largeDevicesShowOnly {
                display:none !important;
            }
        }
       
    </style>
</head>
<body class="account-page" style="background-color: #6e7b84">

    <div class="main-wrapper">
        <div class="account-content">

            <div class="container">

                <div class="form-group row ">
                    <div class="col-lg-7 col-md-12 col-sm-12 vw-100 largeDevicesShowOnly">


                        <div class="account-wrapper">
                            <div class="form-group row">
                                <div class="col-sm-12">
                                    <h1 class="text-gold display-4 bold text-center text-white"><strong><span class="text-white">SAIF GROUP</span></strong> </h1>
                                </div>
                                <div class="col-sm-12 ">
                                    <pre class="text-white  text-left " style="font-family: 'Montserrat'">Saif Group (Private) Limited is a real estate development and marketing company
located in Peshawar, Pakistan. Custom clearance, logistics, and import and export
services are also among the company’s offerings consultancy to their clients.
  </pre>
                                </div>
                                <div class="col-sm-12 ">
                                    <img src="../assets/img/Image_2.png" width="600px" height="350px"/>
                                </div>
                            </div>


                        </div>

                    </div>
                    <div class="col-lg-5 col-md-12 col-sm-12 vw-100 text-center">

                        <div class="account-box" style="background-color: #033456">

                            <div class="account-wrapper">
                                <div class="account-logo ">
                                    <a href="#">
                                        <img src="../assets/img/logo.png" alt="Dreamguy's Technologies"></a>
                                </div>
                                <h3 class="account-title text-white">Login</h3>
                                <p class="account-subtitle text-white">Access to our dashboard</p>

                                <!-- Account Form -->
                                <form runat="server" method="post">
                                    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
                                    <!-- Main Wrapper -->
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                        <ContentTemplate>
                                            <div class="form-group row">
                                                <div class="col-sm-12 m-2">
                                                    <asp:ValidationSummary ID="vsLogin" runat="server" ValidationGroup="vgLogin" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana" />

                                                    <uc:msg ID="uc_msg" runat="server" />

                                                </div>
                                            </div>

                                            <div class="form-group">
                                                <label class=" pull-left text-white">Email Address</label>
                                                <asp:TextBox runat="server" ID="txtEmail" TextMode="Email" class="form-control bg-blue" placeholder="Enter Email" required="required"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ForeColor="Red" CssClass="error" ToolTip="Email Required"
                                                    ErrorMessage="Email Required." Display="Dynamic" ValidationGroup="vgLogin">&nbsp;</asp:RequiredFieldValidator>
                                                <asp:RegularExpressionValidator ID="rgeAddEmail" runat="server" ControlToValidate="txtEmail"
                                                    ValidationExpression="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                    CssClass="error" ErrorMessage="Email is enter wrong ." ToolTip="Email is Enter Wrong."
                                                    ValidationGroup="vgLogin" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
                                            </div>
                                            <div class="form-group">
                                                <div class="row">
                                                    <div class="col">
                                                        <label class="pull-left text-white">Password</label>
                                                    </div>
                                                    <div class="col-auto">
                                                        <asp:LinkButton class=" text-blue" runat="server" ID="btnForgetPassword" href="/Auth/ForgetPassword.aspx"><span class="text-apexcharts-bar-hover-muted text-white">Forgot password?</span>
                                                        </asp:LinkButton>
                                                    </div>
                                                </div>

                                                <div class="input-group" id="show_hide_password1">
                                                    <asp:TextBox class="form-control txtpasswordField bg-blue" ID="txtPassword" TextMode="Password" placeholder="Enter Password" runat="server" />

                                                    <div class="input-group-addon">

                                                        <i class="fa fa-eye-slash biNew text-white" id="togglePassword1"></i>
                                                    </div>


                                                </div>
                                                <asp:RequiredFieldValidator ID="RFVPassword"
                                                    ForeColor="Red" CssClass="error" ToolTip="Password Required" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password Required." Display="Dynamic" ValidationGroup="vgLogin">&nbsp;</asp:RequiredFieldValidator>

                                            </div>

                                            <div class="form-group text-center">
                                                <asp:Button runat="server" ID="btnLogin" class="btn btn-primary account-btn" ValidationGroup="vgLogin" OnClick="btnLogin_Click" Text="Login"></asp:Button>
                                            </div>


                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </form>
                                <!-- /Account Form -->
                                <h5 class="float-right text-white">Version 2.0 </h5>
                            </div>
                        </div>
                    </div>

                </div>
                <!-- Account Logo -->

                <!-- /Account Logo -->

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
    <script src="../assets/js/app.js"></script>
    <script>
        const togglePassword1 = document.querySelector('#togglePassword1');
        const password1 = document.querySelector('.txtpasswordField');
        togglePassword1.addEventListener('click', function (e) {
            // toggle the type attribute
            const type = password1.getAttribute('type') === 'password' ? 'text' : 'password';
            password1.setAttribute('type', type);

            if (type === 'password') {
                $("#togglePassword1").addClass('fa-eye-slash');
                $("#togglePassword1").removeClass('fa-eye');

            }
            else {
                $("#togglePassword1").removeClass('fa-eye-slash');
                $("#togglePassword1").addClass('fa-eye');
            }

            // toggle the eye / eye slash icon

        });
        $('.txtpasswordField').on("paste", function (e) {
            e.preventDefault();
        });
    </script>
</body>
</html>
