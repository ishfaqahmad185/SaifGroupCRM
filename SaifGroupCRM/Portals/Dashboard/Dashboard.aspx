<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CRM.Portals.Dashboard.Dashboard" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="../../assets/plugins/morris/morris.css">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <div class="page-wrapper">
        <div class="content container-fluid">


            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="la la-table"></i>
                        </span>Leads Dashboard</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Leads Dashboard</li>
                    </ul>
                </div>
            </div>
            <!-- /Page Header -->
            <div class="row">
                <div class="col-sm-12">
                    <div class="row">
                        <div class="col">
                            My  Summary
									
                        </div>
                        <div class="col w-75 text-right">
                            <i class="fa fa-chevron-down text-right"></i>&nbsp;&nbsp; <i class="fa fa-times text-right"></i>
                        </div>
                    </div>


                </div>
                <div class="col-sm-12 widget-content">
                    <div class="row ">
                        <div class="col-sm-12">
                            <uc:msg ID="Uc_Msg2" runat="server" />
                        </div>
                    </div>

                    <div class="row">


                        <div class="col-sm-12">
                            <h3 runat="server" id="adminInfo">My Team  </h3>
                        </div>



                        <div class="col-sm-12 widget-content">
                            <div class="row ">

                                <div class="col-sm-2" id="divTotalAdmin" runat="server">
                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
                                            <asp:LinkButton runat="server" ID="btnTotalAdmin" CommandArgument="1" OnClick="AllUserInfo_Click">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-male  fa-2x fa-fw  text-black-50 iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Admin</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totaladmins" id="totaladmins" runat="server">10</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>

                                <div class="col-sm-2" id="divclassCEO" runat="server">
                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
                                            <asp:LinkButton runat="server" ID="lnkTotalCXO" CommandArgument="2" OnClick="AllUserInfo_Click">

                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-male  fa-2x fa-fw  text-black-50 iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total CXO</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalCEO" id="H3TotalCEO" runat="server">10</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-2" id="divTotalHod" runat="server">
                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
								<asp:LinkButton runat="server" ID="lnkTotalHOD" CommandArgument="3" OnClick="AllUserInfo_Click">

                                            <div class="row">
                                                <div class="col-sm-3 pt-2">
                                                    <i class="fa fa-header  fa-2x fa-fw  text-black-50 iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Total HOD</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center totalhods" id="totalhods" runat="server">10</h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                    </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-3" id="divTotalUser" runat="server">
                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
								<asp:LinkButton runat="server" ID="lnkTotalTeammanager" CommandArgument="4" OnClick="AllUserInfo_Click">

                                            <div class="row">
                                                <div class="col-sm-3 pt-2">
                                                    <i class="fa fa-user  fa-2x fa-fw  text-black-50 iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Total Team Manager</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center totalusers" id="totalusers" runat="server">10</h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                    </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-3" id="divTotalTeamMember" runat="server">
                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
								<asp:LinkButton runat="server" ID="lnkTotalTeamMember" CommandArgument="5" OnClick="AllUserInfo_Click">

                                            <div class="row">
                                                <div class="col-sm-3 pt-1">
                                                    <i class="fa fa-male  fa-2x fa-fw  text-black-50 iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Total Team Member</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center" id="totalteam" runat="server">10</h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                    </asp:LinkButton>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <hr />
                    </div>

                    <div class="row">


                        <div class="col-sm-12">
                            <h3 runat="server" id="allClientSummary">All Leads Summary </h3>
                        </div>


                        <div class="col-sm-12 widget-content">
                            <div class="row ">
                                <div class="col-sm-3" id="allClientTotal" runat="server">
                                    <asp:LinkButton  runat="server" ID="lnkTotalLeads" CommandArgument="total" OnClick="AllLeadsInfo_Click">

                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2">
                                            <div class="row">
                                                <div class="col-sm-3 pt-2">
                                                    <i class="fa fa-child   fa-fw fa-2x  text-black-50  iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Total Leads</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center totalLeads" id="H1allClienttotal" runat="server">10</h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
