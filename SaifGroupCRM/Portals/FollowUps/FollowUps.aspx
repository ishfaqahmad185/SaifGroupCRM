<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="FollowUps.aspx.cs" Inherits="CRM.Portals.FollowUps.FollowUps" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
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
    </style>

    <!-- Page Wrapper -->
    <div class="page-wrapper">
        <!-- Page Content -->
        <div class="content container-fluid">
            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>

            <div class="crms-title row bg-white">
                <div class="col  p-0">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-calendar"></i>
                        </span>FollowUps </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">FollowUps</li>
                    </ul>
                </div>
            </div>

            <div class="page-header pt-3 mb-0 ">
                <div class="row">

                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">

                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="addtask" runat="server" data-toggle="modal" data-target="#add_Followups">New FollowUPS</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <h3><span id="spanClientName" runat="server"></span>Follow Ups</h3>
                            <hr />
                            <div class="table-responsive">

                                <asp:Repeater ID="RepeaterFollowUp" OnItemCommand="RepeaterFollowUp_ItemCommand" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>
                                            <thead>
                                                <tr>

                                                    <th>Client Name</th>
                                                    <th>Team Name</th>
                                                    <th>FollowupsType</th>
                                                    <th>Status</th>
                                                    <th>FollowUpsDate</th>
                                                    <th>FollowupsTime</th>

                                                    <th class="text-right">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>

                                            <td>
                                                <asp:LinkButton runat="server" CommandName="clientdetails" CommandArgument='<%#Eval("ClientId") %>'>
                                                    <span class="person-circle-b person-circle" runat="server" visible='<%# (Eval("ClientType").ToString()=="Cold Client")? true:false %>'><%# Eval("ClientName").ToString().Substring(0,1) %></span>
                                                    <span class="person-circle-c person-circle" runat="server" visible='<%# (Eval("ClientType").ToString()=="Moderate Client")? true:false %>'><%# Eval("ClientName").ToString().Substring(0,1) %></span>
                                                    <span class="person-circle-a person-circle" runat="server" visible='<%# (Eval("ClientType").ToString()=="Hot Client")? true:false %>'><%# Eval("ClientName").ToString().Substring(0,1) %></span>  
                                                    <%# Eval("ClientName") %>	</asp:LinkButton>
                                            </td>
                                            <td><%# DataBinder.Eval(Container.DataItem,"TeamName") %></td>
                                            <td class="text-wrap">
                                                <%# Eval("FollowupTypeName") %>	
                                            </td>
                                            <td class="text-wrap">
                                                <%# Eval("StatusName") %>	
                                            </td>

                                            <td class="text-wrap"><%# Eval("FollowUpDate", "{0: dd-MMM-yyyy}") %> </td>
                                            <td class="text-wrap"><%# Eval("Time12Hour") %> </td>

                                            <%--<td><%# Eval("StatusName") %></td>--%>
                                            <td class="text-center">
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="editfollowup" CommandArgument='<%# Eval("FollowupId") %>' Text="Edit This Manageteam">Edit This FollowUp</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="deletefollowup" CommandArgument='<%# Eval("FollowupId") %>'>Delete This FollowUp</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="updatestatus" CommandArgument='<%#Eval("FollowupId") %>'>Update FollowUp Status</asp:LinkButton>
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
                        </div>
                    </div>
                </div>




            </div>
            <!-- /Page Content -->

            <div class="row mt-3 pt-3" id="divMyTeamClientsDetail" runat="server">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <h3>Team-Follow ups Summary</h3>
                            <hr />
                            <div class="table-responsive">

                                <asp:Repeater ID="gvMyTeamInfo" runat="server" OnItemCommand="gvMyTeamInfo_ItemCommand">

                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable2 display nowrap" id="example2" hidden>
                                            <thead>
                                                <tr>


                                                    <th>Display Name</th>
                                                    <th>Total</th>
                                                    <th>Today </th>
                                                    <th>Past</th>
                                                    <th>Overdue</th>
                                                    <th>Upcomming</th>



                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>

                                            <td>
                                                <asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'><span class="person-circle-a person-circle"><%# Eval("DisplayName").ToString().Substring(0,1) %></span>       <%# Eval("DisplayName") %>	</asp:LinkButton>


                                            </td>


                                        <td class="text-wrap text-center"><asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalActivity") %> </asp:LinkButton>  </td>
                                        <td class="text-wrap text-center"> <asp:LinkButton runat="server" CommandName="teamdetail-todayactivity" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TodayActivity") %> </asp:LinkButton></td>
                                        <td class="text-wrap text-center"> <asp:LinkButton runat="server" CommandName="teamdetail-pastactivity" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("PastActivity") %> </asp:LinkButton></td>
                                        <td class="text-wrap text-center"> <asp:LinkButton runat="server" CommandName="teamdetail-overdueleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("OverDueActivity") %> </asp:LinkButton></td>
                                        <td class="text-wrap text-center"> <asp:LinkButton runat="server" CommandName="teamdetail-upcomingleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("UpcommingActivity") %> </asp:LinkButton></td>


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
        <!-- /Page Wrapper -->

    </div>
    <!-- /Main Wrapper -->



    <!--system users Modal -->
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
                                                                        <td class="border-0"><span runat="server" id="spnClientId"></span></td>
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
                                                    <div class="accordion-header js-accordion-header">Description Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td>Description</td>
                                                                        <td>Interested in model:<span id="FormName" runat="server"></span>  </td>
                                                                    </tr>
                                                                </tbody>
                                                            </table>
                                                        </div>

                                                    </div>
                                                </div>


                                                <div class="tasks__item crms-task-item">
                                                    <div class="accordion-header js-accordion-header">Lead Conversion Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td>Converted Contact</td>
                                                                        <td>John</td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Converted Organization</td>
                                                                        <td>Umbrella</td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Converted Opportunity</td>
                                                                        <td>Lorem ipsum</td>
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
                                            <div class="row m-3">
                                                <div class="col-sm-12">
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
    <!-- modal -->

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
                                                            <asp:UpdatePanel ID="UpdatePanel6" runat="server">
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
                                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                                <ContentTemplate>
                                                                    <div class="row ">
                                                                        <div class="col-sm-12">
                                                                            <uc:msg ID="uc_msgAddNewActivity" runat="server" />
                                                                        </div>
                                                                    </div>
                                                                    <div class="row ">
                                                                        <div class="col-sm-12 ">


                                                                            <asp:ValidationSummary ID="ValidationSummary2" runat="server" ValidationGroup="vgAddFollowUp" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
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

                                                                                    <asp:DropDownList ID="DropDownList1" readonly="true" Enabled="false" runat="server" CssClass="form-control">
                                                                                    </asp:DropDownList>
                                                                                </div>

                                                                            </div>

                                                                            <div class="form-group row">


                                                                                <div class="col-sm-6">
                                                                                    <label class="col-form-label">FollowUp Date</label>
                                                                                    <div class="cal-icon">
                                                                                        <asp:TextBox runat="server" class="form-control dateFlatpickr" ID="TextBox1" type="text" placeholder="MM/DD/YY"></asp:TextBox>
                                                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" Display="Dynamic" ControlToValidate="txtFollowUpDate" ErrorMessage="Enter Followup Date" ValidationGroup="vgAddFollowUp">&nbsp;</asp:RequiredFieldValidator>

                                                                                    </div>

                                                                                </div>

                                                                                <div class="col-sm-6">
                                                                                    <%--<label for="inputMDEx1">FollowUp time</label>
                                             <input type="time" id="inputMDEx1" class="form-control">--%>
                                                                                    <label class="col-form-label">FollowUp Time</label>
                                                                                    <asp:TextBox ID="TextBox2" class="form-control flatpickr flatpickr-input active timeFlatpickr selectpicker" ReadOnly="false" runat="server" placeholder="Select Time.."></asp:TextBox>

                                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" Display="Dynamic" ControlToValidate="txtFollowUpTime" ErrorMessage="Enter Followup Time" ValidationGroup="vgAddFollowUp">&nbsp;</asp:RequiredFieldValidator>

                                                                                </div>
                                                                            </div>
                                                                            <div class="form-group row">
                                                                                <div class="col-sm-6" runat="server" visible="false">
                                                                                    <label class="col-form-label">Followup Name</label>
                                                                                    <asp:TextBox class="form-control" type="text" placeholder="Type your Message " Text="-" ID="TextBox3" runat="server"></asp:TextBox>


                                                                                </div>

                                                                                <div class="col-sm-6">
                                                                                    <label class="col-form-label">FollowUp Type</label>

                                                                                    <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control">
                                                                                    </asp:DropDownList>
                                                                                </div>
                                                                                <div class="col-sm-6">
                                                                                    <label class="col-form-label">Remarks</label>
                                                                                    <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="TextBox4" runat="server" placeholder="Enter details here"></asp:TextBox>
                                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" ControlToValidate="txtDetails" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgAddFollowUp" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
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




    <div class="modal right fade" id="UpdateFollowUps" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update FollowUps</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                        <ContentTemplate>

                            <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="uc_msgUpdateStatus" runat="server" />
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
                                            <label class="col-form-label">Client Name</label>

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
                                            <asp:TextBox ID="UpdatetxtFollowupTime" class="form-control flatpickr flatpickr-input active timeFlatpickr selectpicker " ReadOnly="false" runat="server" placeholder="Select Time.."></asp:TextBox>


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
                                                <%--<asp:ListItem Value="1">Select</asp:ListItem>
												<asp:ListItem Value="2">Not Connected</asp:ListItem>
												<asp:ListItem Value="3">Connected</asp:ListItem>--%>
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


    <div class="modal  fade Update_ActivityStatus" id="Update_ActivityStatus" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content ">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update Activity</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">

                    <asp:UpdatePanel ID="UpdatePanel7" runat="server">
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
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" ControlToValidate="txtUpdateActivityRemarks" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgUpdateActivity" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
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




    <div class="modal right fade" id="add_Followups" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add FollowUps</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">

                    <asp:UpdatePanel ID="up_AddFollowUpStatus" runat="server">
                        <ContentTemplate>
                            <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="Uc_Msg2" runat="server" />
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

                                            <asp:DropDownList ID="ddlclientId" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>

                                        <div class="col-sm-6">
                                            <label class="col-form-label">Team Name</label>

                                            <asp:DropDownList ID="ddlTeamId" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <div class="col-sm-4">
                                            <label class="col-form-label">FollowUp Type</label>

                                            <asp:DropDownList ID="ddlFollowupType" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>

                                        <div class="col-sm-4">
                                            <label class="col-form-label">FollowUp Date</label>
                                            <div class="cal-icon">
                                                <asp:TextBox runat="server" class="form-control dateFlatpickr" ID="txtFollowUpDate" type="text" placeholder="MM/DD/YY"></asp:TextBox>
                                            </div>

                                        </div>

                                        <div class="col-sm-4">
                                            <%--<label for="inputMDEx1">FollowUp time</label>
                                             <input type="time" id="inputMDEx1" class="form-control">--%>
                                            <label class="col-form-label">FollowUp Time</label>
                                            <asp:TextBox ID="txtFollowUpTime" class="form-control flatpickr flatpickr-input active timeFlatpickr selectpicker" ReadOnly="false" runat="server" placeholder="Select Time.."></asp:TextBox>


                                        </div>
                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Message</label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Type your Message " ID="txtMessage" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvtxtMessage" runat="server" Display="Dynamic" ControlToValidate="txtMessage" ErrorMessage="Enter Your Message" ValidationGroup="vgAddFollowUp">&nbsp;</asp:RequiredFieldValidator>


                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Status</label>
                                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                                <%--<asp:ListItem Value="1">Select</asp:ListItem>
												<asp:ListItem Value="2">Not Connected</asp:ListItem>
												<asp:ListItem Value="3">Connected</asp:ListItem>--%>
                                            </asp:DropDownList>

                                        </div>

                                    </div>

                                    <div class="form-group row">


                                        <div class="col-sm-6">
                                            <label class="col-form-label">Details</label>
                                            <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" Rows="4" ID="txtDetails" runat="server" placeholder="Enter details here"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvtxtDetails" ControlToValidate="txtDetails" runat="server" ErrorMessage="Enter Details" ValidationGroup="vgAddFollowUp" Display="Dynamic">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>


                                    <div class="text-center py-3">
                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgAddFollowUp"></asp:Button>&nbsp;&nbsp;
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
    <!-- modal -->


    <div class="modal right fade" id="updatestatuss" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Followup Status Data</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <asp:UpdatePanel ID="updatepanel3" runat="server">
                        <ContentTemplate>

                            <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="uc_msgUpdateFollowupStatus" runat="server" />
                                </div>



                                <div class="row ">
                                    <div class="col-sm-12 ">



                                        <asp:ValidationSummary class="alert alert-danger" runat="server" ID="validationsummary1" DisplayMode="bulletlist"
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
                                                <label class="col-form-label">Client name</label>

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
                                                <asp:TextBox class="form-control" name="followupoldstatus" runat="server" ID="txtoldstatus" ReadOnly="true" type="text"></asp:TextBox>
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
                                            <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnupdatestatus" OnClick="btnupdatestatus_click" runat="server" Text="update"></asp:Button>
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





    <!--Deal details Modal -->

    <!-- modal -->







    <script src="../../assets/js/jquery-3.5.0.min.js"></script>
    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            var value = getCookieValue("RoleId");

            if (value == "1") {
                $('#example').DataTable({
                    dom: 'Bfrtip',
                    buttons: [
                        'copy', 'csv', 'excel', 'pdf', 'print'
                    ],
  order: [[6, 'desc']]
                });
                $('#example2').DataTable({
                    dom: 'Bfrtip',
                    buttons: [
                        'copy', 'csv', 'excel', 'pdf', 'print'
                    ],
  order: [[6, 'desc']]
                });

            }
            else {
                $('#example').addClass("datatable");
                $('#example2').addClass("datatable");
            }

            $('#example').removeAttr("hidden");
            $('#example2').removeAttr("hidden");



           
        });

