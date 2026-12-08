<%@ Page Title="" Language="C#"  MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="Integrations.aspx.cs" Inherits="SaifGroupCRM.Portals.Integrations.Integrations"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                            <i class="fa fa-gears fa-spin"></i>
                        </span>Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa fa-gears"></i> Integration </a></li>
                        
                    </ul>
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/facebook.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Facebook Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    Receive new leads from facebook & instagram Lead Ads in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    <span class="text-left float-left" id="spnStatusfacebook"  runat="server">Not Connected</span><span class="text-right float-right text-info"><a href="../../Portals/Integrations/FacebookLeads.aspx"><span id="spnConnectedFacebook"  runat="server"> Connect </span> <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/adwords.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Google Ads Lead Extension Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                   Receive new leads from your Google Ads Lead Form Extensions in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    <span class="text-right float-right text-info"><a href="../../Portals/Integrations/GoogleAds.aspx"> Configure <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                          
                            </div>
                            </div>
                                </div>
                            </div>
                            <div class="row">
                                  <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/csv.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Import Clients From CSV</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                   Bulk import contacts from a CSV file into your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                          <span class="text-right float-right text-info"><a href="../../Portals/Integrations/ImportClientsInBulk.aspx"> Import  <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                                     <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/web(1).png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Custom Website</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                             Receive new leads from Custom Website in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                          <span class="text-right float-right text-info"><a href="../../Portals/Integrations/CustomApi.aspx"> Configure  <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                            </div>
                                  <div class="row">
                                  <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/typeform.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Type Form Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                  Receive new leads from TypeForm in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                          <span class="text-right float-right text-info"><a href="../../Portals/Integrations/TypeForm.aspx"> Configure  <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                                        <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/wordpress.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Wordpress Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    Receive new leads from WordPress Website in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                         <span class="text-right float-right text-info"><a href="../../Portals/Integrations/CommingSoon.aspx"> Configure  <i class="fa fa-arrow-right text-info"></i> </a></span>

                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                            </div>
                            <div class="row">
                                 <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/whatsapp.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Whatsapp Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    Receive new leads from Whatsapp and send message, share file with whatsapp
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    <span class="text-left float-left" id="spnWhatsappNotConnected"  runat="server">Not Connected</span><span class="text-right float-right text-info"><a href="../../Portals/Integrations/WhatsappConfiguration.aspx"><span id="spnWhatsappConnected"  runat="server"> Connect </span> <i class="fa fa-arrow-right text-info"></i> </a></span>


                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                            </div>
                         <%--         <div class="row">
                                
                             <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/tik-tok.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>TikTok Integration</h4>
                             
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    Receive new leads from Tik-Tok Lead Ads in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                                    <span class="text-left float-left" id="Span1"  runat="server">Not Connected</span><span class="text-right float-right text-info"><a href="../../Portals/Integrations/CommingSoon.aspx"><span id="Span2"  runat="server"> Connect </span> <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                                        <div class="col-md-6">
                                    <div class="card">
                        <div class="card-body bg-light">
                             <div class="row">
                                <div class="col-sm-2">
                                    <img src="../../assets/img/linkedin.png" width="50" />
                                    </div>
                                    <div class="col-sm-10 pt-2 ">
                                    <h4>Linkedin Website</h4>
                              
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                             Receive new leads from Linkedin in your CRM
                                </div>
                            </div>
                            <div class="row pt-2">
                                <div class="col-sm-12 text-mute">
                          <span class="text-right float-right text-info"><a href="../../Portals/Integrations/CommingSoon.aspx"> Configure  <i class="fa fa-arrow-right text-info"></i> </a></span>
                                </div>
                            </div>
                            </div>
                            </div>
                                </div>
                            </div>--%>
                </div>
                    </div>
                </div>
                
            </div>
            </div>
        </div>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
