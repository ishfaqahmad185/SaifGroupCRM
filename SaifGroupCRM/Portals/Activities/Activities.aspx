<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" EnableViewState="true" AutoEventWireup="true" CodeBehind="Activities.aspx.cs" Inherits="CRM.Portals.Activities.Activities" %>


<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
        .breadcrumli{
            width:20% !important;
        }
    </style>
     

    
    <div class="page-wrapper">

        <!-- Page Content -->
        <div class="content container-fluid">

            <!-- Page Wrapper -->

            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>
            <div class="crms-title row bg-white">
                <div class="col">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-user"></i>
                        </span>Activities </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Activities</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                   <%-- <div class="col">

                        <div class="dropdown">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false">All Clients</a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="#">Recently Viewed</a>
                                <a class="dropdown-item" href="#">Items I'm following</a>
                                <a class="dropdown-item" href="#">All Clients</a>
                                <a class="dropdown-item" href="#">All Closed Clients</a>
                                <a class="dropdown-item" href="#">All Open Clients</a>
                                <a class="dropdown-item" href="#">Converted Clients</a>
                                <a class="dropdown-item" href="#">My Open Clients</a>
                                <a class="dropdown-item" href="#">Todays Clients</a>
                            </div>
                        </div>
                    </div>--%>
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">

                           <%-- <li class="dropdown list-inline-item add-lists">
                                <a class="dropdown-toggle recently-viewed pr-2" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
                                    <div class="nav-profile-text">
                                        <i class="fa fa-cog" aria-hidden="true"></i>
                                    </div>
                                </a>
                                <div class="dropdown-menu">
                                    <a class="dropdown-item" href="#">Choose Columns</a>
                                    <a class="dropdown-item" href="#">Group Columns</a>
                                    <a class="dropdown-item" href="#">Sharing Settings</a>
                                    <a class="dropdown-item" href="#">Rename</a>
                                    <a class="dropdown-item" href="#">Clone</a>
                                    <a class="dropdown-item" href="#">Delete</a>
                                </div>
                            </li>--%>
                            <li class="dropdown list-inline-item add-lists">
                                <a class="dropdown-toggle recently-viewed pr-2" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
                                    <div class="nav-profile-text">
                                        <i class="fa fa-th" aria-hidden="true"></i>
                                    </div>
                                </a>
                                <div class="dropdown-menu">
                                    <a class="dropdown-item" href="Clients.aspx">List View</a>
                                    <a class="dropdown-item" href="project-kanban-view.aspx">Kanban View</a>
                                    <%--<a class="dropdown-item" href="#" data-toggle="modal" data-target="#add-new-list">Add New List View</a>--%>
                                </div>
                            </li>

                           <%-- <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-task" data-toggle="modal" data-target="#add_lead">New Client</a>
                            </li>--%>
                        </ul>
                    </div>
                </div>
            </div>
            <!-- /Page Header -->

            <!-- Content Starts -->
            <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">

                            <hr />
                            <div class="table-responsive">

                                <asp:Repeater ID="Repeater1" runat="server">

                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                            <thead>
                                                <tr>
                                                   <%-- <th>
                                                        <label class="container-checkbox checkboxHeader">
                                                            <input type="checkbox">
                                                            <span class="checkmark"></span>
                                                        </label>
                                                    </th>--%>

                                                    <th>Display Name</th>
                                                    <th>Client Email</th>
                                                    <th>Client Contact</th>
                                                    <th>Status</th>
                                                    <th>Date|Time</th>
                                                    <%--<th class="text-right">Actions</th>--%>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>
                                           <%-- <td class="checkBox">
                                                <label class="container-checkbox checkboxTable">
                                                    <input type="checkbox">
                                                    <span class="checkmark"></span>
                                                </label>
                                            </td>--%>
                                            <td>
                                                <%--<asp:LinkButton runat="server" CommandName="clientdetails" CommandArgument='<%#Eval("ClientId") %>'><span class="person-circle-a person-circle"><%# Eval("ClientFirstName").ToString().Substring(0,1) %><%# Eval("ClientLastName").ToString().Substring(0,1) %></span></asp:LinkButton>--%>

                                                <%# Eval("ClientName") %>	
                                            </td>

                                            <td><%# Eval("mailAddress") %> </td>
                                            <td><%# Eval("ClientContact") %> </td>
                                            <td><%# Eval("StatusName") %></td>
                                            <td><%# Eval("create_at","{0:dd/MMM/yyyy | hh:mm:ss tt}") %></td>
                                        <%--    <td class="text-center">
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="editclient" CommandArgument='<%#Eval("ClientId") %>' Text="Edit This Client">Edit This Client</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="deleteclient" CommandArgument='<%#Eval("ClientId") %>'>Delete This Client</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="updatestatus" CommandArgument='<%#Eval("ClientId") %>'>Update Client Status</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="updateassignto" CommandArgument='<%#Eval("ClientId") %>'>Assign Team Member Change</asp:LinkButton>
                                                    </div>
                                                </div>
                                            </td>--%>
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
            <!-- /Content End -->

        </div>
        <!-- /Page Content -->

    </div>
    <!-- /Page Wrapper -->


</asp:Content>