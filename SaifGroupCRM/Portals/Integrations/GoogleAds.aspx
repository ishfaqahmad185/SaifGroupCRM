<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="GoogleAds.aspx.cs" Inherits="CRM.Portals.Integrations.GoogleAds" %>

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
                        <span class="page-title-icon bg-happy-itmeo text-white mr-2">
                            <i class="fa fa-google"></i>
                        </span>Google Ads Lead Extension Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="GoogleAds.aspx"><i class="fa fa-google"></i> Google Ads Integration</a></li>
                    </ul>
                </div>
            </div>
           
            <div class="row">
                <div class="col-md-12">
                        <div class="card">
                        <div class="card-body">
                            <h2 class="bg-happy-itmeo p-3 text-white bold text-center">Google Ads Lead Extension Integration</h2>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="90px" />

                                            <i class="fa fa-arrow-left fa-2x text-info"></i>

                                            <img src="../../assets/img/adwords.png" width="50px" />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Google Ads Lead Extension Integration</h3>
                                            <h4>
                                                <pre class="pt-3 largeDevicesShowOnly">Receive new leads from your Google Ads Lead Form Extensions in your CRM.

In your Google Ads account, go to the Lead Form Extension(s) you want to connect, 
expand the 'Lead Delivery Option' section, and enter the values below: </pre>

                                            </h4>
                                            <p class="smallDevicesShowOnly">
                                                Receive new leads from your Facebook & Instagram Lead Ads into your CRM account.

Tap 'Sign in with Facebook' and select the Facebook Pages you want to receive leads from.
                                            </p>
                                        </div>
                                    </div>
                                    <div class="col-sm-12">
                                      
                                     <label class="form-label"><strong>Webhook URL</strong></label>
<asp:TextBox runat="server" ID="txtWebhookUrl"  readonly="true" CssClass="font-18 form-control bold font-weight-bold" ></asp:TextBox>
                                    </div>
                                    <div class="col-sm-12 pt-3">
                                      
                                     <label class="form-label"><strong>Key</strong></label>
<asp:TextBox runat="server" ID="txtKey"  readonly="true" CssClass="font-18 form-control bold font-weight-bold" ></asp:TextBox>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
   

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










