<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" Async="true" AutoEventWireup="true" CodeBehind="WhatsappTemplate.aspx.cs" Inherits="CRM.Portals.Integrations.WhatsappTemplate" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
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
                    <div class="col-sm-9">
                        <div class="row">
                            <div class="col-sm-12  mb-3">

                                <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Integrations/Whatsapp.aspx" runat="server" ID="lnkWhatsAppTemplate">Send Broadcast Message</asp:LinkButton>
                                <asp:LinkButton CssClass="btn btn-primary  largeDevicesShowOnly" href="../../Portals/Integrations/WhatsappTemplate.aspx" runat="server" ID="lnkWhatsApp"><i class="fa fa-file-alt"></i> Message Template</asp:LinkButton>


                            </div>
                        </div>

                    </div>
                    <div class="col-lg-3 text-right">
                        <ul class="list-inline-item pl-0">



                            <li class="list-inline-item">
                                <asp:LinkButton class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" ID="createNew" runat="server" href="../../Portals/Integrations/CreateWhatsappTemplate.aspx">Create New Template</asp:LinkButton>
                            </li>
                        </ul>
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
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i>Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="WhatsappTemplate.aspx"><i class="fa fa-Whatsapp"></i>Whatsapp Template</a></li>
                    </ul>
                </div>
            </div>



            <div class="row">
                <div class="col-md-12">
                    <div class="card">
                        <div class="card-body">

                            <h2 class="bg-happy-itmeo p-3 text-white bold text-center">Whatsapp Integration</h2>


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




                        </div>
                    </div>
                </div>

            </div>
            <div class="row ">
                <div class="col-sm-12">
                    <uc:msg ID="uc_msg" runat="server" />
                </div>
            </div>
            <div class="row">
                <div class="col-sm-12">
                    <table class="table table-striped table-nowrap custom-table ">
                        <thead>
                            <tr>


                                <th>Template Name</th>
                                <th>Language</th>



                                <th>Category</th>

                                <th>Status</th>
                                <th>Action</th>


                            </tr>
                        </thead>

                        <tbody>
                            <asp:Repeater ID="rptWhatsappMessageTemplate" OnItemCommand="rptWhatsappMessageTemplate_ItemCommand" runat="server">
                                <ItemTemplate>

                                    <tr>



                                        <td class="text-wrap"><%# Eval("name") %></td>
                                        <td class="text-wrap"><%# Eval("language") %></td>


                                        <td class="text-wrap"><%# Eval("category") %></td>
                                        <td class="text-wrap"><%# Eval("status") %></td>

                                           <td class="text-center">
                                                            <div class="dropdown dropdown-action">
                                                                <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                <div class="dropdown-menu dropdown-menu-right">
                                                                    <asp:LinkButton class="dropdown-item" runat="server" ID="btnDeleteLink"  CommandName="deletetemplate" OnClientClick="return confirm('Do you want to delete this Customer?');" CommandArgument='<%#Eval("name") %>'>Delete Message Template</asp:LinkButton>
                                                                    <%--  <asp:LinkButton class="dropdown-item" runat="server" ID="btnUpdateStatusClientLink" CommandName="updatestatus" CommandArgument='<%#Eval("ClientId") %>'>Update Lead Status</asp:LinkButton>--%>
                 
                                                                </div>
                                                            </div>
                                                        </td>



                                    </tr>

                                </ItemTemplate>

                            </asp:Repeater>
                        </tbody>


                    </table>
                </div>
            </div>
        </div>
    </div>




</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>










