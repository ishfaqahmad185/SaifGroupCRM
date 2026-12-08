<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="WhatsAppConfiguration.aspx.cs" Inherits="CRM.Portals.Integrations.WhatsAppConfiguration" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="../../assets/plugins/morris/morris.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
        a:hover {
            cursor: pointer;
        }
    </style>

    <div class="page-wrapper">
        <div class="content container-fluid">


            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-gradient-blue text-white mr-2">
                            <i class="fa fa-whatsapp"></i>
                        </span>Whatsapp Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="Whatsapp.aspx"><i class="fa fa-whatsapp"></i> Whatsapp Integration</a></li>
                    </ul>
                </div>
            </div>
            
            <div class="row">
                <div class="col-sm-12">
                    <uc:msg ID="uc_msg_IsNotConfigured" runat="server" />
                </div>
            </div>

            <div class="row" id="divNotConnectedPages" runat="server">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="bg-gradient-primary p-3 text-white bold text-center">Whatsapp Integration</h2>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="90px" />
                                            --->  
                                            <img src="../../assets/img/whatsapp.png" width="70px"  />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Whatsapp Integration</h3>
                                            <h4>
                                                <pre class="pt-3 largeDevicesShowOnly">Receive new leads from your Whatsapp Lead Ads into your CRM account.

Tap 'Sign in with Whatsapp' and select the Whatsapp account you want to receive leads from.</pre>

                                            </h4>
                                            <p class="smallDevicesShowOnly">
                                                Receive new leads from your Facebook & Instagram Lead Ads into your CRM account.

Tap 'Sign in with Facebook' and select the Facebook Pages you want to receive leads from.
                                            </p>
                                        </div>
                                    </div>
                                    <div class="col-sm-12">
                                      
                                        <asp:UpdatePanel ID="Updatepane2" runat="server">
                                            <ContentTemplate>

                                                <div class="row">
                                                    <div class="col-sm-12 text-center">
                                                        <button class="btn btn-info bg-success" onclick="myFacebookLogin()"><i class="fa fa-whatsapp "></i> Configure Whatsapp</button>
                                                    </div>
                                                </div>


                                            </ContentTemplate>
                                        </asp:UpdatePanel>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row " id="divConnectedPages" runat="server">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="bg-gradient-primary p-3  text-white bold text-center">Whatsapp Integration</h2>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="70px" />
    --->  
                                            <img src="../../assets/img/whatsapp.png" width="70px"  />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Whatsapp Integration</h3>
                                            <h4>
                                                <pre class="pt-3 largeDevicesShowOnly">You are already connected and receiving Leads from Whatsapp.

Tap 'disconnect this integration' if you want to stop receive leads from 
                                            </pre>
                                            </h4>
                                            <p class="smallDevicesShowOnly">
                                                You are already connected and receiving Leads from Whatsapp.