</asp:LinkButton>
                                </div>
                                <div class="col-sm-3" id="allClientNewLead" runat="server">
                                    <asp:LinkButton  runat="server" ID="lnkNewLeads" CommandArgument="new" OnClick="AllLeadsInfo_Click">
                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-bullhorn  fa-2x fa-fw  text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">New Leads</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalnotcontacted" id="h2allClientNewLead" runat="server">0</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                <div class="col-sm-3" id="allclientLostLead" runat="server">

                                    <asp:LinkButton  runat="server" ID="lnkLostLeads" CommandArgument="lost" OnClick="AllLeadsInfo_Click">

                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2 ">
                                            <div class="row">
                                                <div class="col-sm-3 pt-2">
                                                    <i class="fa fa-close  fa-2x fa-fw  text-black-50   iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Lost Leads</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center totalLostcontacted" id="H3allclientLostLead" runat="server"></h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                        </asp:LinkButton>

                                </div>
                                <div class="col-sm-3" id="allclientSuccessLead" runat="server">

                                    <asp:LinkButton  runat="server" ID="lnkSuccessLeads" CommandArgument="success" OnClick="AllLeadsInfo_Click">

                                    <div class="card iconCard">
                                        <div class="card-body p-1 pt-2 ">
                                            <div class="row">
                                                <div class="col-sm-3 pt-2">
                                                    <i class="fa fa-thumbs-up  fa-2x fa-fw text-black-50   iconrotation"></i>
                                                </div>
                                                <div class="col-sm-9">
                                                    <div class="row">
                                                        <div class="col-sm-12">
                                                            <h5 class=" text-center">Success Leads</h5>
                                                        </div>
                                                        <div class="col-sm-12">
                                                            <h3 class=" text-center totalLeadSuccess" id="H4allclientSuccessLead" runat="server"></h3>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                        </asp:LinkButton>

                                </div>
                            </div>
                        </div>
                        <hr />
                    </div>

                    <div class="row">
                        <div class="col-sm-12">
                            <h3>My Leads Summary  </h3>
                        </div>

                        <div class="col-sm-12 widget-content">
                            <div class="row ">
                                <div class="col-sm-3" id="divTotalLeads" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnTotalLeads_Click" ID="btnTotalLeads">
                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-child   fa-fw fa-2x  text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Leads</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center mytotalLeads" id="totalleads" runat="server">10</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                <div class="col-sm-3" id="divTotalNewLeads" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnNewLeads_Click"  ID="btnNewLeads">
                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-bullhorn  fa-2x fa-fw  text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">New Leads</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center mytotalnotcontacted" id="h3TotalNewLeads" runat="server">0</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                <div class="col-sm-3" id="divLostClosed" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnLostLeads_Click" ID="btnLostLeads">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2 ">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-close  fa-2x fa-fw  text-black-50   iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Lost Leads</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center mytotalLostcontacted" id="totallost" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                <div class="col-sm-3" id="divTotalSuccessLeads" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnSuccessLeads_Click" ID="btnSuccessLeads">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2 ">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-thumbs-up  fa-2x fa-fw text-black-50   iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Success Leads</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center mytotalLeadSuccess" id="H3TotalSuccessLeads" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                            </div>
                        </div>
                        <hr />
                    </div>

                    <div class="row">
                        <div class="col-sm-12">
                            <h3>My Followups Summary  </h3>
                        </div>
                        <div class="col-sm-12 widget-content">
                            <div class="row">
                                <div class="col-sm-3" id="divTotalActivity" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnTotalActivity_Click" ID="btnTotalActivity">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fas fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Follow Ups</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="H3TotalActivity" runat="server">10</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                <div class="col-sm-3" id="divPastActivity" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnPastActivity_Click" ID="btnPastActivity">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fab fa-adversal  fa-2x fa-fw text-black-50   iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Past Follow Ups</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalPastActivity" id="h3PastActivity" runat="server">10</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                <div class="col-sm-2" id="divTodayActivity" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnTodayActivity_Click" ID="btnTodayActivity">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fas fa-calendar-day fa-2x fa-fw  text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Today</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalTodayActivity" id="h3TodayActivity" runat="server">0</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                <div class="col-sm-2" id="divUpcommingActivity" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnUpcommingActivity_Click" ID="btnUpcommingActivity">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2 ">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa-thin fa-timeline fa-2x fa-fw  text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <span class=" text-center text-16">Upcomming</span>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalUpCommingActivity" id="h3UpcommingActivity" runat="server">0</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                <div class="col-sm-2" id="divOverDueActivity" runat="server">
                                    <asp:LinkButton runat="server" OnClick="btnOverdueActivity_Click" ID="btnOverdueActivity">

                                        <div class="card iconCard">
                                            <div class="card-body  p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fab fa-red-river fa-male  fa-2x fa-fw text-black-50 iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Overdue </h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalOverDueActivity" id="h3OverDueActivity" runat="server">0</h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                            </div>
                              <div class="row">
                                <div class="col-sm-2" id="divTotalCalls" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="5" OnClick="lnkTotalCalls_Click" ID="lnkTotalCalls">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Calls</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3TotalCalls" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                    <div class="col-sm-2" id="divTodayCalls" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="6" OnClick="lnkTotalCalls_Click" ID="lnkTodayCalls">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Today Calls</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3TodayCalls" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                   <div class="col-sm-2" id="divUpcommingCalls" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="7" OnClick="lnkTotalCalls_Click" ID="lnkUpcommingCalls">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Upcoming Calls</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3UpcomingCalls" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                  <div class="col-sm-2" id="divTotalMeetings" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="8" OnClick="lnkTotalCalls_Click" ID="lnkTotalMeetings">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Total Meetings</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3TotalMeetings" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>
                                  <div class="col-sm-2" id="divTodayMeetings" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="9" OnClick="lnkTotalCalls_Click" ID="lnkTodayMeetings">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Today Meetings</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3TodayMeetings" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>

                                   <div class="col-sm-2" id="divUpcomingMeetings" runat="server">
                                    <asp:LinkButton runat="server" CommandArgument="10" OnClick="lnkTotalCalls_Click" ID="lnkUpcomingMeetings">

                                        <div class="card iconCard">
                                            <div class="card-body p-1 pt-2">
                                                <div class="row">
                                                    <div class="col-sm-3 pt-2">
                                                        <i class="fa fa-chart-line  fa-2x fa-fw text-black-50  iconrotation"></i>
                                                    </div>
                                                    <div class="col-sm-9">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <h5 class=" text-center">Upcoming Meetings</h5>
                                                            </div>
                                                            <div class="col-sm-12">
                                                                <h3 class=" text-center totalActivity" id="h3UpcomingMeetins" runat="server"></h3>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:LinkButton>
                                </div>


                               
                            </div>
                        </div>
                        <hr />
                    </div>

                </div>
            </div>

            <div class="row " id="divMyTeamClientsDetail" runat="server">
                <div class="col-md-6">
                    <div class="card mb-0">

                        <div class="card-body">
                            <h3>My Team-Lead Summary</h3>
                            <hr />


                            <asp:Repeater ID="gvMyTeamInfo" runat="server" OnItemCommand="gvMyTeamInfo_ItemCommand">

                                <HeaderTemplate>


                                    <table class="table table-striped table-nowrap custom-table mb-0 " id="clientTable2">
                                        <thead class="p-0">
                                            <tr class="p-0">


                                                <th class="p-0 pt-1 pb-1">Display Name</th>
                                                <th class="p-0 pt-1 pb-1">Total </th>
                                                <th class="p-0 pt-1 pb-1">New</th>


                                                <th class="p-0 pt-1 pb-1">Successfull</th>
                                                <th class="p-0 pt-1 pb-1">Lost</th>



                                            </tr>
                                        </thead>
                                </HeaderTemplate>

                                <ItemTemplate>

                                     <tr>

                                            <td>
                                                <asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'><span class="person-circle-a person-circle"><%# Eval("DisplayName").ToString().Substring(0,1) %></span>       <%# Eval("DisplayName") %>	</asp:LinkButton>

                                            </td>

                                            <td class="text-wrap text-center"><asp:LinkButton runat="server" CommandName="teamdetail" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalLeads") %></asp:LinkButton> </td>
                                        <td class="text-wrap text-center"><asp:LinkButton runat="server" CommandName="teamdetail-newleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalNewLeads") %></asp:LinkButton> </td>
                                        <td class="text-wrap text-center"><asp:LinkButton runat="server" CommandName="teamdetail-successleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalSuccessLeads") %></asp:LinkButton> </td>
                                        <td class="text-wrap text-center"><asp:LinkButton runat="server" CommandName="teamdetail-lostleads" CommandArgument='<%#Eval("UserId") %>'> <%# Eval("TotalLostLeads") %></asp:LinkButton> </td>
                                        </tr>

                                </ItemTemplate>

                                <FooterTemplate>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>



                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card mb-0">
                        <div class="card-body">
                            <h3>My Team Follow Ups Summary</h3>
                            <hr />


                            <asp:Repeater ID="rptActivityData" runat="server" OnItemCommand="rptActivityData_ItemCommand">

                                <HeaderTemplate>
                                    <table class="table table-striped table-nowrap custom-table mb-0 " id="clientTable2">
                                        <thead>
                                            <tr>


                                                <th class="p-0 pt-1 pb-1">Display Name</th>
                                                <th class="p-0 pt-1 pb-1">Total</th>
                                                <th class="p-0 pt-1 pb-1">Today</th>
                                                <th class="p-0 pt-1 pb-1">Past</th>
                                                <th class="p-0 pt-1 pb-1">Overdue</th>
                                                <th class="p-0 pt-1 pb-1">Upcomming</th>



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




            <div class="row graphs mt-4">
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Total Lead</h3>
                            <canvas id="pie-chart" width="800" height="450"></canvas>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Detail About Leads Status</h3>
                            <canvas id="bar-chart-horizontal" width="800" height="450"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="row graphs">
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Activity Status</h3>
                            <canvas id="pie-chart-activity" width="800" height="450"></canvas>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Detail About Activity</h3>
                            <canvas id="bar-chart-horizontal-activity" width="800" height="450"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row graphs mt-4" hidden>
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Successfull Leads Statistics</h3>
                            <canvas id="bar-chart-grouped" width="800" height="450"></canvas>
                        </div>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Complete Leads Statistics</h3>
                            <div id="line-charts"></div>
                        </div>
                    </div>
                </div>


                <div class="col-md-6" hidden>
                    <div class="card h-100">
                        <div class="card-body">
                            <h3 class="card-title">Total Revenue</h3>
                            <div id="bar-charts"></div>
                        </div>
                    </div>
                </div>

            </div>
            <input type="hidden" runat="server" id="hdnTotalLeadsByMonth" class="hdnTotalLeadsByMonth" />
            <input type="hidden" runat="server" id="hdnTotalLeadsSuccessByMonth" class="hdnTotalLeadsSuccessByMonth" />
            <input type="hidden" runat="server" id="hdnTotalLeadsNewByMonth" class="hdnTotalLeadsNewByMonth" />
            <input type="hidden" runat="server" id="hdnTotalLeadsLostByMonth" class="hdnTotalLeadsLostByMonth" />




        </div>
    </div>
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <script>


        $(document).ready(
            function () {
                $(".iconCard").hover(

                    function () {

                        $(this).find(".iconrotation").addClass("fa-spin");
                    },
                    function () {
                        $(this).find(".iconrotation").removeClass("fa-spin");
                    }
                );



            });
        $('.fa-chevron-down').click(function (e) {
            e.preventDefault();

            $(this).toggleClass("fa-chevron-up");

            $(this).parent().parent().parent().siblings(".widget-content").slideToggle();
        });

        $('.fa-times').on('click', function (e) {
            e.preventDefault();
            $(this).parent().parent().parent().parent().hide();



        });
    </script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
    <script src="../../assets/js/morris.js"></script>
    <script src="../../assets/plugins/raphael/raphael.min.js"></script>
    <script src="../../assets/js/chart.js"></script>
    <script src="../../assets/js/linebar.min.js"></script>
    <script src="../../assets/js/piechart.js"></script>
  

</asp:Content>