$(window).on("load", function () {
            $('#example').removeAttr("hidden");


            $('#example2').removeAttr("hidden");

        })
      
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

        function openUpdateFollowUpModal() {
            $("#UpdateFollowUps").modal('show');

        }
        function CloseModal() {

            setTimeout(function () {

                $("#add_Followups").modal('hide');
                window.location.reload();
            }, 2000);

        }
        function CloseUpdateModal() {

            setTimeout(function () {

                $("#Update_Followups").modal('hide');
                window.location.href = "/Portals/FollowUps/FollowUps.aspx";
            }, 2000);

        }


        function openUpdateFollowUpStatusModal() {

            $("#updatestatuss").modal('show');

        }

        function UpdateFollowUp() {
            $("#Update_Followups").modal('show');
        }



        //function openupdatestatusmodel() {
        //          $("#updatestatus").model('show');
        //}

        function CloseUpdateFollowUpStatusModal() {
            setTimeout(function () {

                $("#updatestatuss").modal('hide');
                window.location.href = "/Portals/FollowUps/FollowUps.aspx";
            }, 2000);

        }
        function ClientDetails() {

            $("#leads-details").modal('show');

        }

        function Client1stResponseModalHide() {

            $("#add_NewResponse").modal('hide');
            window.location.reload();

        }

        function ClientUpdateResponseModalHide() {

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
            setTimeout(function () {

                $("#updateAssignTo").modal('hide');
                window.location.href = "/Portals/Clients/Clients.aspx";
            }, 2000);
        }

        function openUpdateActivityStatus(ActivityName) {

            var data = ActivityName.split("||");

            $(".txtUpdateActivityName").val(data[1]);
            $(".hdnActivityId").val(data[0]);
            jQuery.noConflict();
            $("#Update_ActivityStatus").modal('show');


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
        autocomplete = "off"
        autocomplete = "false"
        autocomplete = "autocompleterandom"
        $(window).on(
            "load",
            function () {
                console.log("hello");
                console.log($(".dataTables_filter>input").val());
                console.log($(".dataTables_filter input").val());
                $(".dataTables_filter input").attr("autocomplete", "chrome-off");
                $(".dataTables_filter input").attr("name", "chrome-off");
                $(".dataTables_filter input").val("");
            });
        $(document).ready(function () {
            $("input[type='search']").wrap("<form>");
            $("input[type='search']").closest("form").attr("autocomplete", "off");
        });
    </script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
