<%@ Page Title="Cold Calling Bluk Data" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="ImportDataBulk.aspx.cs" Inherits="CRM.Portals.ColdCalling.ImportDataBulk" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
       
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
                        </span>Import Cold Calling Bluk Data </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Cold Calling</li>
                    </ul>
                </div>
            </div>

                <div class="page-header pt-3 mb-0 ">
                 <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                         <div class="col-sm-12 mb-3">
                                                 <div class="dropdown smallDevicesShowOnly">
									<a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"> <i class="fa fa-tasks"> </i> Actions</a>
									<div class="dropdown-menu" style="">
									<asp:LinkButton CssClass="btn btn-primary text-white text-left w-100" href="../../Portals/ColdCalling/ImportDataBulk.aspx" runat="server" ID="lnkImportColdCalling"><i class="fa fa-file-alt"></i> Import Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/ColdCallingData.aspx" runat="server" ID="lnkColdColdCallingData"><i class="fa fa-database"></i> View All Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/AssignColdCallingData.aspx" runat="server" ID="lnkAssignColdCalling"><i class="fa fa-add"></i> Assign Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/RemoveAssignColdCalling.aspx" runat="server" ID="lnkRemoveColdCalling"><i class="fa fa-remove"></i> Remove Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/DeleteColdCallingData.aspx" runat="server" ID="lnkDeleteColdCalling"><i class="fa fa-trash-can-arrow-up"></i> Delete Data</asp:LinkButton>
	</div>
								</div>
                                    <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/ColdCalling/ImportDataBulk.aspx" runat="server" ID="btnImportColdCalling"><i class="fa fa-file-alt"></i> Import Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/ColdCallingData.aspx" runat="server" ID="btnColdColdCallingData"><i class="fa fa-database"></i> View All Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/AssignColdCallingData.aspx" runat="server" ID="btnAssignColdCalling"><i class="fa fa-add"></i> Assign Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/RemoveAssignColdCalling.aspx" runat="server" ID="btnRemoveColdCalling"><i class="fa fa-remove"></i> Remove Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/DeleteColdCallingData.aspx" runat="server" ID="btnDeleteColdCalling"><i class="fa fa-trash-can-arrow-up"></i> Delete Data</asp:LinkButton>

                                        </div>
                                    </div>
                                  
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
                                        <asp:FileUpload runat="server" ID="upColdCallingFile" CssClass="form-control-file" />
                                    </div>
                                    <div class="col-sm-12 m-2">
                                        <asp:Button runat="server" ID="btnShowFile" OnClick="btnShowFile_Click" CssClass="btn btn-lg bg-gradient-success w-25 widthSmallScreenOnly" Text="Show Data" />

                                    </div>


                                </div>
                                <div class="col-sm-3">
                                    <label class="col-form-label">
                                        Select Project
                                    </label>
                                    <asp:DropDownList CssClass="form-control custom-control" runat= "server" ID="ddlProjectIdselect"></asp:DropDownList>

                                </div>


                            </form>

                        </div>
                    </div>
                </div>




            </div>

            <div class="row" id="divColdCallingGrid" runat="server">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <asp:UpdateProgress runat="server" AssociatedUpdatePanelID="ImportDataBluk">
                                <ProgressTemplate>
                                    <img src="../../assets/img/Spinning%20arrows.gif" />
                                </ProgressTemplate>
                            </asp:UpdateProgress>
                            <asp:UpdatePanel runat="server" ID="ImportDataBluk">
                                <ContentTemplate>
                                     <div class="row m-3">
                                <div class="col-sm-12">
                                     <asp:ValidationSummary class="alert alert-danger" ValidationGroup="vgImortColdCallingData" runat="server" ID="ValidationSummary1" DisplayMode="BulletList"
                                        HeaderText="You must enter a value in the following fields:"
                                        Font-Names="verdana"
                                        Font-Size="12" />
                                </div>
                            </div>
                            <div class="row m-3">
                                <div class="col-sm-6">
                                    <label class="col-form-label">
                                        Project 
                                    </label>
                                    <asp:DropDownList runat="server" CssClass="form-control custom-select" ID="ddlProjectId"></asp:DropDownList>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">
                                        Detail 
                                    </label>
                                    <asp:TextBox CssClass="form-control" runat="server" ID="txtDetail"></asp:TextBox>
                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtDetail" ErrorMessage="Detail Required." Display="None" ValidationGroup="vgImortColdCallingData"></asp:RequiredFieldValidator>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="table-responsive">

                                        <asp:GridView ID="grvColdCalling"  OnRowDataBound="grvColdCalling_RowDataBound" runat="server" CellPadding="4" CssClass="table table-striped table-bordered table-hover  tablenowrap dataTable" ForeColor="#333333">
                                 
                                            <AlternatingRowStyle BackColor="White" />

                                        </asp:GridView>

                                    </div>
                                </div>
                                <div class="col-sm-12 mt-2">
                                    <div class="row">
                                        <div class="col-sm-9">
                                            <div class="row">
                                               
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Total</label>
                                                    <asp:TextBox runat="server" ID="txtTotalClients" ReadOnly="true" CssClass="form-control">

                                                    </asp:TextBox></div>
                                                
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Duplicate</label>
                                                    <asp:TextBox runat="server" ID="txtTotalDuplicateClients" ReadOnly="true" CssClass="form-control"></asp:TextBox></div> 
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Unique</label>
                                                   <asp:TextBox runat="server" ID="txtTotalNotDuplicateClients" ReadOnly="true" CssClass="form-control"></asp:TextBox></div>
                                            </div>
                                        </div>
                                        <div class="col-sm-3 ">
                                            <label class="col-form-label bold">Upload Data</label>
                                    <asp:Button runat="server" ID="btnfileUpload" ValidationGroup="vgImortColdCallingData" OnClick="btnfileUpload_Click" CssClass="btn btn-lg w-100 text-center bg-gradient-success" Text="Upload Data" />

                                        </div>
                                    </div>
                                </div>
                            </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                           

                        </div>
                    </div>
                </div>

            </div>
            <!-- /Page Content -->
             <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg2" runat="server" />

                </div>
            </div>
        </div>
        <!-- /Page Wrapper -->

    </div>


    <!-- /Main Wrapper -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
