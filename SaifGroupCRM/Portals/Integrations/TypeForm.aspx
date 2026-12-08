<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="TypeForm.aspx.cs" Inherits="CRM.Portals.Integrations.TypeForm" %>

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
                            <i class="fa fa-file"></i>
                        </span>Type Form Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="TypeForm.aspx"><i class="fa fa-file"></i>Type Form Integration</a></li>
                    </ul>
                </div>
            </div>
           
            <div class="row">
                <div class="col-md-12">
                        <div class="card">
                        <div class="card-body">
                            <h2 class="bg-happy-itmeo p-3 text-white bold text-center">Type Form Integration</h2>
                            <div class="row">
                                <div class="col-sm-2"></div>
                                <div class="col-sm-8">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="90px" />

                                            <i class="fa fa-arrow-left fa-2x text-info"></i>

                                            <img src="../../assets/img/typeform.png" width="50px" />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>TypeForm Integration</h3>
                                           
                                                <p class="pt-3 ">Receive new leads from your Google Ads Lead Form Extensions in your CRM.


                      Enter a name for your form below, then click on SHOW INSTRUCTIONS to get personalised
                      instructions to connect your CRM account to TypeForm
                                                </p>

                                            
                                        
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <label class="btn btn-large w-100 btn-info"> Update Instructions</label>
                                        </div>
                                        <div class="col-sm-12 pt-3">
                                            <h3>Steps to Connect to TypeForm:</h3>
                                        </div>
                                          <div class="col-sm-12 pt-3">
                                           <span>1. In TypeForm, edit the form and click the CONNECT tab</span>
                                        </div>
                                        <div class="col-sm-12 pt-3">
                                           <span>2. Click the Webhooks button</span>
                                        </div>
                                        <div class="col-sm-12 pt-3">
                                           <span>3. Click on Add a webhook</span>
                                        </div>
                                           <div class="col-sm-12 pt-3">
                                               <img src="../../assets/img/TypeForm1.png" width="100%" />
                                               </div>
                                          <div class="col-sm-12 pt-3">
                                               <img src="../../assets/img/TypeForm2.png" width="100%" />
                                               </div>

                                         <div class="col-sm-12 pt-3">
                                           <span>4. Copy and paste the link below into the Endpoint field:</span>
                                        </div>

                                    
                                    <div class="col-sm-12  pt-3">
                                      
                                     <label class="form-label"><strong>Webhook URL</strong></label>
<asp:TextBox TextMode="MultiLine" Rows="2" runat="server" ID="txtWebhookUrl"  readonly="true" CssClass="font-18 form-control bold font-weight-bold" ></asp:TextBox>
                                    </div>

                                        <div class="col-sm-12 pt-3">
                                               <img src="../../assets/img/TypeForm3.png" width="100%" />
                                               </div>
                                        <div class="col-sm-12 pt-3">
                                           <span>6. Toggle the switch ON to enable the webhook<br /><br />

7. That's it! You can click on View deliveries to send a test lead, or submit a test lead on your form manually.</span>
                                        </div>

                                        <div class="col-sm-12 pt-3">
                                               <img src="../../assets/img/TypeForm4.png" width="100%" />
                                               </div>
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










