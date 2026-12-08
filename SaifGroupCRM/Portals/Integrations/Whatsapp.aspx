<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" Async="true" AutoEventWireup="true" CodeBehind="Whatsapp.aspx.cs" Inherits="CRM.Portals.Integrations.Whatsapp" %>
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
                             <div class="form-group row mt-5">
                                                <div class="col-sm-12">
                                                   
                                                     
                                                        <asp:RadioButtonList runat="server" ID="rdoSelectType" CssClass="radio-inline" AutoPostBack="true" OnSelectedIndexChanged="rdoSelectType_SelectedIndexChanged"  RepeatColumns="3" RepeatDirection="Horizontal">
                                                            <asp:ListItem Selected="True" class="radio-inline" Value="1" ><span class="pl-2">Send Message to Leads</span> </asp:ListItem>
                                                            <asp:ListItem Value="2" class="radio-inline"><span class="pl-2"> Send Message to Cold Calling Clients</span></asp:ListItem>
                                                            <asp:ListItem Value="3" class="radio-inline"><span class="pl-2"> Select from Excel File</span></asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </div>
                                                </div>
                            <div class="row" id="divRowLeads" runat="server">
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2>Send Broad Cast Message to Leads</h2>
                                            <div class="row mt-2 mb-2 pt-2 pb-2">
                                                <div class="col-sm-4 mt-2 mb-2 pt-2 pb-2">
                                                    <asp:DropDownList ID="ddlTemplate1" runat="server" CssClass="custom-select mt-2 mb-2 pt-2 pb-2"></asp:DropDownList>
                                                </div>
                                            </div>
                                            <div class="row mt-2 mb-2 pt-2 pb-2">
                                                <div class="col-sm-12">
                                    <asp:Button CssClass="btn btn-large btn-outline-primary" Text="Send Bulk Message to Lead" runat="server" ID="btn_sendBulkMessage" OnClick="btn_sendBulkMessage_Click" />

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                                                                 </div>
                            <div class="row" id="divColdCalling" runat="server">
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2>Send Broad Cast Message to Cold Calling</h2>
                                            <div class="row mt-2 mb-2 pt-2 pb-2">
                                                <div class="col-sm-4">
                                                    <asp:DropDownList ID="ddlTemplate2" runat="server" CssClass="custom-select mt-2 mb-2 pt-2 pb-2"></asp:DropDownList>
                                                </div>
                                            </div>
                                            <div class="row mt-2 mb-2 pt-2 pb-2">
                                                <div class="col-sm-12">
                                    <asp:Button CssClass="btn btn-large btn-outline-primary" Text="Send Bulk Message to Cold Calling" runat="server" ID="btn_sendBulkMessage2" OnClick="btn_sendBulkMessage_Click" />

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                                              <div class="row" id="divRowExcel" runat="server">
                                <div class="col-sm-12">
                                    <div class="card">
                                        <div class="card-body">
                                            <h2>Send Broad Cast Message From Excel</h2>
                                         <div class="row">
                                             <div class="col-sm-6">
                                                 <div class="row">
                                                <div class="col-sm-8">
                                                    <asp:DropDownList ID="ddlTemplate3" runat="server" CssClass="custom-select"></asp:DropDownList>
                                                </div>
                                            </div>
                                                   <div class="row " >
                                                <div class="col-sm-12 m-5">
                                                    <asp:FileUpload runat="server" CssClass="file-attached" ID="uploadFile" />
                                                </div>
                                <div class="col-sm-12">
                                    <asp:Button CssClass="btn btn-large btn-outline-primary"  Text="Send Bulk Message From Excel" runat="server" ID="btnExcel" OnClick="btnExcel_ClickAsync" />
                                </div>
                            </div>
                                                 </div>
                                             <div class="col-sm-6">
                                                 <div class="row">
                                                     <div class="col-sm-12">
                                                         <h4>Simple Table Design</h4> 
                                                 <table class="table  table-striped">
                                                     <thead>
                                                         <tr>
                                                             <td><strong>Name</strong></td>
                                                             <td><strong>ContactNo</strong></td>
                                                         </tr>
                                                     </thead>
                                                     <tbody>
                                                          <tr>
                                                             <td>Ahmad</td>
                                                             <td>923189787651</td>
                                                         </tr>
                                                          <tr>
                                                             <td>Ali</td>
                                                             <td>92318937651</td>
                                                         </tr>
                                                     </tbody>
                                                 </table>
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
    </div>
   

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










