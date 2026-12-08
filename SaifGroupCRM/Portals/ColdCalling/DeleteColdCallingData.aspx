<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="DeleteColdCallingData.aspx.cs" Inherits="CRM.Portals.ColdCalling.DeleteColdCallingData" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">


    <style>
        .mt-4-5 {
    margin-top: 2.5rem!important;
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
                        </span>Detele Bulk Cold Calling </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="#">Cold Calling</a></li>
                        <li class="breadcrumb-item active">Delete Cold Calling </li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
                          <div class="page-header pt-3 mb-0 ">
                 <div class="row">
                                <div class="col-sm-12">
                                    <div class="row">
                                         <div class="col-sm-12 mb-3">
                                                 <div class="dropdown smallDevicesShowOnly">
									<a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"> <i class="fa fa-tasks"> </i> Actions</a>
									<div class="dropdown-menu" style="">
									<asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/ImportDataBulk.aspx" runat="server" ID="lnkImportColdCalling"><i class="fa fa-file-alt"></i> Import Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100 " href="../../Portals/ColdCalling/ColdCallingData.aspx" runat="server" ID="lnkColdColdCallingData"><i class="fa fa-database"></i> View All Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/AssignColdCallingData.aspx" runat="server" ID="lnkAssignColdCalling"><i class="fa fa-add"></i> Assign Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-light text-left w-100" href="../../Portals/ColdCalling/RemoveAssignColdCalling.aspx" runat="server" ID="lnkRemoveColdCalling"><i class="fa fa-remove"></i> Remove Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-primary text-white text-left w-100" href="../../Portals/ColdCalling/DeleteColdCallingData.aspx" runat="server" ID="lnkDeleteColdCalling"><i class="fa fa-trash-can-arrow-up"></i> Delete Data</asp:LinkButton>
	</div>
								</div>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/ImportDataBulk.aspx" runat="server" ID="btnImportColdCalling"><i class="fa fa-file-alt"></i> Import Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/ColdCallingData.aspx" runat="server" ID="btnColdColdCallingData"><i class="fa fa-database"></i> View All Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/AssignColdCallingData.aspx" runat="server" ID="btnAssignColdCalling"><i class="fa fa-add"></i> Assign Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/ColdCalling/RemoveAssignColdCalling.aspx" runat="server" ID="btnRemoveColdCalling"><i class="fa fa-remove"></i> Remove Data</asp:LinkButton>
                                    <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/ColdCalling/DeleteColdCallingData.aspx" runat="server" ID="btnDeleteColdCalling"><i class="fa fa-trash-can-arrow-up"></i> Delete Data</asp:LinkButton>

                                        </div>
                                    </div>
                                  
                                </div>
                            </div>
            </div>
            <!-- /Page Header -->

            <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h3>Delete Cold Calling Data</h3>
                            <hr />
                            <div class="row">
                               <div class="col-sm-12">
                                  <asp:ValidationSummary class="alert alert-danger" runat="server" ValidationGroup="assignGroup" ID="ValidationSummary1" DisplayMode="BulletList"
                                        HeaderText="You must enter a value in the following fields:"
                                        Font-Names="verdana"
                                        Font-Size="12" />
                               </div>
                             
                                 <div class="col-sm-4">
                                     <label class="col-form-label">
                                    Select Project
                                </label>
                                    <asp:DropDownList  CssClass="form-control custom-control" runat="server" ID="ddlProjectId">
                                        
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-4">
                                     <label class="col-form-label">
                                    Detail
                                </label>
                                  
                                    <asp:TextBox   CssClass="form-control" AutoCompleteType="Disabled" runat="server" ID="txtDetail" placeholder="Enter detail for search"></asp:TextBox>
                            
                                </div>
                                <div class="col-sm-4 text-center">
                                    
                                    <asp:LinkButton runat="server" ID="btnViewAllClient" ValidationGroup="assignGroup" OnClick="btnViewAllClient_Click" CssClass="btn bg-gradient-primary text-center text-white mt-4-5 " ><i class="fa fa-user"></i>View Clients</asp:LinkButton>
                                </div>
                            </div>

                            <div class="row mt-3" id="rowGridView" runat="server">
                                <div class="col-sm-12">
                                  
                                  <asp:UpdatePanel runat="server" ID="upAssignTo">
                                        <ContentTemplate>
                                              <div class="form-group row">
                                <div class="col-sm-12">
                                  
                                               <div class="table-responsive">

                                        <asp:GridView ID="grvColdCallingAssign"  runat="server" AutoGenerateColumns="false" OnRowDataBound="grvColdCallingAssign_RowDataBound"  CssClass="table table-striped table-bordered table-hover  tablenowrap datatable" ForeColor="#333333">
                                            <AlternatingRowStyle BackColor="White" />
                                            <Columns>
                                                <asp:TemplateField >
                                                    <HeaderTemplate>
                                                        <asp:CheckBox runat="server" ID="CheckBox1" CssClass="checkBox1"  OnCheckedChanged="chckchanged" AutoPostBack="true" />
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox runat="server" ID="CheckBox2" CssClass="checkBox2" OnCheckedChanged="chckchanged2" AutoPostBack="true" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Client Name">
                                                    
                                                    <ItemTemplate>
                                                        <asp:HiddenField runat="server" ID="hdnColdCallingId" value='<%#  Eval("ColdCallingId")   %>'/>
                                                        <%#  Eval("Name")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Contact No">
                                                    <ItemTemplate><%#  Eval("ContactNumber")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Email">
                                                    <ItemTemplate><%#  Eval("Email")   %></ItemTemplate>
                                                </asp:TemplateField> 
                                                <asp:TemplateField HeaderText="Project">
                                                    <ItemTemplate><%#  Eval("CompanyName")   %></ItemTemplate>
                                                </asp:TemplateField> 
                                                <asp:TemplateField HeaderText="Remarks">
                                                    <ItemTemplate><%#  Eval("Remarks")   %></ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>

                                    </div>
                                    
                                 
                                </div>
                                <div class="col-sm-12 ">
                                         <div class="row">
                          
                                        <div class="col-sm-12 float-right ">
                                    <asp:LinkButton runat="server"  CssClass="btn bg-danger   text-white float-right" ID="btnAssignClints" OnClick="btnAssignClints_Click" ><i class="fa fa-trash-can-arrow-up"></i> Delete Clients</asp:LinkButton>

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
                </div>
            </div>

        </div>
        <!-- /Page Content -->

    </div>
    <!-- /Page Wrapper -->
    <!--modal section starts here-->
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>
   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
