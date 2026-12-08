<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="LinkFbPage.aspx.cs" Inherits="CRM.Portals.Integrations.LinkFbPage" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <div class="page-wrapper">
        <div class="content container-fluid">
             <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>

             <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-gradient-blue text-white mr-2">
                            <i class="fa fa-facebook-f"></i>
                        </span>Facebook Page Inegration With Project</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="LinkFbPage.aspx"><i class="fa fa-facebook-f"></i> Integration </a></li>
                        <li class="breadcrumb-item active">Facebook Page Integration</li>
                    </ul>
                </div>
            </div>
             <div class="row"  runat="server">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h2 class="bg-gradient-blue p-3 text-white bold text-center">Link Facebook Page to Project </h2>
                            <div class="row">
                                <div class="col-lg-4 col-sm-12">
                                    <label class="form-form-label">
                                        Projects
                                    </label>
                                <asp:DropDownList ID="ddlProjectIdName" runat="server" CssClass="form-control" >
                                        </asp:DropDownList>
                                </div> 
                                <div class="col-lg-4 col-sm-12">
                                    <label class="form-form-label">
                                        Facebook Page
                                    </label>
                                <asp:DropDownList ID="ddlFacebookPageId" runat="server" CssClass="form-control" >
                                        </asp:DropDownList>
                                </div>
                                 <div class="col-lg-1"></div>
                                 <div class="col-lg-2 col-sm-12">
                               <asp:Button CssClass="btn btn-info btn-large bg-gradient-blue mt-4 w-100  center " ID="btnLinkToFB" OnClick="btnLinkToFB_Click" Text="Link" runat="server" />
                                </div>
                                <div class="col-lg-1"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row"  runat="server">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                                                     <div class="table-responsive">

                                <asp:Repeater ID="linkProjectToFB"  runat="server" OnItemCommand="linkProjectToFB_ItemCommand">
                                    <HeaderTemplate>

                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" >
                                            <thead>
                                                <tr>
                                                    
                                                    <th>Project</th>
                                                    <th>FaceBook Page</th>
                                                 


                                                    <th class="text-center">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        
                                            <tr>

                                                <td>
                                                  <%# Eval("CompanyName") %>

                                                </td>
                                                <td> <%# Eval("FacebookPageName") %> </td>
                                                
                                               
                                               
                                             
                                                <td class="text-center">
                                                      
                                                            <%--<a class="dropdown-item" href="ProjectFile.aspx">Files</a>--%>
                           
                                                            <asp:LinkButton class="btn btn-danger" runat="server" CommandName="deleteLinkProject" CommandArgument='<%#Eval("ProjectFbPageId") %>' >Delete</asp:LinkButton>

                                                        
                                                      
                                                </td>
                                            </tr>

                               

                                    </ItemTemplate>
                                    <FooterTemplate>
                                        </table>
                                    </FooterTemplate>
                                </asp:Repeater>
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
