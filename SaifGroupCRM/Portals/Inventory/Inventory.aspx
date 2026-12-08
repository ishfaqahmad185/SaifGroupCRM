<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="Inventory.aspx.cs" Inherits="CRM.Portals.Inventory.Inventory" %>


<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    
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
                            <i class="fas fa-warehouse"></i>
                        </span>Import Inventory Bluk Data </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Inventory Excel</li>
                    </ul>
                </div>
            </div>

            <div class="page-header pt-3 mb-3 ">
                <div class="row">

                    <div class="col ">
                        <div class="dropdown smallDevicesShowOnly">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"><i class="fa fa-tasks"></i> <span class="">Actions</span></a>
                            <div class="dropdown-menu" style="">
                                <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/Inventory/InventoryData.aspx" runat="server" ID="lnkTeamList"><i class="fa fa-eye"></i> View All Inventory</asp:LinkButton>


                                <asp:LinkButton CssClass="btn btn-primary text-left text-white w-100 " href="../../Portals/Inventory/Inventory.aspx" runat="server" ID="lnkAssignTeamMember"><i class="fas fa-warehouse"></i>  Import Inventory From Excel</asp:LinkButton>
                            </div>
                        </div>
                        <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Inventory/InventoryData.aspx" runat="server" ID="btnTeamList"><i class="fa fa-eye"></i> View All Inventory</asp:LinkButton>


                        <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/Inventory/Inventory.aspx" runat="server" ID="btnAssignTeamMember"><i class="fas fa-warehouse"></i>  Import Inventory From Excel</asp:LinkButton>


                    </div>
                </div>
            </div>

            <div class="row mt-3">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <hr />
                            <form method="post">
                                <div class="form-group row">
                                    <div class="col-sm-12">
                                        <asp:FileUpload runat="server" ID="ExcelFile" CssClass="form-control-file" />
                                    </div>
                                    <div class="col-sm-12 m-2">
                                        <asp:Button runat="server" ID="btnShowFile" OnClick="btnShowFile_Click" CssClass="btn btn-lg bg-gradient-success w-25 widthSmallScreenOnly" Text="Show Data" />

                                    </div>


                                </div>



                            </form>

                        </div>
                    </div>
                </div>




            </div>

            <div class="row" id="divInventoryGrid" runat="server">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="table-responsive">

                                        <asp:GridView ID="grvInventory" OnRowDataBound="grvInventory_RowDataBound" runat="server" CellPadding="4" CssClass="table table-striped table-bordered table-hover  tablenowrap" ForeColor="#333333">
                                            <AlternatingRowStyle BackColor="White" />

                                        </asp:GridView>

                                    </div>
                                </div>
                                <div class="col-sm-12 mt-2">
                                    <asp:Button runat="server" ID="btnfileUpload" OnClick="btnfileUpload_Click" CssClass="btn btn-lg w-50 text-center bg-gradient-success" Text="Upload Data" />
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

            </div>
            <!-- /Page Content -->

        </div>
        <!-- /Page Wrapper -->

    </div>


    <!-- /Main Wrapper -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
