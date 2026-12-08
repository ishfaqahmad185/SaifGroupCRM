<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" Async="true" AutoEventWireup="true" CodeBehind="WhatsappSingle.aspx.cs" Inherits="CRM.Portals.Integrations.WhatsappSingle" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="../../assets/plugins/morris/morris.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
        a:hover {
            cursor: pointer;
        }


        .mt-4-5 {
            margin-top: 2.5rem !important;
        }
        .radio-inline {
  position: relative;
  display: inline-block;
  padding-left: 20px;
  margin-bottom: 0;
  font-weight: 400;
  vertical-align: middle;
  cursor: pointer;
}
   
    </style>

    <div class="page-wrapper">
        <div class="content container-fluid">

            
              <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <div class="col-sm-12">
                        <div class="row">
                            <div class="col-sm-12  mb-3">
                       
                                <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/Integrations/Whatsapp.aspx" runat="server" ID="lnkWhatsAppTemplate">Send Broadcast Message</asp:LinkButton>
                                <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Integrations/WhatsappTemplate.aspx" runat="server" ID="lnkWhatsApp"><i class="fa fa-file-alt"></i> Message Template</asp:LinkButton>

                            </div>
                        </div>

                    </div>
                </div>
            </div>
           
            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-happy-itmeo text-white mr-2">
                            <i class="fa fa-whatsapp"></i>
                        </span>Whatsapp Lead Info</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i> Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="Whatsapp.aspx"><i class="fa fa-whatsapp"></i> Whatsapp</a></li>
                    </ul>
                </div>
            </div>
            <div class="row">
                <div class="col-sm-12">
                    <uc:msg runat="server" ID="uc_msg" />
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                        <div class="card">
                        <div class="card-body">
                            <h2 class="bg-gradient-primary p-3 text-white bold text-center">Whatsapp Integration</h2>
                           
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-12 text-center p-2">
                                            <img src="../../assets/img/logo2.png" width="90px" />

                                            <i class="fa fa-arrow-left fa-2x text-info"></i>

                                            <img src="../../assets/img/Whatsapp.png" width="50px" />
                                        </div>
                                    </div>
                          
                                </div>
                            </div>
                       
                            <div class="row"  runat="server">
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2>Send Single Message</h2>
                                           
                                            <div class="row m-3">
                                                <div class="col-sm-4">
                                                   <label class="label pt-2">Phone No (With Country Code)</label> 
                                                </div>
                                                <div class="col-sm-6">
                                                    <asp:TextBox runat="server" ID="txtPhoneNo"  CssClass="form-control" placeholder="Enter Phone no with country code"></asp:TextBox>
                                                </div>
                                            </div>
                                               <div class="row m-3">
                                                <div class="col-sm-4">
                                                   <label class="label pt-2">Message</label> 
                                                </div>
                                                <div class="col-sm-6">
                                                    <asp:TextBox runat="server" ID="txtMessage" TextMode="MultiLine" Rows="3"  CssClass="form-control" placeholder="Enter Message"></asp:TextBox>
                                                </div>
                                            </div>

                                              <div class="row m-3">
                                                <div class="col-sm-12 text-center">
                                                    <asp:LinkButton CssClass="btn btn-primary text-center float-center" ID="btnSendMessage" OnClick="btnSendMessage_Click" runat="server"><i class="fa fa-paper-plane"></i> Send Message</asp:LinkButton>
                                                    <asp:LinkButton CssClass="btn btn-danger text-center float-center" ID="btnClear" OnClick="btnClear_Click" runat="server"><i class="fa fa-trash"></i> Clear Message</asp:LinkButton>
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

        </div>
    </div>
   

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










