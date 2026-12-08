<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="TranferLeadDelMember.aspx.cs" Inherits="CRM.Portals.Clients.TranferLeadDelMember"  %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">


    <style>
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

        <!-- Page Content -->
        <div class="content container-fluid">
<asp:UpdatePanel runat="server" ID="upAssignTo" UpdateMode="Conditional">
                                        <ContentTemplate>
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
                        </span>Transfer Leads From Deleted Team Member</h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="#">Leads</a></li>
                        <li class="breadcrumb-item active">Transfer Leads From Deleted Team Member</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-2 ">


                <asp:LinkButton CssClass="btn btn-outline-success " href="../../Portals/Clients/Clients.aspx" runat="server" ID="btnClientsList"><i class="fa fa-eye"></i> View All Leads</asp:LinkButton>
            </div>
            <!-- /Page Header -->

            <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <h3>Transfer Leads From Deleted Team Member</h3>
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
                                        Select User From Transfer
                                    </label>
                                    <asp:DropDownList CssClass="form-control custom-control" runat="server" ID="ddlAssignTo">
                                    </asp:DropDownList>
                                </div>

                                <div class="col-sm-3 text-center">

                                    <asp:LinkButton runat="server" ID="btnViewAllClient" ValidationGroup="assignGroup" OnClick="btnViewAllClient_Click" CssClass="btn bg-gradient-primary text-center text-white mt-4-5 "><i class="fa fa-user"></i>View Clients</asp:LinkButton>
                                </div>
                            </div>

                            <div class="row" id="rowGridView" runat="server">
                                <div class="col-sm-12">
                                    <asp:UpdateProgress runat="server" ID="UpdateProgress1" AssociatedUpdatePanelID="upAssignTo">
                                        <ProgressTemplate>

                                            <style type="text/css">
                                                .modal {
                                                    position: fixed;
                                                    top: 0;
                                                    left: 0;
                                                    background-color: black;
                                                    z-index: 99;
                                                    opacity: 0.8;
                                                    filter: alpha(opacity=80);
                                                    -moz-opacity: 0.8;
                                                    min-height: 100%;
                                                    width: 100%;
                                                }

                                                .loading {
                                                    font-family: Arial;
                                                    font-size: 10pt;
                                                    border: 5px solid #67CFF5;
                                                    width: 200px;
                                                    height: 100px;
                                                    display: none;
                                                    position: fixed;
                                                    background-color: White;
                                                    z-index: 999;
                                                }
                                            </style>
                                            <div class="loading" align="center">
                                                Loading. Please wait.<br />
                                                <br />
                                                <img src="../../assets/img/Spinning%20arrows.gif" />
                                            </div>

                                        </ProgressTemplate>
                                    </asp:UpdateProgress>
                                    
                                            <div class="form-group row mt-5">
                                                <div class="col-sm-12">
                                                   
                                                     
                                                        <asp:RadioButtonList runat="server" ID="rdoSelectType" OnSelectedIndexChanged="rdoSelectType_SelectedIndexChanged" AutoPostBack="true" CssClass="radio-inline"  RepeatColumns="2" RepeatDirection="Horizontal">
                                                            <asp:ListItem Selected="True" class="radio-inline" Value="1" ><span class="pl-2">Select Manual</span> </asp:ListItem>
                                                            <asp:ListItem Value="2" class="radio-inline"><span class="pl-2"> Select By Count</span></asp:ListItem>
                                                        </asp:RadioButtonList>
                                                    </div>
                                                </div>
                                                <div class="form-group row" id="divGvTransfer" runat="server">
                                                    <div class="col-sm-12">

                                                        <div class="table-responsive">

                                                            <asp:GridView ID="grvColdCallingAssign" runat="server" AutoGenerateColumns="false" CssClass="table table-striped table-bordered table-hover  tablenowrap datatable" ForeColor="#333333">
                                                                <AlternatingRowStyle BackColor="White" />
                                                                <Columns>
                                                                    <asp:TemplateField>
                                                                        <HeaderTemplate>
                                                                            <asp:CheckBox runat="server" ID="CheckBox1" CssClass="checkBox1" OnCheckedChanged="chckchanged" AutoPostBack="true" />
                                                                        </HeaderTemplate>
                                                                        <ItemTemplate>
                                                                            <asp:CheckBox runat="server" ID="CheckBox2" CssClass="checkBox2" OnCheckedChanged="chckchanged2" AutoPostBack="true" />
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Client Name">

                                                                        <ItemTemplate>
                                                                            <asp:HiddenField runat="server" ID="hdnLeadsId" Value='<%#  Eval("ClientId")   %>' />
                                                                            <%#  Eval("DisplayName")   %>
                                                                        </ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Contact No">
                                                                        <ItemTemplate><%#  Eval("ClientContact")   %></ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Email">
                                                                        <ItemTemplate><%#  Eval("ClientMail")   %></ItemTemplate>
                                                                    </asp:TemplateField>
                                                                    <asp:TemplateField HeaderText="Project">
                                                                        <ItemTemplate><%#  Eval("CompanyName")   %></ItemTemplate>
                                                                    </asp:TemplateField>
                                                                </Columns>
                                                            </asp:GridView>

                                                        </div>


                                                    </div>
                                                    <div class="col-sm-12 ">
                                                        <div class="row">
                                                            <div class="col-sm-9">
                                                                <div class="row">

                                                                    <div class="col-sm-2">
                                                                        <label class="col-form-label bold">Total Clients</label>
                                                                        <asp:TextBox runat="server" ID="txtTotalAssignUser" ReadOnly="true" CssClass="form-control">

                                                                        </asp:TextBox>
                                                                    </div>

                                                                    <div class="col-sm-5">

                                                                        <label class="col-form-label">
                                                                            Select User To Transfer
                                                                        </label>
                                                                        <asp:DropDownList CssClass="form-control custom-control" runat="server" ID="ddlUpdateAssignTo">
                                                                        </asp:DropDownList>

                                                                    </div>
                                                                    <div class="col-sm-5">
                                                                          <label class="col-form-label">
                                                                            Remarks
                                                                        </label>
                                                                     <asp:TextBox runat="server" ID="txtRemarks" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>
                                                                    </div>

                                                                </div>
                                                            </div>
                                                            <div class="col-sm-3 ">
                                                                <label class="col-form-label bold">Upload Data</label>
                                                                <asp:LinkButton runat="server" CssClass="btn bg-gradient-primary w-100  text-white " ID="btnAssignClints" OnClick="btnAssignClints_Click"><i class="fa fa-user"></i> Assign Clients</asp:LinkButton>

                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            <div class="row" id="divCountTransfer" runat="server">
                                                 <div class="col-sm-12 ">
                                                        <div class="row">
                                                            <div class="col-sm-12">
                                                                <div class="row">

                                                                    <div class="col-sm-6">
                                                                        <label class="col-form-label bold">Total Clients</label>
                                                                        <asp:TextBox runat="server" ID="txtTotalCount2" ReadOnly="true" CssClass="form-control">

                                                                        </asp:TextBox>
                                                                    </div>

                                                                           <div class="col-sm-6">
                                                                        <label class="col-form-label bold">Select No of Clients</label>
                                                                        <asp:TextBox runat="server" ID="txtSelectNoCount" TextMode="Number"  CssClass="form-control">

                                                                        </asp:TextBox>
                                                                    </div>

                                                                    <div class="col-sm-6">

                                                                        <label class="col-form-label">
                                                                            Select User To Transfer
                                                                        </label>
                                                                        <asp:DropDownList CssClass="form-control custom-control" runat="server" ID="ddlUserToTransfer">
                                                                        </asp:DropDownList>

                                                                    </div>
                                                                    <div class="col-sm-6">
                                                                          <label class="col-form-label">
                                                                            Remarks
                                                                        </label>
                                                                     <asp:TextBox runat="server" ID="txtRemarks2" CssClass="form-control" TextMode="MultiLine"></asp:TextBox>
                                                                    </div>
                                                                       <div class="col-sm-12 float-right mt-3">
                                                                <asp:LinkButton runat="server" CssClass="btn bg-gradient-primary   text-white float-right " ID="lnkBuUpdateAssign" OnClick="btnAssignClints_Click"><i class="fa fa-user"></i> Assign Clients</asp:LinkButton>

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
        </ContentTemplate>
                                    </asp:UpdatePanel>

        </div>
        <!-- /Page Content -->

    </div>
    <!-- /Page Wrapper -->
    <!--modal section starts here-->
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>
    <script>
        window.onload = function () {
            $('.loading').attr('display', 'block');
        }
    </script>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
