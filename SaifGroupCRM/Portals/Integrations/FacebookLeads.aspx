<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="FacebookLeads.aspx.cs" Inherits="CRM.Portals.Integrations.FacebookLeads" %>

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
                            <i class="fab fa-facebook-f"></i>
                        </span>Facebook Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="FacebookLeads.aspx"><i class="fa fa-facebook-f"></i> Facebook Integration</a></li>
                    </ul>
                </div>
            </div>
            <div class="row" id="divNotConnectedPages" runat="server">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="bg-gradient-blue p-3 text-white bold text-center">Facebook Integration</h2>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="70px" />

                                            <img src="../../assets/img/logo23.png" />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Facebook Integration</h3>
                                            <h4>
                                                <pre class="pt-3 largeDevicesShowOnly">Receive new leads from your Facebook & Instagram Lead Ads into your CRM account.

Tap 'Sign in with Facebook' and select the Facebook Pages you want to receive leads from.</pre>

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
                                                        <button class="btn btn-info bg-gradient-blue" onclick="myFacebookLogin()"><i class="fab fa-facebook-f "></i>Login with Facebook</button>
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
                            <h2 class="bg-gradient-blue p-3  text-white bold text-center">Facebook Integration</h2>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="70px" />

                                            <img src="../../assets/img/logo23.png" />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Facebook Integration</h3>
                                            <h4>
                                                <pre class="pt-3 largeDevicesShowOnly">You are already connected and receiving Leads from the following pages.

Tap 'disconnect this integration' if you want to stop receive leads from 
                                            </pre>
                                            </h4>
                                            <p class="smallDevicesShowOnly">
                                                You are already connected and receiving Leads from the following pages.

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

                        var UserLongLifeAccessToken = response.access_token;
                        FB.api(
                            '/' + userId + '/accounts?access_token=' + UserLongLifeAccessToken,
                            'Get',
                            function (response) {

                                var pages = response.data;


                                var pagename = "";
                                for (var i = 0, len = pages.length; i < len; i++) {



                                    var page = pages[i];
                                    pagename += "<strong>" + page.name + "</strong><br><br>";
                                    console.log(page);
                                    console.log("page");
                                    $.ajax({
                                        type: "POST",
                                        url: "FacebookLeads.aspx/AddFacebookIntegration",
                                        data: "{'pageName':'" + page.name + "'," + "'pageId': '" + page.id + "'," + "'pageAccessToken': '" + page.access_token + "'," + "'userId': '" + userId + "'," + "'userAccessToken': '" + UserLongLifeAccessToken + "'}",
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
                                    console.log("page after");








                                }


                                setTimeout(function () {
                                    Swal.fire({
                                        title: 'SuccessFully Subscribe Following Pages',
                                        icon: 'success',
                                        html: pagename,
                                        showConfirmButton: true,
                                        confirmButtonColor: '#94BE5E',
                                        confirmButtonText: 'ok'
                                    }).then((result) => {
                                        if (result.isConfirmed) {
                                            setTimeout(function () {
                                                window.location.href = '/Portals/Integrations/FacebookLeads.aspx';
                                            },

                                                1500);
                                        }
                                    });
                                }, 5000);

                            });


                    }
                );



            }, { scope: 'public_profile,email,pages_show_list,ads_management,pages_manage_ads,leads_retrieval,pages_manage_metadata,pages_read_engagement' });


        }


        function SubscribePageWithLeadGun(page, access_token, integrationId) {
            console.log(page);
            console.log(access_token);
            FB.api(
                '/' + page + '/subscribed_apps',
                'post',
                { access_token: access_token, subscribed_fields: ['leadgen'] },
                function (response) {
                    if (response.success) {
                        $.ajax({
                            type: "POST",
                            url: "FacebookLeads.aspx/FacebookPageSubscribe",
                            data: "{'integrationId': '" + integrationId + "'}",
                            contentType: "application/json; charset=utf-8",
                            datatype: "json",
                            success: function (msg) {
                                var result = msg;
                                if (result === 'true') {

                                    window.location.reload();

                                } else {

                                    window.location.reload();
                                }
                            },
                            error: function (msg) {
                                console.log(msg);
                                alert("attention Some thing is going wrong please try again");
                            }
                        });
                    }

                }


            );
        }

        function UnSubScribeFacebookPages() {
            var pagename = "";
            FB.login(function (response) {

                var userId = response.authResponse.userID;
                var userAccessToken = response.authResponse.accessToken;
                FB.api('/me/accounts', function (response) {

                    var pages = response.data;


                    for (var i = 0, len = pages.length; i < len; i++) {
                        var page = pages[i];
                        pagename += "<strong>" + page.name + "</strong><br><br>";


                        FB.api(
                            '/' + page.id + '/subscribed_apps',
                            'delete',
                            { access_token: page.access_token, subscribed_fields: ['leadgen'] },
                            function (response) {
                                console.log('Successfully subscribed page', response);

                            }


                        );


                    }


                });
                $.ajax({
                    type: "POST",
                    url: "FacebookLeads.aspx/DeleteFacebookIntegration",
                    data: "{'userId': '" + userId + "'}",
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
                                window.location.href = '/Portals/Integrations/FacebookLeads.aspx';
                            },

                                1500);
                        }
                    });
                }
                    , 3000)




            }, { scope: 'public_profile,email,pages_show_list,ads_management,pages_manage_ads,leads_retrieval,pages_manage_metadata,pages_read_engagement' });

        }



    </script>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










