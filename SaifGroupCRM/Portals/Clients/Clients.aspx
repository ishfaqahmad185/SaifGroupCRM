<%@ Page Title="" Async="true" Language="C#" MasterPageFile="~/Master/MasterPage.Master" MaintainScrollPositionOnPostback="true" EnableViewState="true" AutoEventWireup="true"  CodeBehind="Clients.aspx.cs" Inherits="CRM.Portals.Clients.Clients" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
<%@ Register Src="~/UserControl/UC_Pagination.ascx" TagPrefix="uc1" TagName="UC_Pagination" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../../assets/plugins/bootstrap-datepicker/flatpickr.min.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">




    <style>
        .breadcrumli {
            width: 20% !important;
        }

        a {
            text-decoration: none
        }

        h4 {
            text-align: center;
            margin: 30px 0;
            color: #444
        }

        .display-6 {
            font-size: 1.2rem;
            font-weight: 300;
            line-height: 1.2;
        }

        .main-timeline {
            position: relative
        }

        .person-circle-b {
            background: #009efb !important;
        }

        .person-circle-c {
            background: #ffbc34 !important;
        }

        .person-circle-team {
            background: #01fa71 !important;
        }



        /******************* Timeline Demo - 3 *****************/
        .main-timeline3 {
            overflow: hidden;
            position: relative
        }

            .main-timeline3:before {
                content: "";
                width: 10px;
                height: 100%;
                border: 3px solid #959595;
                position: absolute;
                top: 40px;
                left: 50%;
                transform: translateX(-50%)
            }

            .main-timeline3 .timeline {
                width: 50%;
                padding: 10px 60px 10px 100px;
                float: right;
                position: relative
            }

                .main-timeline3 .timeline:before {
                    content: "";
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    background: #3d54c4;
                    border: 5px solid #fff;
                    box-shadow: 0 0 1px 5px #3d54c4;
                    position: absolute;
                    top: 42px;
                    left: -20px
                }

            .main-timeline3 .timeline-content {
                display: block;
                background: #e9e9e7;
                padding: 70px 30px 20px;
                box-shadow: 0 0 10px rgba(0, 0, 0, .2) inset;
                position: relative
            }

                .main-timeline3 .timeline-content:hover {
                    text-decoration: none
                }

            .main-timeline3 .year {
                display: block;
                width: 98%;
                height: 50px;
                background: #3d54c4;
                padding: 0 0 0 50px;
                font-size: 12px;
                font-weight: 800;
                color: #fff;
                line-height: 50px;
                box-shadow: 0 0 20px rgba(0, 0, 0, .4) inset;
                border-radius: 10px 10px 10px 0;
                position: absolute;
                top: 20px;
                left: -20px
            }

                .main-timeline3 .year:before {
                    content: "";
                    border-top: 40px solid #3d54c4;
                    border-left: 20px solid transparent;
                    border-bottom: 20px solid transparent;
                    position: absolute;
                    bottom: -60px;
                    left: 0
                }

            .main-timeline3 .title {
                font-size: 18px;
                font-weight: 600;
                text-transform: uppercase;
                color: #4a4a4a
            }

            .main-timeline3 .description {
                font-size: 14px;
                color: #6f6f6f;
                margin: 0 0 5px
            }

            .main-timeline3 .timeline:nth-child(2n) {
                padding: 10px 100px 10px 60px;
                text-align: right
            }

                .main-timeline3 .timeline:nth-child(2n):before {
                    left: auto;
                    right: -20px;
                    background: #3d54c4;
                    box-shadow: 0 0 1px 5px #3d54c4
                }

                .main-timeline3 .timeline:nth-child(2n) .year {
                    padding-right: 15px;
                    border-radius: 10px 10px 0;
                    left: auto;
                    right: -20px;
                    background: #3d54c4
                }

                    .main-timeline3 .timeline:nth-child(2n) .year:before {
                        border-left: none;
                        border-right: 20px solid transparent;
                        left: auto;
                        right: 0;
                        border-top-color: #3d54c4
                    }

            .main-timeline3 .timeline:nth-child(2) {
                margin-top: 140px
            }

            .main-timeline3 .timeline:nth-child(odd) {
                margin: -140px 0 0
            }

            .main-timeline3 .timeline:nth-child(even) {
                margin-bottom: 60px
            }

            .main-timeline3 .timeline:first-child,
            .main-timeline3 .timeline:last-child:nth-child(even) {
                margin: 0
            }

            .main-timeline3 .timeline:nth-child(3n):before {
                background: #3d54c4;
                box-shadow: 0 0 1px 5px #3d54c4
            }

            .main-timeline3 .timeline:nth-child(3n) .year {
                background: #3d54c4
            }

                .main-timeline3 .timeline:nth-child(3n) .year:before {
                    border-top-color: #3d54c4
                }

            .main-timeline3 .timeline:nth-child(4n):before {
                background: #3d54c4;
                box-shadow: 0 0 1px 5px #3d54c4
            }

            .main-timeline3 .timeline:nth-child(4n) .year {
                background: #3d54c4
            }

        .year4 {
            background: #8cc43d;
            box-shadow: 0 0 1px 5px #3d54c4
        }

        .main-timeline3 .timeline:nth-child(4n) .year:before {
            border-top-color: #3d54c4
        }

        @media only screen and (max-width:990px) {
            .main-timeline3:before {
                top: 8%
            }

            .main-timeline3 .timeline {
                padding: 10px 10px 10px 100px
            }

                .main-timeline3 .timeline:nth-child(2n) {
                    padding: 10px 100px 10px 10px
                }
        }

        @media only screen and (max-width:767px) {
            .main-timeline3:before {
                width: 8px;
                top: 0;
                left: 12px;
                transform: translateX(0)
            }

            .main-timeline3 .timeline,
            .main-timeline3 .timeline:nth-child(even),
            .main-timeline3 .timeline:nth-child(odd) {
                width: 100%;
                float: none;
                text-align: left;
                padding: 0 0 0 60px;
                margin: 0 0 30px
            }

                .main-timeline3 .timeline:before,
                .main-timeline3 .timeline:nth-child(2n):before {
                    width: 20px;
                    height: 20px;
                    border: 3px solid #fff;
                    top: 38px;
                    left: 6px
                }

                .main-timeline3 .timeline:nth-child(2n) .year {
                    right: auto;
                    left: -20px;
                    border-radius: 10px 10px 10px 0
                }

                    .main-timeline3 .timeline:nth-child(2n) .year:before {
                        border-left: 20px solid transparent;
                        border-bottom: 20px solid transparent;
                        border-right: none;
                        right: auto;
                        left: 0
                    }
        }

        .modal.show .modal-dialog1 {
  -webkit-transform: none;
  transform: none;
}
        @media (min-width: 576px) {
            .modal-dialog1 {
                max-width: 750px;
                margin: 1.75rem auto;
            }

            .modal-dialog1 {
                position: relative;
                width: auto;
                margin: .5rem;
                pointer-events: none;
            }

            *, ::after, ::before {
                box-sizing: border-box;
            }
        }
        .modal-footer {
            display:block !important;
  padding: .75rem;
  border-top: 1px solid #dee2e6;
  border-bottom-right-radius: calc(.3rem - 1px);
  border-bottom-left-radius: calc(.3rem - 1px);
}

        .modal-body1{
    height: 68vh;
    overflow-y: auto;
    display: flex;
flex-direction: column-reverse;
}

        .chatgray {
 
  background-color: #d8d8d8 !important;
  padding: 0px 20px;
  padding-top:10px !important;
  padding-bottom:0px !important;
  color: black !important;
  border-radius: 25px;


  
}

        
        .chatgreen {
 
  background-color: #afe0b4 !important;
  padding: 0px 20px;
  padding-top:10px !important;
  padding-bottom:0px !important;
  color: black !important;
  border-radius: 25px;

}
        .chatSpan1{
            font-size: 12px !important;
            float:left !important;
        }
         .chatSpan2{
            font-size: 12px !important;
            float:right !important;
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
            <div class="crms-title row bg-white ">
                <div class="col">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-user"></i>
                        </span>Leads </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Leads</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <div class="col-lg-9 " runat="server" id="divBtnAssignLeadsInBluk">
                        <%--   <div class="dropdown smallDevicesShowOnly">
									<a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"> <i class="fa fa-tasks"> </i> Actions</a>
									<div class="dropdown-menu" style="">
										<asp:LinkButton CssClass="btn btn-primary w-100  text-white" href="../../Portals/Clients/Clients.aspx" runat="server" ID="LinkButton1"><i class="fa fa-eye"></i> View All Leads</asp:LinkButton>
                        <asp:LinkButton CssClass="btn btn-light w-100" href="../../Portals/Clients/AssignClientsInBluk.aspx" runat="server" ID="LinkButton2"><i class="fas fa-users"></i> Assign Leads in Bluk</asp:LinkButton>
                        <asp:LinkButton runat="server" CssClass="btn btn-light w-100  " ID="lnkExportToExcelMobile" OnClick="LbExportToExcel_Click"><i class="fa fa-file-excel-o" aria-hidden="true"></i> Export All Leads</asp:LinkButton>
                        <asp:LinkButton runat="server" CssClass="btn btn-light w-100  " ID="lnkExportelectedDataToExcelMobile" OnClick="lnkExportSelectedDataToExcel_Click"><i class="fa fa-file-excel-o" aria-hidden="true"></i> Export Selected Leads</asp:LinkButton>
								
                                        </div>
								</div>--%>
                        <div class="btn-group" runat="server" id="btnGroupView">
                            <button type="button" class="btn btn-primary">Action</button>
                            <button type="button" class="btn btn-primary dropdown-toggle dropdown-toggle-split" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                                <span class="sr-only">Toggle Dropdown</span>
                            </button>
                            <div class="dropdown-menu" style="">
                                <asp:LinkButton CssClass="btn btn-primary   dropdown-item text-white" href="../../Portals/Clients/Clients.aspx" runat="server" ID="btnClientsList"><i class="fa fa-eye"></i> View All Leads</asp:LinkButton>
                                <div class="dropdown-divider"></div>
                                <asp:LinkButton CssClass="btn btn-outline-success   dropdown-item" href="../../Portals/Clients/AssignClientsInBluk.aspx" runat="server" ID="btnAssignLeadsInBulk"><i class="fa fa-users"></i> Assign Leads in Bluk</asp:LinkButton>
                                <div class="dropdown-divider"></div>
                                <asp:LinkButton CssClass="btn btn-outline-success   dropdown-item" href="../../Portals/Clients/TranferLead.aspx" runat="server" ID="btnTransferLeads"><i class="fa fa-users"></i> Transfer Leads From Team Member</asp:LinkButton>

                                <div class="dropdown-divider"></div>
                                <asp:LinkButton CssClass="btn btn-outline-success   dropdown-item" href="../../Portals/Clients/TranferLeadDelMember.aspx" runat="server" ID="btnTransferLeadsDeleted"><i class="fa fa-users"></i> Transfer Leads From Deleted Team Member</asp:LinkButton>

                                <div class="dropdown-divider"></div>
                                <asp:LinkButton CssClass="btn btn-outline-success   dropdown-item" href="../../Portals/Clients/ChangeProjectInBluk.aspx" runat="server" ID="btnChangeProjectInBluk"><i class="fa fa-building"></i> Change Project In Bluk</asp:LinkButton>

                                <div class="dropdown-divider"></div>
                                <asp:LinkButton runat="server" CssClass="btn btn-outline-danger    dropdown-item" ID="lnkExportToExcel" OnClick="LbExportToExcel_Click"><i class="fa fa-file-excel-o" aria-hidden="true"></i> Export All Leads</asp:LinkButton>
                                <div class="dropdown-divider"></div>
                                <asp:LinkButton runat="server" CssClass="btn btn-outline-info    dropdown-item" ID="lnkExportSelectedDataToExcel" OnClick="lnkExportSelectedDataToExcel_Click"><i class="fa fa-file-excel-o" aria-hidden="true"></i> Export Selected Leads</asp:LinkButton>


                            </div>
                        </div>

                    </div>
                    <div class="col-lg-3 text-right">
                        <ul class="list-inline-item pl-0">



                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="addtask" runat="server" data-toggle="modal" data-target="#add_lead">New Lead</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
            <!-- /Page Header -->


            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel9">
                <ProgressTemplate>
                    <uc1:ProgressBar runat="server" ID="ProgressBar" />
                </ProgressTemplate>
            </asp:UpdateProgress>

            <asp:UpdatePanel runat="server" ID="UpdatePanel9" UpdateMode="Always" ChildrenAsTriggers="true">
                <ContentTemplate>
                    <!-- Content Starts -->
                    <div class="row" id="divMyClients">
                        <div class="col-md-12">
                            <div class="card mb-0">
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-lg-3">
                                            <h3><span id="spanClientName" runat="server"></span>Leads</h3>
                                        </div>
                                        <div class="col-lg-9 float-right">
                                            <asp:LinkButton runat="server" CssClass="btn btn-outline-success btn-rounded  float-right mr-2" ID="ViewAllClients" OnClick="ViewAllClients_Click">View All Leads</asp:LinkButton>
                                            <asp:LinkButton runat="server" CssClass="btn btn-primary btn-rounded text-white float-right mr-2" ID="ViewMyClients" OnClick="ViewMyClients_Click">View My Leads</asp:LinkButton>

                                        </div>

                                    </div>
                                    <hr />
                                    <asp:Panel runat="server" DefaultButton="lnkSearch">
                                        <div class="row">
                                            <div class="col-lg-12">
                                                <div class="row">
                                                    <div class="col-lg-3 col-sm-12">
                                                        <label class="form-col-form-label">Search By Name</label>
                                                        <asp:TextBox runat="server" CssClass="form-control" ID="txtSerachName" placeholder="Search By name"></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12">
                                                        <label class="form-col-form-label">Search By Phone</label>
                                                        <asp:TextBox runat="server" CssClass="form-control" ID="txtSearchPhone" placeholder="Search By Phone"></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12">
                                                        <label class="form-col-form-label">Search By Status</label>
                                                        <asp:DropDownList runat="server" CssClass="form-control custom-control" ID="ddlSearchStatus"></asp:DropDownList>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12 ">
                                                        <label class="form-col-form-label">Search By Facebook Page</label>
                                                        <asp:TextBox runat="server" CssClass="form-control" ID="txtSearchFacebook" placeholder="Search By Facebook Page"></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12  mt-2">
                                                        <label class="form-col-form-label">Search By AssignTo</label>
                                                        <asp:TextBox runat="server" CssClass="form-control" ID="txtSearchAssignTo" placeholder="Search By Assign To"></asp:TextBox>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12">
                                                        <label class="col-form-label">Search By Assign To</label>
                                                        <asp:DropDownList ID="ddlAssignToSearch" runat="server" CssClass="form-control">
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12">
                                                        <label class="col-form-label">Search by Project</label>
                                                        <asp:DropDownList ID="ddlProjectSearch" runat="server" CssClass="form-control">
                                                        </asp:DropDownList>
                                                    </div>
                                                    <div class="col-lg-3 col-sm-12 mt-5 float-right">
                                                        <asp:LinkButton runat="server" ID="lnkClear" OnClick="lnkClear_Click" CssClass="btn btn-danger float-right mr-2 ml-2"><i class="fa fa-trash"> </i> Clear</asp:LinkButton>

                                                        <asp:LinkButton runat="server" ID="lnkSearch" OnClick="lnkSearch_Click" CssClass="btn btn-primary float-right"><i class="fa fa-search"> </i> Search</asp:LinkButton>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <hr />
                                        <div class="row">
                                            <uc1:UC_Pagination runat="server" ID="UC_Pagination" />
                                        </div>

                                        <hr />
                                        <div class="table-responsive">

                                            <asp:Repeater ID="Repeater1" OnItemCommand="Repeater1_ItemCommand" runat="server">

                                                <HeaderTemplate>
                                                    <table class="table table-striped clientTable" id="example">
                                                        <thead>
                                                            <tr>


                                                                <th class="no-sort">Display Name</th>
                                                                <th>Arrived On</th>
                                                                <th>Lead Contact Info</th>


                                                                <th>Project</th>
                                                                <th>Assigned Info</th>

                                                                <th>Status</th>
                                                                <th>Assign To</th>
                                                                <th>Remarks</th>

                                                                <th class="text-right">Actions</th>
                                                            </tr>
                                                        </thead>
                                                </HeaderTemplate>

                                                <ItemTemplate>

                                                    <tr <%# (Convert.ToBoolean(Eval("IsDuplicated")))?"class='bg-warning'":"" %>>


                                                        <td>
                                                            <asp:LinkButton runat="server" CommandName="clientdetails" CommandArgument='<%#Eval("ClientId") %>'>
                                                    <span class="person-circle-b person-circle" runat="server" visible='<%# (Eval("ClientType").ToString().Substring(0,1)=="C")? true:false %>'><%# Eval("DisplayName").ToString().Substring(0,1) %></span>
                                                    <span class="person-circle-c person-circle" runat="server" visible='<%# (Eval("ClientType").ToString().Substring(0,1)=="M")? true:false %>'><%# Eval("DisplayName").ToString().Substring(0,1) %></span>
                                                    <span class="person-circle-a person-circle" runat="server" visible='<%# (Eval("ClientType").ToString().Substring(0,1)=="H")? true:false %>'><%# Eval("DisplayName").ToString().Substring(0,1) %></span>  
                                                  <span class="text-wrap"><%# Eval("ClientId") %> - <%# Eval("DisplayName") %></span> 	</asp:LinkButton>


                                                        </td>
                                                        <td><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMM, yyyy") %> <%# Convert.ToDateTime(Eval("CreatedAt")).ToString("hh:mm tt") %></td>
                                                        <td class="text-wrap">
                                                            <%# Eval("ClientContact") %>
                                                            <br />
                                                            <%# Eval("ClientMail") %> </td>
                                                        <td class="text-wrap">
                                                            <%# Eval("CompanyName") %> 
                                                        </td>




                                                        <td class="text-wrap" runat="server" visible='<%# (Eval("PageName").ToString().Length>=3)?false:true %>'><%# Eval("AssignDate") %>
                                                            <br />
                                                            <%# Eval("FormName") %> - From Facebook Page (
                                                 <%# Eval("PageName") %> )
                                                        </td>
                                                        <td class="text-wrap" runat="server" visible='<%# (Eval("PageName").ToString().Length>=3)?true:false %>'><%# Eval("AssignDate") %>
                                                            <br />
                                                            <%# Eval("FormName") %> 
                                                        </td>
                                                        <td class="text-wrap"><%# Eval("StatusName") %></td>
                                                        <td class="task-wrap"><%# Eval("AssignName") %></td>
                                                        <td class="task-wrap tdClient" runat="server" visible='<%# (Convert.ToBoolean(Eval("IsDuplicated"))==true)?false:true %>'><span id="tdDetail" class="text-wrap tdDetail"><%# Eval("Details") %> </span>
                                                            <input type="hidden" id="hdnClientId" value='<%# Eval("ClientId") %>' />

                                                        </td>
                                                        <td runat="server" visible='<%# (Convert.ToBoolean(Eval("IsDuplicated"))==true)?true:false %>'>
                                                            <span id="tdRemarks" class="text-wrap"><%# Eval("Remarks") %> </span>

                                                        </td>

                                                        <td class="text-center">
                                                            <div class="dropdown dropdown-action">
                                                                <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                <div class="dropdown-menu dropdown-menu-right">
                                                                    <asp:LinkButton class="dropdown-item" runat="server" ID="btnEdithClientLink" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1||Convert.ToBoolean(Request.Cookies["userInfo"]["IsSuperUser"])==true)?true:false %>' CommandName="editclient" CommandArgument='<%#Eval("ClientId") %>' Text="Edit This Client">Edit This Lead</asp:LinkButton>
                                                                    <asp:LinkButton class="dropdown-item" runat="server" ID="btnDeleteClientLink" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1||Convert.ToBoolean(Request.Cookies["userInfo"]["IsSuperUser"])==true)?true:false %>' CommandName="deleteclient" CommandArgument='<%#Eval("ClientId") %>'>Delete This Lead</asp:LinkButton>
                                                                    <%--  <asp:LinkButton class="dropdown-item" runat="server" ID="btnUpdateStatusClientLink" CommandName="updatestatus" CommandArgument='<%#Eval("ClientId") %>'>Update Lead Status</asp:LinkButton>--%>
                                                                    <asp:LinkButton class="dropdown-item" runat="server" ID="btnUpdateClientTeamLink" CommandName="updateassignto" CommandArgument='<%#Eval("ClientId") %>' Visible='<%# !Request.Cookies["userInfo"]["RoleId"].Equals("5")%>'>Assign Team Member Change</asp:LinkButton>
                                                                    <asp:LinkButton class="dropdown-item" runat="server" ID="btnShareClientLink" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["UserId"])==Convert.ToInt32( (!string.IsNullOrEmpty(Eval("AssignTo").ToString())? Eval("AssignTo"):-1 )) ||Convert.ToInt32(Request.Cookies["userInfo"]["UserId"])==Convert.ToInt32(!string.IsNullOrEmpty(Eval("LeadsOwner").ToString())? Eval("LeadsOwner"):-1 ))?true:false %>' CommandName="sharelead" CommandArgument='<%#Eval("ClientId") %>'><i class="fa fa-share"></i> Share Lead</asp:LinkButton>


                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>

                                                </ItemTemplate>

                                                <FooterTemplate>
                                                    </table>
                                                </FooterTemplate>
                                            </asp:Repeater>


                                        </div>
                                        <div class="row">
                                            <uc1:UC_Pagination runat="server" ID="UC_Pagination1" />
                                        </div>
                                    </asp:Panel>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- /Content End -->


                    <!-- Content Starts -->
                    <div class="row mt-3 pt-3" id="divMyTeamClientsDetail" runat="server">
                        <div class="col-md-12">
                            <div class="card mb-0">
                                <div class="card-body">
                                    <h3>Team - Leads Info</h3>

                                    <hr />
                                    <div class="table-responsive">

                                        <asp:Repeater ID="gvMyTeamInfo" runat="server" OnItemCommand="gvMyTeamInfo_ItemCommand">

                                            <HeaderTemplate>
                                                <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example2">
                                                    <thead>
                                                        <tr>


                                                            <th>Display Name</th>
                                                            <th>Total Leads </th>
                                                            <th>Total New Leads</th>


                                                            <th>Total Successfull</th>
                                                            <th>Total Lost</th>



                                                        </tr>
                                                    </thead>
                                            </HeaderTemplate>

                                            <ItemTemplate>

                                                <tr>

                                                    <td>
                                                        <asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'><span class="person-circle-team person-circle"><%# Eval("DisplayName").ToString().Substring(0,1) %></span>       <%# Eval("DisplayName") %>	</asp:LinkButton>

                                                    </td>

                                                    <td class="text-wrap text-center">
                                                        <asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalLeads") %></asp:LinkButton>
                                                    </td>
                                                    <td class="text-wrap text-center">
                                                        <asp:LinkButton runat="server" CommandName="teamdetail-newleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalNewLeads") %></asp:LinkButton>
                                                    </td>
                                                    <td class="text-wrap text-center">
                                                        <asp:LinkButton runat="server" CommandName="teamdetail-successleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalSuccessLeads") %></asp:LinkButton>
                                                    </td>
                                                    <td class="text-wrap text-center">
                                                        <asp:LinkButton runat="server" CommandName="teamdetail-lostleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalLostLeads") %></asp:LinkButton>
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




                    <!-- /Content End -->


                    <div class="modal fade" id="add-new-list">
                        <div class="modal-dialog">
                            <div class="modal-content">

                                <!-- Modal Header -->
                                <div class="modal-header">
                                    <h4 class="modal-title">Add New List View</h4>
                                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                                </div>

                                <!-- Modal body -->
                                <div class="modal-body">
                                    <form class="forms-sample">
                                        <div class="form-group row">
                                            <label for="view-name" class="col-sm-4 col-form-label">New View Name</label>
                                            <div class="col-sm-8">
                                                <input type="text" class="form-control" id="view-name" placeholder="New View Name">
                                            </div>
                                        </div>
                                        <div class="form-group row pt-4">
                                            <label class="col-sm-4 col-form-label">Sharing Settings</label>
                                            <div class="col-sm-8">
                                                <div class="form-group">
                                                    <div class="form-check">
                                                        <label class="form-check-label">
                                                            <input type="radio" class="form-check-input" name="optionsRadios" id="optionsRadios1" value="">
                                                            Just For Me <i class="input-helper"></i>
                                                        </label>
                                                    </div>
                                                    <br />
                                                    <div class="form-check">
                                                        <label class="form-check-label">
                                                            <input type="radio" class="form-check-input" name="optionsRadios" id="optionsRadios2" value="option2" checked="">
                                                            Share Filter with Everyone <i class="input-helper"></i>
                                                        </label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="text-center">
                                            <button type="submit" class="btn btn-gradient-primary mr-2">Submit</button>
                                            <button class="btn btn-light">Cancel</button>
                                        </div>
                                    </form>
                                </div>

                            </div>
                        </div>
                    </div>
                    <!-- Modal -->

                    <div class="modal right fade" id="updatestatus" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Update Lead Status</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                        <ContentTemplate>
                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgUpdateStatus" runat="server" />
                                                </div>
                                            </div>
                                            <div class="row ">
                                                <div class="col-sm-12 ">



                                                    <asp:ValidationSummary class="alert alert-danger" ValidationGroup="vgUpdateClientStatus" runat="server" ID="ValidationSummary1" DisplayMode="BulletList"
                                                        HeaderText="You must enter a value in the following fields:"
                                                        Font-Names="verdana"
                                                        Font-Size="12" />
                                                </div>

                                            </div>
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <asp:HiddenField ID="hdnUpdateStatusClientId" runat="server" />
                                                    <h4>Lead Information</h4>
                                                    <div class="form-group row">

                                                        <div class="col-md-6">
                                                            <label class="col-form-label">Name <span class="text-danger">*</span></label>
                                                            <asp:TextBox ReadOnly="true" class="form-control" type="text" placeholder="Display Name" name="disp-name" runat="server" ID="txtUpdateStatusDisplayName" />
                                                        </div>
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Email</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="email" placeholder="Email" runat="server" ID="txtUpdateStatusEmail" />
                                                        </div>
                                                    </div>



                                                    <div class="form-group row">
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Mobile Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="mob-number" placeholder="Mobile Number" runat="server" ID="txtUpdateStatusContactNumber" />
                                                        </div>

                                                         <div class="col-sm-4">
                                                            <label class="col-form-label">Whatsapp Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtUpdateStatusWhatsaapNumber" />
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Contact No 2</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="con2-number" placeholder="Optional" runat="server" ID="txtUpdateStatusContactNo2" />
                                                        </div>
                                                    </div>
                                                    <h4>Lead Status </h4>
                                                    <div class="form-group row">

                                                        <div class="col-md-6">
                                                            <label class="col-form-label">Old Status</span></label>

                                                            <asp:TextBox ReadOnly="true" class="form-control" name="OldStatus" runat="server" ID="txtOldStatus" />

                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="col-form-label">New Status</label>

                                                            <asp:DropDownList class="form-control" name="NewStatus" runat="server" ID="ddlStatusNew" />

                                                        </div>
                                                        <div class="col-md-12">

                                                            <label class="col-form-label">Remarks</label>
                                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtUpdateClientSatusRemarks" runat="server" placeholder="Enter Remarks here"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtUpdateClientSatusRemarks" ErrorMessage="Detail Required." Display="Dynamic" ValidationGroup="vgUpdateClientStatus">&nbsp;</asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>



                                                    <div class="text-center py-3">

                                                        <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnUpdateStatus" OnClick="btnUpdateStatus_Click" ValidationGroup="vgUpdateClientStatus" runat="server" Text="Update"></asp:Button>
                                                        <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>

                                                </div>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                            </div>
                            <!-- modal-content -->
                        </div>
                        <!-- modal-dialog -->
                    </div>
                    <!-- modal -->
                    <!-- Modal -->
                    <div class="modal right fade" id="updateAssignTo" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Update Assign Team Member</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="upAssignTo" runat="server">
                                        <ContentTemplate>
                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgAssignTo" runat="server" />
                                                </div>
                                            </div>

                                            <div class="row">
                                                <div class="col-md-12">
                                                    <asp:HiddenField ID="hdnAssignToClientId" runat="server" />
                                                    <h4>Lead Information</h4>
                                                    <div class="form-group row">

                                                        <div class="col-md-6">

                                                            <label class="col-form-label">Name <span class="text-danger">*</span></label>
                                                            <asp:TextBox ReadOnly="true" class="form-control" type="text" placeholder="Display Name" name="disp-name" runat="server" ID="txtAssignToDisplayName" />
                                                        </div>
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Email</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="email" placeholder="Email" runat="server" ID="txtAssignToEmail" />
                                                        </div>
                                                    </div>


                                                    <div class="form-group row">
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Mobile Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="mob-number" placeholder="Mobile Number" runat="server" ID="txtAssignMobile" />
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Contact No 2</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="con2-number" placeholder="Conatct Number 2" runat="server" ID="txtAssignContactNo2" />
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Whatsapp Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtAssignWhatsapp" />
                                                        </div>
                                                    </div>



                                                    <h4>Assign To Team Member </h4>
                                                    <div class="form-group row">

                                                        <div class="col-md-6">
                                                            <asp:DropDownList class="form-control" name="NewAssignTo" runat="server" ID="ddlAssignTo" />

                                                        </div>
                                                    </div>




                                                    <div class="text-center py-3">

                                                        <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnAssignToUpdate" OnClick="btnAssignToUpdate_Click" runat="server" Text="Update"></asp:Button>
                                                        <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>

                                                </div>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                            </div>
                            <!-- modal-content -->
                        </div>
                        <!-- modal-dialog -->
                    </div>


                    <div class="modal right fade" id="LeadShareModal" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Share Lead With Other</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="UpdatePanel8" runat="server">
                                        <ContentTemplate>
                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgShareLead" runat="server" />
                                                </div>
                                            </div>
                                            <div class="row ">
                                                <div class="col-sm-12 ">



                                                    <asp:ValidationSummary class="alert alert-danger" runat="server" ValidationGroup="vgLeadShare" ID="ValidationSummary5" DisplayMode="BulletList"
                                                        HeaderText="You must enter a value in the following fields:"
                                                        Font-Names="verdana"
                                                        Font-Size="12" />
                                                </div>

                                            </div>

                                            <div class="row">
                                                <div class="col-md-12">
                                                    <asp:HiddenField ID="hdnShareLeadId" runat="server" />
                                                    <asp:HiddenField ID="hdnLeadOwnerId" runat="server" />
                                                    <h4>Lead Information</h4>
                                                    <div class="form-group row">

                                                        <div class="col-md-6">

                                                            <label class="col-form-label">Name <span class="text-danger">*</span></label>
                                                            <asp:TextBox ReadOnly="true" class="form-control" type="text" placeholder="Display Name" name="disp-name" runat="server" ID="txtLeadShareName" />
                                                        </div>
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Email</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="email" placeholder="Email" runat="server" ID="txtLeadShareEmail" />
                                                        </div>
                                                    </div>


                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Mobile Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="mob-number" placeholder="Mobile Number" runat="server" ID="txtLeadSharePhone" />
                                                        </div>

                                                          <div class="col-sm-6">
                                                            <label class="col-form-label">Whatsapp Number</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtLeadShareWhatsapp" />
                                                        </div>
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Contact Number 2</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="con2-number" placeholder="optional" runat="server" ID="txtLeadShareContactNo2" />
                                                        </div>
                                                      
                                                    </div>



                                                    <h4>Lead Share Info </h4>
                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Lead Owner</label>
                                                            <asp:TextBox type="text" ReadOnly="true" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtLeadOwner" />
                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="col-form-label">Lead Share With</label>
                                                            <asp:DropDownList class="form-control" name="NewAssignTo" runat="server" ID="ddlLeadShareTeam" />

                                                        </div>
                                                        <div class="col-md-12">

                                                            <label class="col-form-label">Remarks</label>
                                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtLeadShareRemarks" runat="server" placeholder="Enter Remarks here"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtLeadShareRemarks" ErrorMessage="Detail Required." Display="Dynamic" ValidationGroup="vgLeadShare">&nbsp;</asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>





                                                    <div class="text-center py-3">

                                                        <asp:Button class="border-0 btn btn-success  btn-rounded" ID="btnLeadShare" ValidationGroup="vgLeadShare" OnClick="btnLeadShare_Click" runat="server" Text="Share Lead"></asp:Button>
                                                        <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>

                                                </div>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                            </div>
                            <!-- modal-content -->
                        </div>
                        <!-- modal-dialog -->
                    </div>
                    <!-- Modal -->

                    <div class="modal right fade" id="update_lead" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Update Lead</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                        <ContentTemplate>
                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgUpdate" runat="server" />
                                                </div>
                                            </div>
                                            <div class="row ">
                                                <div class="col-sm-12 ">


                                                    <asp:ValidationSummary ID="vsClientUpdate" runat="server" ValidationGroup="vgUpdateClient" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                        Font-Size="12" />

                                                </div>

                                            </div>
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <asp:HiddenField ID="hdnClientId" runat="server" />
                                                    <h4>Lead Information</h4>
                                                    <div class="form-group row">
                                                        <div class="col-md-12">
                                                            <label class="col-form-label">Name <span class="text-danger">*</span></label>
                                                        </div>

                                                        <div class="col-md-6">
                                                            <asp:TextBox class="form-control" type="text"  placeholder="First name" name="prefix-name" runat="server" ID="txtUpdateFirstName"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvUpdateFirstName" runat="server" ControlToValidate="txtUpdateFirstName" ErrorMessage="First Name Required." Display="Dynamic" ValidationGroup="vgUpdateClient">&nbsp;</asp:RequiredFieldValidator>

                                                        </div>
                                                        <div class="col-md-6">
                                                            <asp:TextBox class="form-control" type="text"  placeholder="Last name" name="last-name" runat="server" ID="txtUpdateLastName"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvUpdateLastName" runat="server" ControlToValidate="txtUpdateLastName" ErrorMessage="Last Name Required." Display="Dynamic" ValidationGroup="vgUpdateClient">&nbsp;</asp:RequiredFieldValidator>

                                                        </div>
                                                     
                                                    </div>

                                                    <h4>Contact Information</h4>
                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Email</label>
                                                            <asp:TextBox type="text" class="form-control" name="email" placeholder="Email" runat="server" ID="txtUpdateClientEmail" />

                                                        </div>

                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Project</label>
                                                            <asp:DropDownList ID="ddlProjectUpdate" runat="server" CssClass="form-control">
                                                            </asp:DropDownList>
                                                        </div>

                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Mobile Number</label>
                                                            <asp:TextBox type="text" class="form-control" name="mob-number" placeholder="Mobile Number" runat="server" ID="txtUpdateClientContact" />
                                                            <asp:RequiredFieldValidator ID="rfvUpdateMobileNo" runat="server" ControlToValidate="txtUpdateClientContact" ErrorMessage="Mobile No Required." Display="Dynamic" ValidationGroup="vgUpdateClient">&nbsp;</asp:RequiredFieldValidator>

                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Contact Number 2</label>
                                                            <asp:TextBox type="text" class="form-control" name="con2-number" placeholder="Contact Number 2" runat="server" ID="txtUpdateClientContact2" />


                                                        </div>
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">Whatsapp Number</label>
                                                            <asp:TextBox type="text" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtUpdateWhatsappNumber" />

                                                        </div>
                                                    </div>
                                                    <h4>Assign To Team Member</h4>
                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Assign To</label>
                                                            <asp:DropDownList ID="ddlUpdateAssignTo" runat="server" CssClass="form-control" Enabled="false">
                                                            </asp:DropDownList>
                                                        </div>


                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Details</label>
                                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtRemarksUpdate" runat="server" placeholder="Enter Remarks here"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvtxtRemarksUpdate" runat="server" ControlToValidate="txtRemarksUpdate" ErrorMessage="Detail Required." Display="Dynamic" ValidationGroup="vgUpdateFollowUp">&nbsp;</asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>



                                                    <div class="text-center py-3">

                                                        <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnUpdateClient" OnClick="btnUpdateClient_Click" ValidationGroup="vgUpdateClient" runat="server" Text="Update"></asp:Button>
                                                        <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>

                                                </div>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>

                            </div>
                            <!-- modal-content -->
                        </div>
                        <!-- modal-dialog -->
                    </div>
                    <!-- modal -->
                    <!-- Modal -->




                    <div class="modal  fade Update_ActivityStatus" id="Update_ActivityStatus" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content ">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Update Activity</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">

                                    <asp:UpdatePanel runat="server" ID="upActivityStatut" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <div class="form-group row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgUpdateActivityStatus" runat="server" />
                                                </div>
                                            </div>
                                            <div class="form-group row ">
                                                <div class="col-sm-12 ">


                                                    <asp:ValidationSummary ID="ValidationSummary4" runat="server" ValidationGroup="vgUpdateActivity" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                        Font-Size="12" />

                                                </div>

                                            </div>
                                            <div class="form-group row">
                                                <div class="col-sm-12">
                                                    <input id="hdnActivityId" type="hidden" runat="server" class="hdnActivityId" />
                                                    <label class="col-form-label">Activity Name</label>
                                                    <input type="text" readonly id="txtUpdateActivityName" runat="server" class="form-control txtUpdateActivityName">
                                                </div>
                                            </div>
                                            <div class="form-group row">
                                                <div class="col-sm-12">
                                                    <label class="col-form-label">Status</label>
                                                    <asp:DropDownList ID="ddlActivityStatus" runat="server" CssClass="form-control">
                                                    </asp:DropDownList>
                                                </div>
                                            </div>



                                            <div class="row">
                                                <div class="col-md-12">




                                                    <div class="form-group row">
                                                        <div class="col-sm-12">
                                                            <label class="col-form-label">Remarks</label>
                                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtUpdateActivityRemarks" runat="server" placeholder="Enter details here"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtUpdateActivityRemarks" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgUpdateActivity" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>


                                                    <div class="text-center py-3">
                                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdateActivityStatus" runat="server" Text="Save" OnClick="btnUpdateActivityStatus_Click" ValidationGroup="vgUpdateActivity"></asp:Button>&nbsp;&nbsp;
						                	<button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>




                                                </div>

                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>



                                </div>


                            </div>

                        </div>
                        <!-- modal-content -->
                    </div>






                    <!--system users Modal -->

                    <!-- modal -->




                    <div class="modal  fade ViewAllFollowUps" id="ViewAllFollowUps" role="dialog">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content widthLargeScreenOnly">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">View All Followups</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body ">

                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="table-responsive">
                                                <table class="table table-striped table-nowrap custom-table mb-0  AllFollowUpTable" id="AllFollowUpTable">
                                                    <thead>
                                                        <tr>


                                                            <th>Detail</th>
                                                            <th>Followup Type</th>
                                                            <th>Status</th>


                                                            <th>Followup Date</th>
                                                            <th>Follow time</th>



                                                        </tr>
                                                    </thead>
                                                    <tbody id="tbodyAllFollowups"></tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>


                                </div>


                            </div>

                        </div>
                        <!-- modal-content -->
                    </div>
                    <div class="modal right fade" id="UpdateFollowUps" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Update FollowUps</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="UpdatePanel4" runat="server">
                                        <ContentTemplate>

                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="Msg2" runat="server" />
                                                </div>
                                            </div>

                                            <div class="row ">
                                                <div class="col-sm-12 ">


                                                    <asp:ValidationSummary ID="vsFollowUpUpdate" runat="server" ValidationGroup="vgUpdateFollowUp" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                        Font-Size="12" />

                                                </div>

                                            </div>

                                            <div class="row">
                                                <asp:HiddenField runat="server" ID="hdnFollowupId" />
                                                <div class="col-md-12">

                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Lead Name</label>

                                                            <asp:DropDownList ID="UpdateddlClientId" runat="server" CssClass="form-control">
                                                            </asp:DropDownList>
                                                        </div>

                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Team Name</label>

                                                            <asp:DropDownList ID="UpdateddlTeamId" runat="server" CssClass="form-control">
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>

                                                    <div class="form-group row">
                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">FollowUp Type</label>

                                                            <asp:DropDownList ID="UpdateddlFollowupType" runat="server" CssClass="form-control">
                                                            </asp:DropDownList>
                                                        </div>

                                                        <div class="col-sm-4">
                                                            <label class="col-form-label">FollowUp Date</label>
                                                            <div class="cal-icon">
                                                                <asp:TextBox runat="server" class="form-control datetimepicker" ID="UpdatetxtFollowupDate" type="text" placeholder="MM/DD/YY"></asp:TextBox>
                                                            </div>


                                                        </div>

                                                        <div class="col-sm-4">
                                                            <%--<label for="inputMDEx1">FollowUp time</label>
                                             <input type="time" id="inputMDEx1" class="form-control">--%>
                                                            <label class="col-form-label">FollowUp Time</label>
                                                            <asp:TextBox ID="UpdatetxtFollowupTime" class="form-control flatpickr flatpickr-input active timeFlatpickr" ReadOnly="false" runat="server" placeholder="Select Time.."></asp:TextBox>


                                                        </div>
                                                    </div>
                                                    <div class="form-group row">
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Message</label>
                                                            <asp:TextBox class="form-control" type="text" placeholder="Type your Message " ID="UpdatetxtMessage" runat="server"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvUpdatetxtMessage" runat="server" ControlToValidate="UpdatetxtMessage" ErrorMessage="Message Required." Display="Dynamic" ValidationGroup="vgUpdateFollowUp">&nbsp;</asp:RequiredFieldValidator>


                                                        </div>
                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Status</label>
                                                            <asp:DropDownList ID="UpdateddlStatus" runat="server" CssClass="form-control">
                                                            </asp:DropDownList>

                                                        </div>

                                                    </div>

                                                    <div class="form-group row">


                                                        <div class="col-sm-6">
                                                            <label class="col-form-label">Details</label>
                                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="UpdatetxtDetail" runat="server" placeholder="Enter details here"></asp:TextBox>
                                                            <asp:RequiredFieldValidator ID="rfvUpdatetxtDetail" runat="server" ControlToValidate="UpdatetxtDetail" ErrorMessage="Detail Required." Display="Dynamic" ValidationGroup="vgUpdateFollowUp">&nbsp;</asp:RequiredFieldValidator>
                                                        </div>
                                                    </div>


                                                    <div class="text-center py-3">
                                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdate" runat="server" Text="Update" OnClick="btnUpdate_Click" ValidationGroup="vgUpdateFollowUp"></asp:Button>&nbsp;&nbsp;
						                	<button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                    </div>




                                                </div>

                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>


                            </div>

                        </div>
                        <!-- modal-content -->
                    </div>
                    <!-- modal-dialog -->
                    <div class="modal right fade" id="updatestatuss" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Followup Status Data</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <asp:UpdatePanel ID="updatepanel5" runat="server">
                                        <ContentTemplate>

                                            <div class="row ">
                                                <div class="col-sm-12">
                                                    <uc:msg ID="uc_msgUpdateFollowupStatus" runat="server" />
                                                </div>



                                                <div class="row ">
                                                    <div class="col-sm-12 ">



                                                        <asp:ValidationSummary class="alert alert-danger" runat="server" ID="validationsummary2" DisplayMode="bulletlist"
                                                            HeaderText="you must enter a value in the following fields:"
                                                            Font-Names="verdana"
                                                            Font-Size="12" />
                                                    </div>

                                                </div>

                                                <div class="row">
                                                    <asp:HiddenField runat="server" ID="hdnupdatestatusfollowupid" />
                                                    <div class="col-md-12">

                                                        <div class="form-group row">
                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Lead name</label>

                                                                <asp:DropDownList Enabled="false" readonly="true" ID="ddlupdatestatusclientid" runat="server" CssClass="form-control">
                                                                </asp:DropDownList>
                                                            </div>

                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Team name</label>

                                                                <asp:DropDownList ID="ddlupdatestatusddlTeamId" Enabled="false" readonly="true" runat="server" CssClass="form-control">
                                                                </asp:DropDownList>
                                                            </div>
                                                        </div>

                                                        <div class="form-group row">
                                                            <div class="col-sm-4">
                                                                <label class="col-form-label">Followup type</label>
                                                                <asp:DropDownList ID="ddlupdatestatusfollowuptype" Enabled="false" readonly="true" runat="server" CssClass="form-control">
                                                                </asp:DropDownList>
                                                            </div>

                                                            <div class="col-sm-4">
                                                                <label class="col-form-label">FollowupDate</label>
                                                                <div class="cal-icon">
                                                                    <asp:TextBox runat="server" ReadOnly="true" name="followup date" class="form-control datetimepicker" ID="txtupdatestatusfollowupdate" type="text" placeholder="mm/dd/yy"></asp:TextBox>
                                                                </div>



                                                            </div>

                                                            <div class="col-sm-4">
                                                                <label class="col-form-label">FollowupTime</label>
                                                                <asp:TextBox type="text" ReadOnly="true" class="form-control flatpickr flatpickr-input active timeflatpickr" name="followuptimeoldstatus" runat="server" ID="txtfollowuptimefollowstatus" />
                                                            </div>

                                                        </div>

                                                        <div class="form-group row">
                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Message</label>
                                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="type your message " ID="txtmessagestatus" runat="server"></asp:TextBox>


                                                            </div>

                                                        </div>

                                                        <div class="form-group row">


                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Details</label>
                                                                <asp:TextBox class="form-control" type="text" ReadOnly="true" TextMode="multiline" cols="30" Rows="4" ID="txtdetailsstatus" runat="server" placeholder="enter details here"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                        <div class="form-group row">
                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Followup OldStatus</label>
                                                                <asp:TextBox class="form-control" name="followupoldstatus" runat="server" ID="TextBox1" ReadOnly="true" type="text"></asp:TextBox>
                                                            </div>
                                                            <div class="col-sm-6">
                                                                <label class="col-form-label">Followup NewStatus</label>
                                                                <asp:DropDownList name="followupnewstatus" ID="ddlnewfollowupstatus" runat="server" CssClass="form-control">
                                                                    <%--<asp:listitem value="1">select</asp:listitem>
												<asp:listitem value="2">not connected</asp:listitem>
												<asp:listitem value="3">connected</asp:listitem>--%>
                                                                </asp:DropDownList>

                                                            </div>

                                                        </div>


                                                        <div class="text-center py-3">
                                                            <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="Button2" OnClick="btnupdatestatus_click" runat="server" Text="update"></asp:Button>
                                                            <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">cancel</button>
                                                        </div>




                                                    </div>

                                                </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                </div>


                            </div>

                        </div>
                    </div>



                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
        <!-- /Page Content -->

    </div>

    <!-- modal -->
    <div class="modal right fade" id="leads-details" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    <div class="row w-100">
                        <div class="col-md-7 account d-flex">
                            <div class="company_img">
                                <i class="fa fa-user-circle-o fa-3x"></i>
                            </div>
                            <div>
                                <p class="mb-0">System User</p>
                                <span class="modal-title" id="spnTeammemberName" runat="server"></span>
                                <span class="rating-star"><i class="fa fa-star" aria-hidden="true"></i></span>
                                <span class="lock"><i class="fa fa-lock" aria-hidden="true"></i></span>
                            </div>

                        </div>
                        <div class="col-md-5 text-right">
                            <ul class="list-unstyled list-style-none">
                                <li class="dropdown list-inline-item">
                                    <br />
                                    <a class="dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">Actions </a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="#">Edit This Lead</a>
                                        <a class="dropdown-item" href="#">Change Lead Image</a>
                                        <a class="dropdown-item" href="#">Delete This Lead</a>
                                        <a class="dropdown-item" href="#">Email This Lead</a>
                                        <a class="dropdown-item" href="#">Clone This Lead</a>
                                        <a class="dropdown-item" href="#">Change Record Owner</a>
                                        <a class="dropdown-item" href="#">Generate Merge Document</a>
                                        <a class="dropdown-item" href="#">Change Lead to Contact</a>
                                        <a class="dropdown-item" href="#">Convert Lead</a>
                                        <a class="dropdown-item" href="#">Print This Lead</a>
                                        <a class="dropdown-item" href="#">Merge Into Lead</a>
                                        <a class="dropdown-item" href="#">SmartMerge Lead</a>
                                        <a class="dropdown-item" href="#">Add Activity Set To Lead</a>
                                        <a class="dropdown-item" href="#">Add New Event For Lead</a>
                                    </div>
                                </li>

                            </ul>

                        </div>
                    </div>

                </div>
                <asp:UpdatePanel runat="server" ID="UpClientDetail">
                    <ContentTemplate>
                        <div class="card due-dates">
                            <div class="card-body">
                                <div class="row">
                                    <div class="col">
                                        <asp:HiddenField ID="hdnClientId2" runat="server" />
                                        <span>Lead Status</span>
                                        <p runat="server" id="pLeadStatus"></p>
                                    </div>
                                    <div class="col">
                                        <span>Name</span>
                                        <p runat="server" id="pClientName"></p>
                                    </div>

                                    <div class="col">
                                        <span>Lead owner</span>
                                        <p><span id="spnLeadOwner" runat="server"></span></p>
                                    </div>
                                    <div class="col">
                                        <span>Client Type</span>
                                        <p>
                                            <span id="spncoldclient" runat="server" class=" text-info display-6 bold">Cold Client</span>
                                            <span id="spnmodrateclient" runat="server" class=" text-warning display-6 bold" visible="false">Moderate Client</span>
                                            <span id="spnhotclient" runat="server" class="display-6 bold text-danger " visible="false">Hot Client</span>

                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="row">


                            <div class="col-sm-12">

                                <div class="row m-2">
                                    <div class="col-sm-6">
                                        <asp:LinkButton ID="btnPhone" runat="server" OnClick="btnPhone_Click" class="btn btn-light"><i class="fa fa-phone" aria-hidden="true"></i></asp:LinkButton>
                                        <asp:LinkButton ID="btnWhatsapp" runat="server" OnClick="btnWhatsapp_Click" CssClass="btn btn-light largeDevicesShowOnly"><i class="fab fa-whatsapp"></i></asp:LinkButton>
                                        <asp:LinkButton ID="btnWhatsappMobile" runat="server" OnClick="btnWhatsappMobile_Click" CssClass="btn btn-light smallDevicesShowOnly"><i class="fab fa-whatsapp"></i></asp:LinkButton>
                                        <asp:LinkButton ID="btnMessage" runat="server" class="btn btn-light" OnClick="btnMessage_Click"><i class="fa fa-paper-plane-o" aria-hidden="true"></i></asp:LinkButton>
                                        <asp:LinkButton ID="btnEmail" runat="server" OnClick="btnEmail_Click" class="btn btn-light"><i class="fa fa-envelope" aria-hidden="true"></i></asp:LinkButton>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="row">
                                            <div class="col-sm-6 mt-2">Change Client Type</div>
                                            <div class="col-sm-6">
                                                <asp:DropDownList runat="server" OnSelectedIndexChanged="ddlClientType_SelectedIndexChanged" AutoPostBack="true" CssClass="form-control  custom-select" ID="ddlClientType">
                                                    <asp:ListItem Value="Cold Client" class="bg-info">Cold Client</asp:ListItem>
                                                    <asp:ListItem Value="Moderate Client" class="bg-warning">Moderate Client</asp:ListItem>
                                                    <asp:ListItem Value="Hot Client" class="bg-danger">Hot Client</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>

                                    </div>

                                </div>

                            </div>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <asp:UpdatePanel runat="server" ID="UpdateStatusContent">
                                <ContentTemplate>
                                    <ul class="cd-breadcrumb triangle nav nav-tabs w-100 crms-steps largeDevicesShowOnly" role="tablist">
                                        <li role="presentation" class="breadcrumli ">
                                            <asp:LinkButton runat="server" ID="lnkNotcontacted" OnClick="lnkNotcontacted_Click" aria-controls="not-contacted" role="tab">
                                        <span class="octicon octicon-light-bulb"></span>Not Contected
                                            </asp:LinkButton>
                                        </li>
                                        <li role="presentation" class="breadcrumli">
                                            <asp:LinkButton runat="server" ID="lnkAttemptedcontact" OnClick="lnkNotcontacted_Click" aria-controls="attempted-contact" role="tab">
                                        <span class="octicon octicon-diff-added"></span>Attempted Contact
                                            </asp:LinkButton>
                                        </li>
                                        <li role="presentation" class="breadcrumli">
                                            <asp:LinkButton aria-controls="contact" runat="server" OnClick="lnkNotcontacted_Click" ID="lnkContact" role="tab">
                                        <span class="octicon octicon-comment-discussion"></span>Contact
                                            </asp:LinkButton>
                                        </li>
                                        <li role="presentation" class="breadcrumli">
                                            <asp:LinkButton aria-controls="converted" runat="server" OnClick="lnkNotcontacted_Click" ID="lnkLost" role="tab">
                                        <span class="octicon octicon-verified"></span>Lost
                                            </asp:LinkButton>
                                        </li>
                                        <li role="presentation" class="breadcrumli">
                                            <asp:LinkButton aria-controls="contact" runat="server" ID="lnkConverted" OnClick="lnkNotcontacted_Click" role="tab">
                                        <span class="octicon octicon-comment-discussion"></span>Converted
                                            </asp:LinkButton>
                                        </li>


                                    </ul>

                                    <div class="row smallDevicesShowOnly">
                                        <div class="col-sm-12 mt-2">Change Client Status</div>
                                        <div class="col-sm-12">
                                            <asp:DropDownList runat="server" OnSelectedIndexChanged="ddlClientstatus_SelectedIndexChanged" AutoPostBack="true" CssClass="form-control  custom-select" ID="ddlClientstatus">
                                                <asp:ListItem Value="Not Contected">Not Contected</asp:ListItem>
                                                <asp:ListItem Value="Attempte Contact">Attempte Contact</asp:ListItem>
                                                <asp:ListItem Value="Contacted">Contacted</asp:ListItem>
                                                <asp:ListItem Value="Lost">Lost</asp:ListItem>
                                                <asp:ListItem Value="Converted">Converted</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>


                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>

                    <div class="tab-content pipeline-tabs border-0">
                        <div role="tabpanel" class="tab-pane active p-0" id="not-contacted">
                            <div class="">
                                <div class="task-infos">
                                    <ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified">
                                        <li class="nav-item"><a class="nav-link active" href="#not-contact-task-activity" data-toggle="tab">Activity</a></li>
                                        <li class="nav-item"><a class="nav-link " href="#not-contact-task-details" data-toggle="tab">Details</a></li>
                                        <%--<li class="nav-item"><a class="nav-link" href="#not-contact-task-related" data-toggle="tab">Related</a></li>--%>
                                    </ul>
                                    <div class="tab-content">
                                        <div class="tab-pane  p-0" id="not-contact-task-details">
                                            <div class="crms-tasks">
                                                <div class="tasks__item crms-task-item active">
                                                    <div class="accordion-header js-accordion-header">Lead Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td class="border-0">Record ID</td>
                                                                        <td class="border-0"><span runat="server" class="spnClientId" id="spnClientId"></span>
                                                                            <input type="hidden" runat="server" id="hdnClientIdTd" class="hdnClientIdTd" />
                                                                        </td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Name</td>
                                                                        <td runat="server" id="tdLeadsName"></td>
                                                                    </tr>

                                                                    <tr>
                                                                        <td>Lead Status</td>
                                                                        <td><span runat="server" id="spnLeadsStatusTd"></span></td>
                                                                    </tr>

                                                                    <tr>
                                                                        <td>Link Email Address</td>
                                                                        <td><span runat="server" id="spnLeadsEmailTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Phone No</td>
                                                                        <td><span runat="server" id="spnLeadsPhoneNoTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>WhatsApp No</td>
                                                                        <td><span runat="server" id="spnLeadsWhatsAppNoTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Lead Created</td>
                                                                        <td><span runat="server" id="spnLeadsCreatedAt"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Date of Last Activity</td>
                                                                        <td>09/01/2020</td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Date of Next Activity</td>
                                                                        <td>09/01/2021</td>
                                                                    </tr>

                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="tasks__item crms-task-item">
                                                    <div class="accordion-header js-accordion-header">Lead Owner Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td>Name</td>
                                                                        <td><span runat="server" id="spnTeamNameTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Company Name</td>
                                                                        <td><span runat="server" id="spnCompanyNameTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Designation</td>
                                                                        <td><span runat="server" id="spnDesignationTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Phone</td>
                                                                        <td><span runat="server" id="spnPhoneTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Email</td>
                                                                        <td><span runat="server" id="spnEmailTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>RoleName</td>
                                                                        <td><span runat="server" id="RoleNameTd"></span></td>
                                                                    </tr>


                                                                </tbody>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </div>

                                                <div class="tasks__item crms-task-item">
                                                    <div class="accordion-header js-accordion-header">Lead Interested Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td>Interested In</td>
                                                                        <td>Interested in model:<span id="FormName" runat="server"></span>  </td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>
                                                        </div>

                                                    </div>
                                                </div>


                                                <div class="tasks__item crms-task-item">
                                                    <div class="accordion-header js-accordion-header">Lead Description Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td>Description</td>
                                                                        <td><span id="spnRemarks" runat="server"></span></td>
                                                                    </tr>

                                                                </tbody>
                                                            </table>
                                                        </div>

                                                    </div>
                                                </div>
                                            </div>
                                        </div>


                                        <div class="tab-pane show active p-0" id="not-contact-task-activity">
                                            <div class="row">
                                                <div class="crms-tasks  p-2">
                                                    <div class="tasks__item crms-task-item active">
                                                        <div class="accordion-header js-accordion-header">Followup Counts Detail </div>
                                                        <div class="accordion-body js-accordion-body " style="display: block">
                                                            <div class="row">
                                                                <div class="col-md-3">
                                                                    <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                                                        <div class="card-body">
                                                                            <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                                            <h5 class="font-weight-normal mb-3">Total </h5>
                                                                            <span id="spnTotalActivity" runat="server"></span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2">
                                                                    <div class="card bg-arielle-smile card-img-holder text-white h-100">
                                                                        <div class="card-body">
                                                                            <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                                            <h5 class="font-weight-normal  mb-3">Past</h5>
                                                                            <span id="spnPastActivity" runat="server"></span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2">
                                                                    <div class="card bg-gradient-blue card-img-holder text-white h-100">
                                                                        <div class="card-body">
                                                                            <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                                            <h5 class="font-weight-normal mb-3">Upcomming</h5>
                                                                            <span id="spnUpCommingActivity" runat="server"></span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-2">
                                                                    <div class="card bg-happy-itmeo card-img-holder text-white h-100">
                                                                        <div class="card-body">
                                                                            <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                                            <h5 class="font-weight-normal mb-3">Today</h5>
                                                                            <span id="spnTodatActivity" runat="server"></span>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="col-md-3">
                                                                    <div class="card bg-gradient-secondary card-img-holder text-white h-100">
                                                                        <div class="card-body">
                                                                            <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                                            <h5 class="font-weight-normal mb-3">Ourdue</h5>
                                                                            <span id="spnOurDueActivity" runat="server"></span>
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
                                                    <a class="btn btn-success w-20  btn-rounded text-white" data-toggle="modal" runat="server" id="btn1stResponseModal3" data-target="#ShareAllFile"><i class="fa fa-whatsapp"></i>Share File</a>
                                                    <a class="btn btn-success w-25  btn-rounded text-white" data-toggle="modal" runat="server" id="btn1stResponseModal2" data-target="#Send_WhatsAppMessage"><i class="fa fa-whatsapp"></i>Send Message</a>
                                                    <a class="btn bg-amy-crisp w-50 float-right btn-rounded text-white" data-toggle="modal" runat="server" id="btn1stResponseModal" data-target="#add_NewResponse">Add Task</a>
                                                </div>
                                                <%--                           <div class="col-sm-6">
                                                    <a class="btn bg-happy-fisher w-100 btn-rounded text-white" data-toggle="modal" runat="server" id="btnAddActivityModal" data-target="#add_Followups">Add Followup</a>

                                                </div>--%>
                                            </div>



                                            <div class="row">
                                                <div class="crms-tasks  p-2">
                                                    <div class="tasks__item crms-task-item active">
                                                        <div class="accordion-header js-accordion-header">Activity Detail </div>
                                                        <div class="accordion-body js-accordion-body " style="display: block">
                                                            <div class="accordion-body__contents">
                                                                <div class="container">

                                                                    <div class="row">
                                                                        <div class="col-md-12">
                                                                            <div class="main-timeline3" id="divtimelineView" runat="server">
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <%--                                                                <div class="table-responsive">
                                                                    <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                                        <thead>
                                                                            <tr>
                                                                                <th>Type</th>
                                                                                <th>Activity Name</th>
                                                                                <th>Assigned To</th>
                                                                                <th>Due Date</th>
                                                                                <th>Status</th>
                                                                                <th class="text-right">Actions</th>
                                                                            </tr>
                                                                        </thead>
                                                                        <tbody id="tblActivityData" runat="server">

                                                                 
                                                                        </tbody>
                                                                    </table>
                                                                </div>--%>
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
            <!-- modal-content -->
        </div>
        <!-- modal-dialog -->
    </div>

      <div class="modal" id="Send_WhatsAppMessage" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog " style="max-width:750px !important" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content ">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Send Message</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>
                    <asp:UpdatePanel ID="UpdatePanel7" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                <div class="modal-body modal-body1">
                     <div class="row">
                         <div class="col-sm-12">
                             <uc:msg runat="server" ID="uc_msg_SendMessage" />
                         </div>
                     </div>
                <div class="row">
                    <div class="col-sm-12" id="ChatBoxDataDiv">
                        
                          
                        </div>
                    </div>
                </div>
                           
              
                              <div class="modal-footer">
                            
                              <div class="row">
                                <div class="col-sm-11">
                                    <asp:TextBox runat="server" ID="txtSendMessage" CssClass="form-control btn-rounded"  ></asp:TextBox>
                                </div>
                           
                            
                                 <div class="col-sm-1">

                                        <asp:LinkButton class="border-0 btn btn-success  btn-rounded " ID="btnSendMessage" OnClick="btnSendMessag_Click" runat="server" ><i class="fa fa-send"></i></asp:LinkButton>
                                       
                                    </div>
                                 </div>
                        </div>
                
                               
                       
                
                            

                           
                           
             </ContentTemplate>
                        </asp:UpdatePanel>

            </div>

        </div>
        <!-- modal-content -->
                            </div>
     <div class="modal   " id="ShareAllFile" tabindex="-1" role="dialog" aria-modal="true">
         <div class="modal-dialog" style="max-width:850px !important" role="document">
             <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
             <div class="modal-content ">

                 <div class="modal-header">
                     <h4 class="modal-title text-center">Share File</h4>
                     <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                 </div>

                 <div class="modal-body">
                     <div class="row" id="shareSuccessFully" hidden>
                         <div class="col-sm-12">
                             <div class="alert alert-success">
                                 File Shared SuccessFully
                             </div>
                         </div>
                     </div>
                    
                     <div class="row">
                         <div class="col-sm-12">
                             <uc:msg runat="server" ID="ShareFileMessage" />
                         </div>
                     </div>
                                            
                                
                                    
                                 
                                             <div class="row">
                                                 <div class="col-sm-12">
                                                     <div class="card">
                                                         <div class="card-body">
                                                            
                                                             <asp:UpdatePanel ID="UpdatePanel10" runat="server" UpdateMode="Conditional">
                                                                 <ContentTemplate>
                                                               <div class="row mb-2">
                                <div class="col-md-2">
                                    <label class="Col-form-label">Project Name</label>
                                    </div>
                                    <div class="col-md-3 col-xl-4 ">
                                        <asp:DropDownList ID="ddlProjectIdName" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                        </asp:DropDownList>
                                    </div>


                                </div>
                        <div class="table-responsive">

                            <asp:Repeater ID="RepeaterProjectFile"  OnItemCommand="RepeaterProjectFile_ItemCommand" runat="server">
                                <HeaderTemplate>

                                    <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" >


                                        <thead>

                                            <tr>
                                                <th>File</th>
                                               
                                             
                                                
                                                <th>FileName</th>
                                              

                                                <th class="text-left">Actions</th>
                                            </tr>
                                        </thead>
                                </HeaderTemplate>

                                <ItemTemplate>
                                    
                                        <tr>
                                            
                                             <td><asp:Image  src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' id="imgFileImage" style="width:80px; height:80px" runat="server" Visible='<%#  Eval("FileType").Equals("Image")?true:false %>'  />
                                               
                                                  <video id="vdFileVideo" runat="server" controls height="80" width="80" visible='<%#  Eval("FileType").Equals("Video")?true:false %>' >
                                            <source src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' />
                                                      </video>
                                                    
                                               
                                                 <%--<input src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                 <%--<asp:FileUpload  src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                    <%-- <asp:Hyperlink  NavigateUrl='<%# Eval("FileURL").ToString().Replace("~/","../../") %>'  width="80px" height="80px" visible="true" />crm</asp:Hyperlink>--%>
                                                 <%--<a src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' visible="true" width="80px" height="80px">Crm</a>--%>
                                                           
                                              <asp:Image id="imgFilePdf" runat="server" src="../../assets/img/pdf.png" style="width:80px; height:80px" visible='<%#  Eval("FileType").Equals("File (Pdf) or Word")?true:false %>' /></td>
                                            <%--<td><video src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80" height="80px" visible="true" /></td>
                                            <td><iframe src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="false"></iframe></td>
                                            <td><Source='<%# Eval ("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true"></td>--%>
                                            <%-- <td><FileUpload src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' width="80px" height="80px" visible="false"/>  </td>--%>

                                           
                                           
                                           
                                            
                                            
                                            <td>
                                             <%# Eval("FileName")  %>	
                                            </td>
                                          
                                          

                                            <td class="text-right">
                                                  <asp:LinkButton runat="server" CssClass="btn btn-success" ID="LinkButton1" CommandArgument='<%# Eval("ProjectFileId")%>' CommandName="shareprojectfile"  ><i class="fa fa-whatsapp"></i> Share </asp:LinkButton>
                                            </td>
                                        
                                        </tr>

                                  
                                </ItemTemplate>
                                <FooterTemplate>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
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
         <!-- modal-content -->
     </div>


  
     <div class="modal   " id="add_NewResponse" tabindex="-1" role="dialog" aria-modal="true">
         <div class="modal-dialog" role="document">
             <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
             <div class="modal-content ">

                 <div class="modal-header">
                     <h4 class="modal-title text-center">Add Task</h4>
                     <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                 </div>

                 <div class="modal-body">
                     <div class="tab-content pipeline-tabs border-0">
                         <div role="tabpanel" class="tab-pane active p-0" id="add-task">
                             <div class="">
                                 <div class="task-infos">
                                     <ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified">
                                         <li class="nav-item"><a class="nav-link active" href="#add-Activity" data-toggle="tab">Add Activity</a></li>
                                         <li class="nav-item"><a class="nav-link " href="#add-Followup" data-toggle="tab">Add Followup</a></li>
                                         <%--<li class="nav-item"><a class="nav-link" href="#not-contact-task-related" data-toggle="tab">Related</a></li>--%>
                                     </ul>
                                     <div class="tab-content">
                                         <div class="tab-pane  show active p-0" id="add-Activity">
                                             <div class="row">
                                                 <div class="col-sm-12">
                                                     <div class="card">
                                                         <div class="card-body">
                                                             <h3>Add Activity</h3>
                                                             <hr />
                                                             <asp:UpdatePanel ID="UpdatePanel6" runat="server" UpdateMode="Conditional">
                                                                 <ContentTemplate>
                                                                     <div class="row ">
                                                                         <div class="col-sm-12">
                                                                             <uc:msg ID="uc_msg1stResponse" runat="server" />
                                                                         </div>
                                                                     </div>
                                                                     <div class="row ">
                                                                         <div class="col-sm-12 ">


                                                                             <asp:ValidationSummary ID="ValidationSummary3" runat="server" ValidationGroup="vgAdd1stRespnse" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                                                 Font-Size="12" />

                                                                         </div>

                                                                     </div>


                                                                     <div class="row">
                                                                         <div class="col-md-12">
                                                                             <div class="form-group row">
                                                                                 <div class="col-sm-6 " runat="server" visible="false">
                                                                                     <label class="col-form-label">Activity Name</label>
                                                                                     <asp:TextBox class="form-control" type="text" placeholder="Type your Message " Text="-" ID="txtActivityName" runat="server"></asp:TextBox>


                                                                                 </div>

                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">Activity Type</label>

                                                                                     <asp:DropDownList ID="ddlActivityType" OnSelectedIndexChanged="ddlActivityType_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                                                                     </asp:DropDownList>
                                                                                 </div>
                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">Call Type</label>

                                                                                     <asp:DropDownList ID="ddlCallType" Enabled="false" runat="server" CssClass="form-control">
                                                                                         <asp:ListItem Value=" ">--Select--</asp:ListItem>
                                                                                         <asp:ListItem Value="Attended">Attended</asp:ListItem>
                                                                                         <asp:ListItem Value="Contacted">Contacted</asp:ListItem>
                                                                                         <asp:ListItem Value="Not Answer">Not Answer</asp:ListItem>
                                                                                         <asp:ListItem Value="Powered Off">Powered Off</asp:ListItem>
                                                                                     </asp:DropDownList>
                                                                                 </div>

                                                                             </div>



                                                                             <div class="form-group row">
                                                                                 <div class="col-sm-6 " runat="server" visible="false">
                                                                                     <label class="col-form-label">Activity Status</label>

                                                                                     <asp:DropDownList ID="ddlActivityStatusAdd" runat="server" CssClass="form-control">
                                                                                     </asp:DropDownList>
                                                                                 </div>
                                                                                 <div class="col-sm-12">
                                                                                     <label class="col-form-label">Remarks</label>
                                                                                     <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txt1stResponseRemarks" runat="server" placeholder="Enter details here"></asp:TextBox>
                                                                                     <asp:RequiredFieldValidator ID="RequiredFieldValidator2" ControlToValidate="txt1stResponseRemarks" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgAdd1stRespnse" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
                                                                                 </div>
                                                                             </div>


                                                                             <div class="text-center py-3">
                                                                                 <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btn1stResponse" runat="server" Text="Save" OnClick="btn1stResponse_Click" ValidationGroup="vgAdd1stRespnse"></asp:Button>&nbsp;&nbsp;
						                	<button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                                             </div>




                                                                         </div>

                                                                     </div>
                                                                 </ContentTemplate>
                                                             </asp:UpdatePanel>
                                                         </div>
                                                     </div>
                                                 </div>
                                             </div>
                                         </div>
                                         <div class="tab-pane  p-0" id="add-Followup">
                                             <div class="row">
                                                 <div class="col-sm-12">
                                                     <div class="card">
                                                         <div class="card-body">
                                                             <h3>Add Followup</h3>
                                                             <hr />
                                                             <asp:UpdatePanel ID="up_AddFollowUpStatus" runat="server">
                                                                 <ContentTemplate>
                                                                     <div class="row ">
                                                                         <div class="col-sm-12">
                                                                             <uc:msg ID="uc_msgAddNewActivity" runat="server" />
                                                                         </div>
                                                                     </div>
                                                                     <div class="row ">
                                                                         <div class="col-sm-12 ">


                                                                             <asp:ValidationSummary ID="vsAddFollowUp" runat="server" ValidationGroup="vgAddFollowUp" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                                                 Font-Size="12" />

                                                                         </div>

                                                                     </div>


                                                                     <div class="row">
                                                                         <div class="col-md-12">

                                                                             <div class="form-group row">
                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">Client Name</label>
                                                                                     <input type="text" class="form-control" readonly id="txtClientName" runat="server" />
                                                                                 </div>
                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">Assigned To</label>

                                                                                     <asp:DropDownList ID="ddlTeamId" readonly="true" Enabled="false" runat="server" CssClass="form-control">
                                                                                     </asp:DropDownList>
                                                                                 </div>

                                                                             </div>

                                                                             <div class="form-group row ">
                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">FollowUp Date</label>
                                                                                     <div class="cal-icon">
                                                                                         <asp:TextBox runat="server" class="form-control dateFlatpickr" ID="txtFollowUpDate" placeholder="MM/DD/YY"></asp:TextBox>
                                                                                         <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" Display="Dynamic" ControlToValidate="txtFollowUpDate" ErrorMessage="Enter Followup Date" ValidationGroup="vgAddFollowUp">&nbsp;</asp:RequiredFieldValidator>

                                                                                     </div>

                                                                                 </div>
                                                                                 <div class="col-sm-6">

                                                                                     <label class="col-form-label">FollowUp Time</label>
                                                                                     <asp:TextBox ID="txtFollowUpTime" class="form-control flatpickr flatpickr-input active timeFlatpickr selectpicker" runat="server" placeholder="Select Time.."></asp:TextBox>

                                                                                     <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Display="Dynamic" ControlToValidate="txtFollowUpTime" ErrorMessage="Enter Followup Time" ValidationGroup="vgAddFollowUp">&nbsp;</asp:RequiredFieldValidator>

                                                                                 </div>



                                                                             </div>


                                                                             <div class="form-group row">
                                                                                 <div class="col-sm-6" runat="server" visible="false">
                                                                                     <label class="col-form-label">Followup Name</label>
                                                                                     <asp:TextBox class="form-control" type="text" placeholder="Type your Message " Text="-" ID="txtMessage" runat="server"></asp:TextBox>


                                                                                 </div>

                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">FollowUp Type</label>

                                                                                     <asp:DropDownList ID="ddlFollowupType" runat="server" CssClass="form-control">
                                                                                     </asp:DropDownList>
                                                                                 </div>
                                                                                 <div class="col-sm-6">
                                                                                     <label class="col-form-label">Remarks</label>
                                                                                     <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtDetails" runat="server" placeholder="Enter details here"></asp:TextBox>
                                                                                     <asp:RequiredFieldValidator ID="rfvtxtDetails" ControlToValidate="txtDetails" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgAddFollowUp" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
                                                                                 </div>
                                                                             </div>
                                                                             <div class="form-group row">
                                                                             </div>


                                                                             <div class="text-center py-3">
                                                                                 <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnAddNewActivity" runat="server" Text="Save" OnClick="btnAddNewActivity_Click" ValidationGroup="vgAddFollowUp"></asp:Button>&nbsp;&nbsp;
						                	<button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                                             </div>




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
                             </div>
                         </div>
                     </div>



                 </div>


             </div>

         </div>
         <!-- modal-content -->
     </div>

     
                            <div class="modal right fade" id="add_lead" tabindex="-1" role="dialog" aria-modal="true">
                                <div class="modal-dialog" role="document">
                                    <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                                    <div class="modal-content">

                                        <div class="modal-header">
                                            <h4 class="modal-title text-center">Add Lead</h4>
                                            <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                        </div>

                                        <div class="modal-body">
                                            <asp:Panel ID="pnl_AddLead" DefaultButton="btnSave" runat="server">
                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div class="row ">
                                                            <div class="col-sm-12">
                                                                <uc:msg ID="Uc_Msg2" runat="server" />
                                                            </div>
                                                        </div>
                                                        <div class="row ">
                                                            <div class="col-sm-12 ">



                                                                <asp:ValidationSummary ID="vsAddClient" runat="server" ValidationGroup="vgAddClient" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                                                    Font-Size="12" />

                                                            </div>


                                                        </div>
                                                        <div class="row">
                                                            <div class="col-md-12">

                                                                <h4>Lead Information</h4>
                                                                <div class="form-group row">
                                                                    <div class="col-md-12">
                                                                        <label class="col-form-label">Name <span class="text-danger">*</span></label>
                                                                    </div>

                                                                    <div class="col-md-6">
                                                                        <asp:TextBox class="form-control"  placeholder="First name" name="prefix-name" runat="server" ID="txtFirstName"></asp:TextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="First Name Required." Display="Dynamic" ValidationGroup="vgAddClient">&nbsp;</asp:RequiredFieldValidator>
                                                                    </div>
                                                                    <div class="col-md-6">
                                                                        <asp:TextBox class="form-control"  placeholder="Last name" name="last-name" runat="server" ID="txtLastName"></asp:TextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Last Name Required." Display="Dynamic" ValidationGroup="vgAddClient">&nbsp;</asp:RequiredFieldValidator>
                                                                    </div>
                                                                    
                                                                </div>

                                                                <h4>Contact Information</h4>
                                                                <div class="form-group row">
                                                                    <div class="col-sm-6">
                                                                        <label class="col-form-label">Email</label>
                                                                        <asp:TextBox type="text" class="form-control" name="email" placeholder="Email" runat="server" ID="txtEmail" />


                                                                    </div>

                                                                    <div class="col-sm-6">
                                                                        <label class="col-form-label">Project</label>
                                                                        <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control">
                                                                        </asp:DropDownList>
                                                                    </div>

                                                                </div>
                                                                <div class="form-group row">
                                                                    <div class="col-sm-4">
                                                                        <label class="col-form-label">Mobile Number</label>
                                                                        <asp:TextBox type="text" class="form-control" name="mob-number" placeholder="Mobile Number" runat="server" ID="txtMobile" />
                                                                        <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtMobile" ErrorMessage="Mobile No Required." Display="Dynamic" ValidationGroup="vgAddClient">&nbsp;</asp:RequiredFieldValidator>

                                                                    </div>
                                                                    <div class="col-sm-4">
                                                                        <label class="col-form-label">Contact Number 2</label>
                                                                        <asp:TextBox type="text" class="form-control" name="con2-number" placeholder="Contact Number 2" runat="server" ID="txtContactno2" />


                                                                    </div>
                                                                    <div class="col-sm-4">
                                                                        <label class="col-form-label">Whatsapp Number</label>
                                                                        <asp:TextBox type="text" class="form-control" name="whats-number" placeholder="Whatsapp Number" runat="server" ID="txtWhatsapp" />

                                                                    </div>
                                                                </div>
                                                                <h4>Assign To Team Member</h4>
                                                                <div class="form-group row">
                                                                    <div class="col-sm-6">
                                                                        <label class="col-form-label">Assign To</label>
                                                                        <asp:DropDownList ID="ddladdassignto" runat="server" CssClass="form-control" Enabled="true">
                                                                        </asp:DropDownList>
                                                                    </div>


                                                                    <div class="col-sm-6">
                                                                        <label class="col-form-label">Remarks</label>
                                                                        <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtRemarks" runat="server" placeholder="Enter Remarks here"></asp:TextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvtxtRemarks" runat="server" ControlToValidate="txtRemarks" ErrorMessage="Detail Required." Display="Dynamic" ValidationGroup="vgUpdateFollowUp">&nbsp;</asp:RequiredFieldValidator>
                                                                    </div>
                                                                </div>



                                                                <div class="text-center py-3">
                                                                    <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" OnClick="btnSave_Click" ValidationGroup="vgAddClient" ID="btnSave" runat="server" Text="Save"></asp:Button>&nbsp;&nbsp;
						                	<button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                                                </div>

                                                            </div>
                                                        </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </asp:Panel>

                                        </div>

                                    </div>
                                    <!-- modal-content -->
                                </div>
                                <!-- modal-dialog -->
                            </div>


                            <!-- /Page Wrapper -->
                            <!--modal section starts here-->


                            <!-- Slimscroll JS -->
                            <script src="../../assets/js/jquery-3.5.0.min.js"></script>

                            <!-- Bootstrap Core JS -->

                            <script src="../../assets/js/bootstrap.min.js"></script>

                            <script type="text/javascript">

                             
                                function CloseSendMessageModal() {
                                    jQuery.noConflict();
                                    console.log("Send Message inside Send_WhatsAppMessage")
                                   
                                    GetAllChatData();
                                }

                                function CloseShareMessageModal() {
                                    jQuery.noConflict();
                                    $("#shareSuccessFully").removeAttr("hidden");
                                    console.log("Send Message inside Send_WhatsAppMessage")

                                    setTimeout(function () {
                                        $("#shareSuccessFully").attr("hidden");
                                    }, 10000)
                                }

                                function Client1stResponseModalHide() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    window.location.reload();
                                    $("#add_NewResponse").modal('hide');


                                }




                                $('.clientTable .tdClient').on("click", function () {
                                    jQuery.noConflict();

                                    var data = $(this).find("span").text();

                                    var dataLength = data.length;
                                    console.log(dataLength);
                                    if (dataLength > 1) {
                                        var clientId = $(this).find("#hdnClientId").val();
                                        $.ajax({
                                            type: "POST",
                                            url: "Clients.aspx/GetAllFollowupsByClient",
                                            data: "{'clientId': '" + clientId + "'}",
                                            contentType: "application/json; charset=utf-8",
                                            datatype: "json",
                                            success: function (msg) {
                                                var result = JSON.parse(msg.d);





                                                console.log(result);
                                                console.log(result.length);
                                                if (result.length > 0) {
                                                    var html = "";
                                                    $.each(result, function (key, item) {
                                                        html += "<tr>";
                                                        html += "<td class='text-wrap'>" + item.Details + "</td>";
                                                        html += "<td class='text-wrap'>" + item.FollowupTypeName + "</td>";
                                                        html += "<td class='text-wrap'>" + item.StatusName + "</td>";
                                                        html += "<td class='text-wrap'>" + moment(item.FollowUpDate).format("Do-MMM-YYYY") + "</td>";
                                                        html += "<td class='text-wrap'>" + convert24hourTo12HourFormat(item.FollowUpTime) + "</td>";
                                                        html += "</tr>";



                                                    });
                                                    $('#tbodyAllFollowups').html(html);
                                                    $('#ViewAllFollowUps').modal('show');

                                                } else {

                                                    //alert("test");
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



                                function GetAllChatData() {

                               
                                    var ctId = document.getElementsByClassName('hdnClientIdTd').value;
                                    console.log("Data Added");
                                    console.log(ctId);
                                    var clientId = $('.hdnClientIdTd').val();
                                    console.log(clientId);
                                    console.log("Hello");
                                    $.ajax({
                                        type: "POST",
                                        url: "Clients.aspx/GetAllChatData",
                                        data: "{'clientId': '" + clientId + "'}",
                                        contentType: "application/json; charset=utf-8",
                                        datatype: "json",
                                        success: function (msg) {
                                            console.log("Testing Data");
                                            console.log(msg);
                                            var result = JSON.parse(msg.d);
                                            var html = "";
                                            $.each(result, function (key, item) {

                                                if (item.isClient) {

                                                    html += '<div class="row mt-2"><div class="col-sm-12">';
                                                    html += ' <span class="chatSpan1">' + item.UserName + '</span></div>';
                                                    html += '<div class="col-sm-6 chatgray"><p class="chatgrayText">' + item.ChatText +'</p></div>';
                                                    html += '<div class="col-sm-6 "></div>';
                                                    html += '<div class="col-sm-12"> <span class="chatSpan1">' + item.SysDate + '</span></div></div>';

                                                } else {

                                                    html += '<div class="row mt-2"><div class="col-sm-12">';
                                                    html += ' <span class="chatSpan2">' + item.UserName + '</span></div>';
                                                    html += '<div class="col-sm-6 "></div>';
                                                    html += '<div class="col-sm-6 chatgreen"><p>' + item.ChatText + '</p></div>';
                                                    html += '<div class="col-sm-12"> <span class="chatSpan2">' + item.SysDate + '</span></div></div>';


                                                }

                                            });

                                            $("#ChatBoxDataDiv").html(html);

                                            console.log(result);
                                            console.log(result.length);
                                         
                                        },
                                        error: function (msg) {
                                            console.log(msg);
                                            alert("attention Some thing is going wrong please try again");
                                        }
                                    });
                                }

                                function openAssignToModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    $("#updateAssignTo").modal('show');

                                }

                                function ClientLeadShare() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    $("#LeadShareModal").modal('show');

                                }

                                function CloseLeadShareModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(function () {
                                        jQuery.noConflict();
                                        $("#LeadShareModal").modal('hide');
                                    },
                                        3000
                                    );


                                }

                                function ClientDetails() {

                                    $("#leads-details").modal('show');


                                    GetAllChatData();

                                    setInterval(function () {
                                        GetAllChatData();
                                    }, 5000);

                                }


                                function ClientUpdateResponseModalHide() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(
                                        function () {
                                            jQuery.noConflict();
                                            $("#Update_ActivityStatus").modal('hide');
                                            window.location.reload();

                                        },
                                        3000
                                    );


                                }

                                function CloseUpdateAssignToModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(function () {

                                        $("#updateAssignTo").modal('hide');
                                        window.location.href = "/Portals/Clients/Clients.aspx";
                                    }, 2000);
                                }

                                function openUpdateModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    $("#updatestatus").modal('show');

                                }

                                function openUpdateActivityStatus(ActivityName) {

                                    var data = ActivityName.split("||");

                                    $(".txtUpdateActivityName").val(data[1]);
                                    $(".hdnActivityId").val(data[0]);
                                    jQuery.noConflict();
                                    $("#Update_ActivityStatus").modal('show');


                                }
                                function CloseUpdateStatusModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(function () {

                                        $("#updatestatus").modal('hide');
                                        window.location.href = "/Portals/Clients/Clients.aspx";
                                    }, 2000);

                                }



                                function openModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    $("#update_lead").modal('show');

                                }
                                function CloseModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(function () {

                                        $("#add_lead").modal('hide');
                                        window.location.reload();
                                    }, 2000);

                                }

                                function RefreshCurrentWindow() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    window.location.reload();
                                }
                                function CloseUpdateModal() {
                                    jQuery.noConflict();
                                    console.log("I am In Side");
                                    setTimeout(function () {

                                        $("#update_lead").modal('hide');
                                        window.location.href = "/Portals/Clients/Clients.aspx";
                                    }, 2000);

                                }

                                $(".checkboxHeader").on("change", function () {
                                    alert($(this).prop("checked"));


                                });





                                const convert24hourTo12HourFormat = (time) => {
                                    const time_part_array = time.split(":");
                                    let ampm = 'AM';
                                    if (time_part_array[0] >= 12) {
                                        ampm = 'PM';
                                    }
                                    if (time_part_array[0] > 12) {
                                        time_part_array[0] = time_part_array[0] - 12;
                                    }
                                    const formatted_time = time_part_array[0] + ':' + time_part_array[1] + ' ' + ampm;
                                    return formatted_time;
                                }
                            </script>
                            <script src="../../assets/plugins/bootstrap-datepicker/flatpickr.min.js"></script>
                            <script type="text/javascript">


                                $(function () {
                                    let isMobile = window.matchMedia("only screen and (max-width: 760px)").matches;

                                    if (isMobile) {
                                        var f4 = flatpickr(document.getElementsByClassName('timeFlatpickr'), {
                                            enableTime: true,
                                            noCalendar: true,
                                            dateFormat: "H:i",
                                            inline: true,


                                        })

                                        var date = new Date()

                                        var f4 = flatpickr(document.getElementsByClassName('dateFlatpickr'), {
                                            enableTime: false,
                                            altInput: true,

                                            minDate: "today",
                                            altFormat: "d/m/Y",
                                            DateFormat: "d/m/Y",
                                            inline: true,


                                        })
                                    } else {
                                        // The viewport is at least 768 pixels wide
                                        var f4 = flatpickr(document.getElementsByClassName('timeFlatpickr'), {
                                            enableTime: true,
                                            noCalendar: true,
                                            dateFormat: "H:i",



                                        })

                                        var date = new Date()

                                        var f4 = flatpickr(document.getElementsByClassName('dateFlatpickr'), {
                                            enableTime: false,
                                            altInput: true,

                                            minDate: "today",
                                            altFormat: "d/m/Y",
                                            DateFormat: "d/m/Y",

                                        })
                                    }
                                });

                                function getCookieValue(name) {
                                    cookieList = document.cookie.split('; ');

                                    cookies = {};
                                    cookies3 = '';
                                    for (i = cookieList.length - 1; i >= 0; i--) {


                                        cookie = cookieList[i].split(',');
                                        cookie2 = cookieList[i].toString();
                                        if (cookie2.includes(name)) {


                                            cookies3 = cookieList[i].toString()
                                        }





                                    }

                                    cookies3 = cookies3.replace("userInfo=", "");


                                    cookieslistnew = cookies3.split('&');

                                    for (i = cookieslistnew.length - 1; i >= 0; i--) {

                                        cookie = cookieslistnew[i].split('=');

                                        cookies[cookie[0]] = cookie[1];
                                    }


                                    return cookies[name];
                                }
                                autocomplete = "off"
                                autocomplete = "false"
                                autocomplete = "autocompleterandom"

                                $(document).ready(function () {
                                   
                                    document.getElementById("tdRemarks").style.cursor = "pointer";
                                    $('#tdRemarks').css('cursor', 'pointer');
                                    $('.clientTable .tdClient').css('cursor', 'pointer');

                                   

                                });


                            </script>

                            </asp:Content>
                            <asp:Content ContentPlaceHolderID="ContentScripts" runat="server">
                            </asp:Content>
