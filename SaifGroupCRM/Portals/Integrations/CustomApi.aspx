<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="CustomApi.aspx.cs" Inherits="CRM.Portals.Integrations.CustomApi" %>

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
                            <i class="fa fa-firefox"></i>
                        </span>Custom Website Integration</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="CustomApi.aspx"><i class="fa fa-firefox"></i>Custom Website Integration</a></li>
                    </ul>
                </div>
            </div>
           
            <div class="row">
                <div class="col-md-12">
                        <div class="card">
                        <div class="card-body">
                            <h2 class="bg-happy-itmeo p-3 text-white bold text-center">Custom Website Integration</h2>
                            <div class="row">
                                <div class="col-sm-2"></div>
                                <div class="col-sm-8">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="90px" />

                                            <i class="fa fa-arrow-left fa-2x text-info"></i>

                                            <img src="../../assets/img/web(1).png" width="50px" />
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12 p-2 text-center">
                                            <h3>Custom Website Integration</h3>
                                           
                                                <p class="pt-3 ">Receive new leads from your Custom Website  in your CRM.


                      Enter a name for your form below, then click on SHOW INSTRUCTIONS to get personalised
                      instructions to connect your CRM account to Custom Website
                                                </p>

                                            
                                        
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <label class="btn btn-large w-100 btn-info"> Update Instructions</label>
                                        </div>
                                        <div class="col-sm-12 pt-3">
                                            <h3>Steps to Connect to Custom Website:</h3>
                                        </div>
                                          <div class="col-sm-12 pt-3">
                                           <span>1. Send Post Request to the Api Given Below</span>
                                        </div>
                                        <div class="col-sm-12 pt-3">
                                      
                                     <label class="form-label"><strong>Webhook URL</strong></label>
<asp:TextBox TextMode="MultiLine" Rows="2" runat="server" ID="txtWebhookUrl"  readonly="true" CssClass="font-18 form-control bold font-weight-bold" ></asp:TextBox>
                                    </div>  
                                        <div class="col-sm-12 pt-3">
                                      
                                            <span>2. Send the following data in json format.</span>
                                    

                                   </div> 
                                        
                                        <div class="col-sm-12 pt-3">
                                      
                                            <pre>
 {
  "lead_id": "lead_id",
  "api_version": "api_version",
  "first_name": "first_name",
  "last_name": "last_name",
  "phone_no": "phone_no",
  "email": "email",
  "country": "country",
  "city": "city",
  "full_name": "full_name"
 
}
                                            </pre>
                                    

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