Tap 'disconnect this integration' if you want to stop receive leads from
                                            </p>
                                        </div>
                                    </div>
                                    <div class="row " id="DivPageList" runat="server">
                                    </div>
                                    <div class="col-sm-12">

                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>




                                                <p class="text-secondary py-4 " style="font-size: 0.9em;">
                                                    Want to stop receiving leads? You can <a href="javascript:UnSubScribeFacebookPages()" style="text-decoration: underline;"><span class="font-18">disconnect this integration</span></a>
                                                </p>


                                            </ContentTemplate>
                                        </asp:UpdatePanel>

                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="../../assets/js/jquery-3.5.0.min.js" type="text/javascript"></script>
    <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>

        window.fbAsyncInit = function () {
            FB.init({
          
                appId:'1049851395675708' ,//99 Marketing CRM
              
                xfbml: true,
                version: 'v15.0'
            });
            // Check if the current user is logged in and has authorized the app

        };





        (function (d, s, id) {
            var js, fjs = d.getElementsByTagName(s)[0];
            if (d.getElementById(id)) { return; }
            js = d.createElement(s); js.id = id;
            js.src = "https://connect.facebook.net/en_US/sdk.js";
            fjs.parentNode.insertBefore(js, fjs);
        }(document, 'script', 'facebook-jssdk'));

        function checkLoginState() {               // Called when a person is finished with the Login Button.
            FB.getLoginStatus(function (response) {   // See the onlogin handler
                statusChangeCallback(response);

            });
        }


        function myFacebookLogin() {
            FB.login(function (response) {
                console.log('Successfully logged in', response);
                var userId = response.authResponse.userID;
                var userAccessToken = response.authResponse.accessToken;
                FB.api(
                    '/oauth/access_token',
                    'GET',
                    { "grant_type": "fb_exchange_token", "client_id": "1049851395675708", "client_secret": "7b67f74ac9e21631e064b384c0b54b88", "fb_exchange_token": "" + userAccessToken + "" },
                    function (response) {
                        console.log("Waqar Data");
                        console.log(response);
                        var UserLongLifeAccessToken = response.access_token;
                        var expireIn = response.expires_in;
                       
                        $.ajax({
                            type: "POST",
                            url: "WhatsAppConfiguration.aspx/AddWhatsappIntegration",
                            data: "{'userId': '" + userId + "'," + "'userAccessToken': '" + UserLongLifeAccessToken + "'," + "'expireIn': '" + expireIn + "'}",
                            contentType: "application/json; charset=utf-8",
                            datatype: "json",
                            success: function (msg) {

                                var result = msg;
                                if (result != '') {


                                } else {

                                    //alert("test");
                                }
                            },
                            error: function (msg) {
                                console.log(msg);
                                alert("attention Some thing is going wrong please try again");
                            }
                        });

                              



                    }
                );

                setTimeout(function () {
                    Swal.fire({
                        title: 'SuccessFully Subscribe Whatsapp Account',
                        icon: 'success',
                        html: "<h2>Whatsapp Integrated Successfully</hs>",
                        showConfirmButton: true,
                        confirmButtonColor: '#94BE5E',
                        confirmButtonText: 'ok'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            setTimeout(function () {
                                window.location.href = '/Portals/Integrations/WhatsAppConfiguration.aspx';
                            },

                                1500);
                        }
                    });
                }, 5000);



            }, { scope: 'public_profile,email,whatsapp_business_messaging,whatsapp_business_management' });


        }


       

        function UnSubScribeFacebookPages() {
            
            FB.login(function (response) {

                var userId = response.authResponse.userID;
                var userAccessToken = response.authResponse.accessToken;
         
                $.ajax({
                    type: "POST",
                    url: "WhatsAppConfiguration.aspx/DeleteWhatsappIntegration",
                    data: "{'userId': '" + userId + "','accessToken':'" + userAccessToken+"'}",
                    contentType: "application/json; charset=utf-8",
                    datatype: "json",
                    success: function (msg) {
                        var result = msg;
                        if (result === 'true') {


                        } else {

                            //alert("test");
                        }
                    },
                    error: function (msg) {
                        console.log(msg);
                        alert("attention Some thing is going wrong please try again");
                    }
                });
                FB.api(
                    '/' + userId + '/permissions',
                    'delete',
                    { access_token: userAccessToken },
                    function (response) {



                    }


                );

                setTimeout(function () {
                    Swal.fire({
                        title: 'Success',
                        icon: 'success',
                        text: 'SuccessFully Discounected the configurations',
                        showConfirmButton: true,
                        confirmButtonColor: '#94BE5E',
                        confirmButtonText: 'ok'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            setTimeout(function () {
                                window.location.href = '/Portals/Integrations/WhatsAppConfiguration.aspx';
                            },

                                1500);
                        }
                    });
                }
                    , 3000)




            }, { scope: 'whatsapp_business_messaging,whatsapp_business_management' });

        }



    </script>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










