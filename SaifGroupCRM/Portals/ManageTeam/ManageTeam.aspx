<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="ManageTeam.aspx.cs" Inherits="CRM.Portals.ManageTeam.ManageTeam" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>



<asp:Content ID="Content4" ContentPlaceHolderID="head" runat="server">
    <title>Team</title>

    <style>
        .biNew {
            margin-left: 5px;
            margin-top: 14px;
        }
        .form-check {
  position: relative;
  display: block;
  margin-top: 10px;
  margin-bottom: 10px;
  padding-left: 0;
}
        .form-check .form-check-label input {
  position: absolute;
  top: 0;
  left: 0;
  margin-left: 0;
  margin-top: 0;
  z-index: 1;
  cursor: pointer;
  opacity: 0;
 
}
        .form-check .form-check-label {
  min-height: 18px;
  display: block;
  margin-left: 1.75rem;
  font-size: 0.875rem;
  line-height: 1.5;
}
    </style>
</asp:Content>
<asp:Content ID="Content5" ContentPlaceHolderID="Content2" runat="server">
   
    <!-- Page Content -->
    <!-- Datatable CSS -->
    <div class="page-wrapper">
        <div class="content container-fluid">
            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>

            <div class="crms-title row bg-white">
                <div class="col ">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-smartphone"></i>
                        </span>TEAM</h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Team</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <div class="col-sm-9 w-50" runat="server" id="divBtnAssignment">
                        <div class="dropdown smallDevicesShowOnly">
									<a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"> <i class="fa fa-tasks"> </i> Actions</a>
									<div class="dropdown-menu" style="">
									<asp:LinkButton CssClass="btn btn-primary text-white w-100 text-left" href="../../Portals/ManageTeam/ManageTeam.aspx" runat="server" ID="LinkButton1"><i class="fa fa-eye"></i> View Team</asp:LinkButton>
                        <asp:LinkButton CssClass="btn btn-light w-100 text-left" href="../../Portals/Configurations/AssignedTo.aspx" runat="server" ID="LinkButton2"><i class="fas fa-chalkboard-teacher"></i> Assign to Team Manager</asp:LinkButton>
                        <asp:LinkButton CssClass="btn btn-light w-100 text-left" href="../../Portals/Configurations/AssignedToHoD.aspx" runat="server" ID="LinkButton3"><i class="fas fa-users-cog"></i> Assign to HOD</asp:LinkButton>
				</div>
								</div>
                        <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/ManageTeam/ManageTeam.aspx" runat="server" ID="btnTeamList"><i class="fa fa-eye"></i> View Team</asp:LinkButton>
                        <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Configurations/AssignedTo.aspx" runat="server" ID="btnAssignTeamMember"><i class="fas fa-chalkboard-teacher"></i> Assign to Team Manager</asp:LinkButton>
                        <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Configurations/AssignedToHoD.aspx" runat="server" ID="btnAssignToHOD"><i class="fas fa-users-cog"></i> Assign to HOD</asp:LinkButton>

                    </div>
                    <div class="col-sm-3 text-right w-50">
                        <ul class="list-inline-item pl-0">
                         
                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" style="font-size:10px !important" data-toggle="modal" id="btnAddTeamMember" runat="server" data-target="#add_ManageTeam">New Team</a>
                            </li>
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

                                <asp:Repeater ID="RepeaterManageTeam" OnItemCommand="RepeaterManageTeam_ItemCommand" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>
                                            <thead>
                                                <tr>

                                                    <th>Name</th>

                                                    <th>Email</th>
                                                    <th>Phone Number</th>

                                                    <th>Role Name</th>
                                                    <%--<th>Assigned To</th>--%>
                                                    <th class="text-right" id="thActionData" visible='<%# Request.Cookies["userInfo"]["RoleId"].Equals("1") || Request.Cookies["userInfo"]["RoleId"].Equals("4")%>' runat="server">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>

                                            <td>
                                                <span class="person-circle-a person-circle"><%# Eval("FirstName").ToString().Substring(0,1) %><%# Eval("LastName").ToString().Substring(0,1)  %> </span>
                                                <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                            </td>
                                            <%--<td><%# DataBinder.Eval(Container.DataItem,"LastName") %></td>--%>

                                            <td><%# Eval("Email") %> </td>
                                            <td><%# Eval("PhoneNo") %> </td>

                                            <td><%# Eval("RoleName") %></td>
                                            <td class="text-center" id="tdLinkButton" runat="server" visible='<%# Request.Cookies["userInfo"]["RoleId"].Equals("1") || Request.Cookies["userInfo"]["RoleId"].Equals("4")%>'>
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="editmanageteam" CommandArgument='<%# Eval("TeamId") %>' Text="Edit This Manageteam">Edit This TeamManager</asp:LinkButton>
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="deletemanageteam" CommandArgument='<%# Eval("TeamId") %>'>Delete This Manageteam</asp:LinkButton>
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
            <!-- /Content End -->

        </div>
        <!-- /Page Content -->

    </div>
    <!--modal section starts here-->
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
    <div class="modal right fade" id="Update_ManageTeam" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update Manage Team</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                        <ContentTemplate>
                            <div class="row">
                                <div class="col-sm-12">
                                    <uc:msg runat="server" ID="uc_msgUpdate" />
                                </div>
                            </div>

                            <div class="row ">
                                <div class="col-sm-12 ">


                                    <asp:ValidationSummary ID="vsManageTeamUpdate" runat="server" ValidationGroup="vgUpdateManageTeam" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>

                            <div class="row">
                                <asp:HiddenField runat="server" ID="hdnTeamId" />
                                <div class="col-md-12">
                                    <h4>ManageTeam Name</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">First Name<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="First name" ID="txtUpdateFirstName" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdateFirstName" runat="server" ControlToValidate="txtUpdateFirstName" ErrorMessage="First Name Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>

                                        <div class="col-sm-6">
                                            <label class="col-form-label">Last Name<span class="text-danger">*</span></label>
                                            <asp:TextBox type="text" class="form-control" placeholder="Last name" ID="txtUpdateLastName" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdateLastName" runat="server" ControlToValidate="txtUpdateLastName" ErrorMessage="Last Name Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Designation</label>
                                            <asp:TextBox runat="server" ID="txtUpdateDesignation" type="text" class="form-control" name="title" placeholder="title"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdateDesignation" runat="server" ControlToValidate="txtUpdateDesignation" ErrorMessage="Designation Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Contact Details</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Email</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtUpdateEmail" placeholder="Email" runat="server"></asp:TextBox>

                                            <asp:RequiredFieldValidator ID="rfvUpdateEmail" runat="server" ControlToValidate="txtUpdateEmail"
                                                ErrorMessage="Email Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>

                                            <asp:RegularExpressionValidator ID="rgeUpdateEmail" runat="server" ControlToValidate="txtUpdateEmail"
                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                CssClass="error" ErrorMessage="Please insert a valid email address. " ToolTip="Email is Enter Wrong."
                                                ValidationGroup="vgUpdateManageTeam" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>
                                        </div>

                                    </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Phone Number</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtUpdatePhoneNo" placeholder="Number" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdatePhoneNo" runat="server" ControlToValidate="txtUpdatePhoneNo" ErrorMessage="Phone No Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">WhatsApp Number</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtUpdateWhatsAppNo" placeholder="Number" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdateWhatsAppNo" runat="server" ControlToValidate="txtUpdateWhatsAppNo" ErrorMessage="Whatsapp No Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Company Name</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-12">
                                            <label class="col-form-label">Company Name</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtUpdateCompanyName" placeholder="Company Name" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvUpdateCompanyName" runat="server" ControlToValidate="txtUpdateCompanyName" ErrorMessage="Company Name Required." Display="Dynamic" ValidationGroup="vgUpdateManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Role Assignment</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Role Name</label>
                                            <asp:DropDownList CssClass="form-control" ID="ddlupdateRoleId" runat="server" SelectionMode="Multiple">
                                            </asp:DropDownList>
                                        </div>
                                          <div class="col-sm-6 mt-5">
                                               <asp:CheckBox runat="server"  ID="chkUpdateIsSuperUser" />
                                 <label class="col-form-label">Is Super User</label>
                                         
        
                                        </div>
                                    </div>

                                    <div class="text-center py-3">
                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdateManageTeam" runat="server" Text="Update" OnClick="btnUpdateManageTeam_Click" ValidationGroup="vgUpdateManageTeam"></asp:Button>&nbsp;&nbsp;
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
    <div class="modal right fade" id="add_ManageTeam" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add Team Member</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>
                            <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="Uc_Msg2" runat="server" />
                                </div>
                            </div>
                            <div class="row ">
                                <div class="col-sm-12 ">


                                    <asp:ValidationSummary ID="vsAddManageTeam" runat="server" ValidationGroup="vgAddManageTeam" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>


                            <div class="row">
                                <div class="col-md-12">

                                    <h4>Manage team Name</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">First Name<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="First name" ID="txtFirstName" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="First Name Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Last Name<span class="text-danger">*</span></label>
                                            <asp:TextBox type="text" class="form-control" placeholder="Last name" ID="txtLastName" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Last Name Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Designation</label>
                                            <asp:TextBox runat="server" ID="txtDesignation" type="text" class="form-control" name="title" placeholder="title"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvDesignation" runat="server" ControlToValidate="txtDesignation" ErrorMessage="Designation Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Contact Details</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Email</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtEmail" placeholder="Email" runat="server"></asp:TextBox>

                                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                                                ErrorMessage="Email Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>

                                            <asp:RegularExpressionValidator ID="rgeAddEmail" runat="server" ControlToValidate="txtEmail"
                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                CssClass="error" ErrorMessage="Email is enter wrong ." ToolTip="Email is Enter Wrong."
                                                ValidationGroup="vgAddManageTeam" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>

                                        </div>

                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Phone Number</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtPhoneNo" placeholder="Number" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvPhoneNo" runat="server" ControlToValidate="txtPhoneNo" ErrorMessage="Phone No Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">WhatsApp Number</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtWhatsAppNo" placeholder="Number" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvWhatsappNo" runat="server" ControlToValidate="txtWhatsAppNo" ErrorMessage="Whatsapp No Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Company Name</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-12">
                                            <label class="col-form-label">Company Name</label>
                                            <asp:TextBox type="text" class="form-control" ID="txtCompanyName" placeholder="Company Name" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvCompanyName" runat="server" ControlToValidate="txtCompanyName" ErrorMessage="CompanyName Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>

                                    <h4>Role Assignment</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Role Name</label>

                                            <asp:DropDownList ID="ddlRoleId" runat="server" CssClass="form-control">
                                            </asp:DropDownList>
                                        </div>
                                        <div class="col-sm-6 mt-5">
                                               <asp:CheckBox runat="server"  ID="chkIsSuperUser" />
                                 <label class="col-form-label">Is Super User</label>
                                         
        
                                        </div>
                                    </div>

                                    <h4>Security</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Password</label>

                                            <div class="form-group">

                                                <div class="input-group" id="show_hide_password1">
                                                    <asp:TextBox class="form-control txtpasswordField" ID="TxtPassword" TextMode="Password" placeholder="Password" runat="server" />
                                                    <div class="input-group-addon">

                                                        <i class="fa fa-eye-slash biNew" id="togglePassword1"></i>
                                                    </div>
                                                    <asp:RequiredFieldValidator ID="rfvTxtPassword" runat="server" ControlToValidate="TxtPassword" ErrorMessage="Password Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>

                                                    <asp:RegularExpressionValidator ID="Regex2" runat="server" ControlToValidate="TxtPassword" ValidationGroup="vgAddManageTeam"
                                                        ValidationExpression="^.*(?=.{8,})(?=.*[a-z])(?=.*\d)(?=.*[A-Z])(?=(.*(\W|_)){1,}).*$"
                                                        ErrorMessage="Minimum 8 characters atleast 1 Alphabet, 1 Number and 1 Special Character, Must contain atLeast 1 upper Case and 1 lower Character," ForeColor="Red" />


                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">confirm Password</label>
                                            <div class="form-group">

                                                <div class="input-group" id="show_hide_password">
                                                    <input type="password" class="form-control txtConfirmPassword" id="TxtConfirmPassword" placeholder="Confirm Password" runat="server" />
                                                    <div class="input-group-addon">

                                                        <i class="fa fa-eye-slash biNew" id="togglePassword"></i>
                                                    </div>
                                                    <asp:RequiredFieldValidator ID="RFVConfirmPassword" runat="server" ControlToValidate="TxtConfirmPassword" ErrorMessage="Confirm Password Required." Display="Dynamic" ValidationGroup="vgAddManageTeam">&nbsp;</asp:RequiredFieldValidator>
                                                    <asp:CompareValidator CssClass="error" runat="server" ValidationGroup="vgAddManageTeam" ControlToCompare="TxtPassword" ControlToValidate="TxtConfirmPassword"
                                                        ForeColor="Red" ErrorMessage="Your passwords do not match up!" Display="Dynamic" ToolTip="Password does not match">*</asp:CompareValidator>


                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="text-center py-3">
                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" runat="server" Text="Save" OnClick="BtnSave_Click" ValidationGroup="vgAddManageTeam"></asp:Button>&nbsp;&nbsp;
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


    <!--system users Modal -->
    <div class="modal right fade" id="system-user" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    <div class="row w-100">
                        <div class="col-md-7 account d-flex">
                            <div class="company_img">
                                <img src="assets/img/system-user.png" alt="User" class="user-image" class="img-fluid" />
                            </div>
                            <div>
                                <p class="mb-0">System User</p>
                                <span class="modal-title">John Doe</span>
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
                                        <a class="dropdown-item" href="#">Edit This Contact</a>
                                        <a class="dropdown-item" href="#">Change Contact Image</a>
                                        <a class="dropdown-item" href="#">Delete This Contact</a>
                                        <a class="dropdown-item" href="#">Clone This Contact</a>
                                        <a class="dropdown-item" href="#">Change Record Owner</a>
                                        <a class="dropdown-item" href="#">Generate Merge Document</a>
                                        <a class="dropdown-item" href="#">Change Contact To CRM</a>
                                        <a class="dropdown-item" href="#">Print This Contact</a>
                                        <a class="dropdown-item" href="#">Email This Contact</a>
                                        <a class="dropdown-item" href="#">Add New Task For Contact</a>
                                        <a class="dropdown-item" href="#">Add New Event For Contact</a>
                                        <a class="dropdown-item" href="#">Add Activity Set To Contact</a>
                                        <a class="dropdown-item" href="#">Add New Deal For Contact</a>
                                        <a class="dropdown-item" href="#">Add New Project For Contact</a>
                                    </div>
                                </li>

                            </ul>

                        </div>
                    </div>

                </div>

                <div class="card due-dates">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <span>Title</span>
                                <p>Phone call</p>
                            </div>
                            <div class="col">
                                <span>Companies</span>
                                <p>Claimpett corp</p>
                            </div>
                            <div class="col">
                                <span>Phone</span>
                                <p>9876764875</p>
                            </div>
                            <div class="col">
                                <span>Email</span>
                                <p>johndoe@gmail.com</p>
                            </div>
                            <div class="col">
                                <span>Contact owner</span>
                                <p>John Doe</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="modal-body">
                    <div class="task-infos">
                        <ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified">
                            <li class="nav-item"><a class="nav-link active" href="#task-details" data-toggle="tab">Details</a></li>
                            <li class="nav-item"><a class="nav-link" href="#task-related" data-toggle="tab">Related</a></li>
                            <li class="nav-item"><a class="nav-link" href="#task-activity" data-toggle="tab">Activity</a></li>
                        </ul>
                        <div class="tab-content">
                            <div class="tab-pane show active" id="task-details">
                                <div class="crms-tasks">
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Name & Occupation</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Record ID</td>
                                                            <td class="border-0">124192692</td>
                                                        </tr>
                                                        <tr>
                                                            <td class="border-0">Name</td>
                                                            <td class="border-0">John Doe</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Company</td>
                                                            <td>Umbrella</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Title</td>
                                                            <td>Lorem ipsum</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Contact Details</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Email</td>
                                                            <td class="border-0">johndoe@gmail.com</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Email Opted out</td>
                                                            <td>
                                                                <div class="form-check m-0 pl-0">
                                                                    <label class="form-check-label">
                                                                        <input class="checkbox" type="checkbox">
                                                                        <i class="input-helper"></i><i class="input-helper"></i><i class="input-helper"></i>
                                                                    </label>
                                                                </div>
                                                            </td>
                                                        </tr>
                                                        <tr>
                                                            <td>Phone</td>
                                                            <td>9866667775</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Home Phone</td>
                                                            <td>0422-656565</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Mobile Phone</td>
                                                            <td>9887876556</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Other Phone</td>
                                                            <td>9786778678</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Assistant Phone</td>
                                                            <td>9877667676</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Assistant Name</td>
                                                            <td>David</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Fax</td>
                                                            <td>1234</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Linkedin</td>
                                                            <td>Lorem Ipsum</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Facebook</td>
                                                            <td>Lorem ipsum</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Twitter</td>
                                                            <td>David_1</td>
                                                        </tr>

                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Address Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Mailling Address</td>
                                                            <td class="border-0">USA</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Other Address</td>
                                                            <td>New York</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Dates To Remember</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Dates to Remember</td>
                                                            <td class="border-0">09/03/2020</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Birth</td>
                                                            <td>04/08/2000</td>
                                                        </tr>

                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Additional Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Date of Next Activity</td>
                                                            <td class="border-0">04/08/2000</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Last Activity</td>
                                                            <td>04/05/2010</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Contact Owner</td>
                                                            <td>John Doe</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Contact Created</td>
                                                            <td>Jun 20, 2020</td>
                                                        </tr>

                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Description Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Description</td>
                                                            <td class="border-0">Lorem Ipsum</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Tag List</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Tag List</td>
                                                            <td class="border-0">Lorem Ipsum</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="tab-pane task-related" id="task-related">
                                <div class="row pt-2">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Companies</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Deals</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Projects</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row pt-3">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Contacts</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Notes</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Files</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="crms-tasks  p-2">
                                        <div class="tasks__item crms-task-item active">
                                            <div class="accordion-header js-accordion-header">Companies</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Company Name</th>
                                                                    <th>Phone</th>
                                                                    <th>Billing Country</th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td>
                                                                        <a href="#" class="avatar">
                                                                            <img alt="" src="assets/img/c-logo2.png"></a>
                                                                        <a href="#" data-toggle="modal" data-target="#company-details">Clampett Oil and Gas Corp.</a>
                                                                    </td>
                                                                    <td>8754554531</td>
                                                                    <td>United States</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>
                                                                    <td>
                                                                        <a href="#" class="avatar">
                                                                            <img alt="" src="assets/img/c-logo.png"></a>
                                                                        <a href="#" data-toggle="modal" data-target="#company-details">Acme Corporation</a>
                                                                    </td>
                                                                    <td>8754554531</td>
                                                                    <td>United States</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Deals</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Deal Name</th>
                                                                    <th>Company</th>
                                                                    <th>User Responsible</th>
                                                                    <th>Deal Value</th>
                                                                    <th></th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>

                                                                    <td>Bensolet
                                                                    </td>
                                                                    <td>Globex</td>
                                                                    <td>John Doe</td>
                                                                    <td>USD $‎180</td>
                                                                    <td><i class="fa fa-star" aria-hidden="true"></i></td>

                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>

                                                                    <td>Ansanio tech
                                                                    </td>
                                                                    <td>Lecto</td>
                                                                    <td>John Smith</td>
                                                                    <td>USD $‎180</td>
                                                                    <td><i class="fa fa-star" aria-hidden="true"></i></td>

                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Projects</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Project Name</th>
                                                                    <th>Status</th>
                                                                    <th>User Responsible</th>
                                                                    <th>Date Created</th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>
                                                                    <td>Wilmer Deluna
                                                                    </td>
                                                                    <td>Completed</td>
                                                                    <td>Williams</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Contacts </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Name</th>
                                                                    <th>Title</th>
                                                                    <th>phone</th>
                                                                    <th>Email</th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>

                                                                    <td>Wilmer Deluna
                                                                    </td>
                                                                    <td>Call Enquiry</td>
                                                                    <td>987675656</td>
                                                                    <td>william@gmail.com</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>

                                                                    <td>John Doe
                                                                    </td>
                                                                    <td>Enquiry</td>
                                                                    <td>987675656</td>
                                                                    <td>john@gmail.com</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Notes </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Name</th>
                                                                    <th>Size</th>
                                                                    <th>Category</th>
                                                                    <th>Date Added</th>
                                                                    <th>Added by</th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>

                                                                    <td>Document
                                                                    </td>
                                                                    <td>50KB</td>
                                                                    <td>Phone call</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>John Doe</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>

                                                                    <td>Finance
                                                                    </td>
                                                                    <td>100KB</td>
                                                                    <td>Enquiry</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>Smith</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Files </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
                                                        <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                                            <thead>
                                                                <tr>
                                                                    <th>Name</th>
                                                                    <th>Size</th>
                                                                    <th>Category</th>
                                                                    <th>Date Added</th>
                                                                    <th>Added by</th>
                                                                    <th class="text-right">Actions</th>
                                                                </tr>
                                                            </thead>
                                                            <tbody>
                                                                <tr>

                                                                    <td>Document
                                                                    </td>
                                                                    <td>50KB</td>
                                                                    <td>Phone Call</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>John Doe</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>

                                                                    <td>Finance
                                                                    </td>
                                                                    <td>100KB</td>
                                                                    <td>Enquiry</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>Smith</td>
                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Edit Link</a>
                                                                                <a class="dropdown-item" href="#">Delete Link</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="tab-pane" id="task-activity">
                                <div class="row pt-2">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Total Activities</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Last Activity</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>

                                </div>

                                <div class="row">
                                    <div class="crms-tasks  p-2">
                                        <div class="tasks__item crms-task-item active">
                                            <div class="accordion-header js-accordion-header">Upcoming Activity </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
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
                                                            <tbody>
                                                                <tr>

                                                                    <td>Meeting
                                                                    </td>
                                                                    <td>Call Enquiry</td>
                                                                    <td>John Doe</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>
                                                                        <label class="container-checkbox">
                                                                            <input type="checkbox" checked>
                                                                            <span class="checkmark"></span>
                                                                        </label>
                                                                    </td>

                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Add New Task</a>
                                                                                <a class="dropdown-item" href="#">Add New Event</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                                <tr>

                                                                    <td>Meeting
                                                                    </td>
                                                                    <td>Phone Enquiry</td>
                                                                    <td>David</td>
                                                                    <td>13-Jul-20 11:37 PM</td>

                                                                    <td>
                                                                        <label class="container-checkbox">
                                                                            <input type="checkbox" checked>
                                                                            <span class="checkmark"></span>
                                                                        </label>
                                                                    </td>

                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Add New Task</a>
                                                                                <a class="dropdown-item" href="#">Add New Event</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>
                                                            </tbody>
                                                        </table>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Past Activity </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                    <div class="table-responsive">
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
                                                            <tbody>
                                                                <tr>

                                                                    <td>Meeting
                                                                    </td>
                                                                    <td>Call Enquiry</td>
                                                                    <td>John Doe</td>
                                                                    <td>13-Jul-20 11:37 PM</td>
                                                                    <td>
                                                                        <label class="container-checkbox">
                                                                            <input type="checkbox" checked>
                                                                            <span class="checkmark"></span>
                                                                        </label>
                                                                    </td>

                                                                    <td class="text-center">
                                                                        <div class="dropdown dropdown-action">
                                                                            <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                                            <div class="dropdown-menu dropdown-menu-right">
                                                                                <a class="dropdown-item" href="#">Add New Task</a>
                                                                                <a class="dropdown-item" href="#">Add New Event</a>

                                                                            </div>
                                                                        </div>
                                                                    </td>
                                                                </tr>

                                                            </tbody>
                                                        </table>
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

    <!--system users Modal -->
    <div class="modal right fade" id="company-details" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    <div class="row w-100">
                        <div class="col-md-7 account">
                            <p class="User-name">Company</p>
                            <span>
                                <img src="assets/img/c-logo.png" alt="User" class="user-image" /></span>
                            <span class="modal-title">Clampett Oil and Gas Corp.</span>&nbsp;
                    <span class="rating-star"><i class="fa fa-star" aria-hidden="true"></i></span>&nbsp;
                    <span class="lock"><i class="fa fa-lock" aria-hidden="true"></i></span>
                        </div>
                        <div class="col-md-5 text-right">
                            <ul class="list-unstyled list-style-none">
                                <li class="dropdown list-inline-item">
                                    <br />
                                    <a class="dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">Actions </a>
                                    <div class="dropdown-menu">
                                        <a class="dropdown-item" href="#">Edit This Company</a>
                                        <a class="dropdown-item" href="#">Change Organization Image</a>
                                        <a class="dropdown-item" href="#">Delete This Organization</a>
                                        <a class="dropdown-item" href="#">Change Record Owner</a>
                                        <a class="dropdown-item" href="#">Generate Merge Document</a>
                                        <a class="dropdown-item" href="#">Print This Organization</a>
                                        <a class="dropdown-item" href="#">Add New Task For Organization</a>
                                        <a class="dropdown-item" href="#">Add New Event For Organization</a>
                                        <a class="dropdown-item" href="#">Add Activity Set To Organization</a>
                                        <a class="dropdown-item" href="#">Add New Contact For Organization</a>
                                        <a class="dropdown-item" href="#">Add New Opportunity For Organization</a>
                                        <a class="dropdown-item" href="#">Add New Opportunity For Organization</a>
                                        <a class="dropdown-item" href="#">Add New Project For Organization</a>
                                    </div>
                                </li>

                            </ul>

                        </div>
                    </div>

                </div>

                <div class="card shadow p-2 due-dates">
                    <div class="row m-0">
                        <div class="col">
                            <span>Title</span>
                            <p></p>
                        </div>
                        <div class="col">
                            <span>Companies</span>
                            <p></p>
                        </div>
                        <div class="col">
                            <span>Phone</span>
                            <p>9876764875</p>
                        </div>
                        <div class="col">
                            <span>Email</span>
                            <p>johndoe@gmail.com</p>
                        </div>
                        <div class="col">
                            <span>Contact owner</span>
                            <p>John Doe</p>
                        </div>
                    </div>
                </div>

                <div class="modal-body">
                    <div class="task-infos">
                        <ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified">
                            <li class="nav-item"><a class="nav-link active" href="#company-task-details" data-toggle="tab">Details</a></li>
                            <li class="nav-item"><a class="nav-link" href="#company-task-related" data-toggle="tab">Related</a></li>
                            <li class="nav-item"><a class="nav-link" href="#company-task-activity" data-toggle="tab">Activity</a></li>

                            <li class="nav-item"><a class="nav-link" href="#company-task-news" data-toggle="tab">News</a></li>
                        </ul>
                        <div class="tab-content">
                            <div class="tab-pane show active" id="company-task-details">
                                <div class="crms-tasks">
                                    <div class="tasks__item crms-task-item active">
                                        <div class="accordion-header js-accordion-header">Organization Name</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Record ID</td>
                                                            <td class="border-0">124192692</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Organization Name</td>
                                                            <td>Clampett Oil and Gas Corp.</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item">
                                        <div class="accordion-header js-accordion-header">Organization Contact Details</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Phone</td>
                                                            <td class="border-0">(626) 847-1294</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Fax</td>
                                                            <td>1234</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Website</td>
                                                            <td>google.com</td>
                                                        </tr>
                                                        <tr>
                                                            <td>LinkedIn</td>
                                                            <td>lorem ipsum</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Facebook</td>
                                                            <td>Lorem ipsum</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Twitter</td>
                                                            <td>Not Started</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Email Domains</td>
                                                            <td>abc@gmail.com</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item">
                                        <div class="accordion-header js-accordion-header">Address Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Billing Address</td>
                                                            <td class="border-0">1000 Escalon Street, Palo Alto, CA, 94020, United States map</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Shipping Addres</td>
                                                            <td></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                    <div class="tasks__item crms-task-item">
                                        <div class="accordion-header js-accordion-header">Additional Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td>Dates to remember</td>
                                                            <td>08/01/2011</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Organization Created</td>
                                                            <td>03-Jun-20 1:14 AM</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Next Activity </td>
                                                            <td>10/01/2017</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Last Activity </td>
                                                            <td>08/06/2017</td>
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
                                                            <td>Lorem ipsum </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tasks__item crms-task-item">
                                        <div class="accordion-header js-accordion-header">Tag Information</div>
                                        <div class="accordion-body js-accordion-body">
                                            <div class="accordion-body__contents">
                                                <table class="table">
                                                    <tbody>
                                                        <tr>
                                                            <td class="border-0">Tag List</td>
                                                            <td class="border-0">Lorem Ipsum</td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="tab-pane task-related" id="company-task-related">
                                <div class="row pt-3">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Companies</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Deals</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Projects</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row pt-3 pb-4">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Contacts</h4>
                                                <span></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Notes</h4>
                                                <span></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Files</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="crms-tasks  p-2">
                                        <div class="tasks__item crms-task-item active">
                                            <div class="accordion-header js-accordion-header">Companies </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Deals </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Projects</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Contacts </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Notes</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Files </div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="tab-pane" id="company-task-activity">
                                <div class="row pt-3">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Total Activities</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Emails</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Tasks</h4>
                                                <span>1</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row pt-3 pb-4">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Events</h4>
                                                <span></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Last Activity</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <div class="row">
                                    <div class="crms-tasks  p-2">
                                        <div class="tasks__item crms-task-item active">
                                            <div class="accordion-header js-accordion-header">Upcoming Activity</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tasks__item crms-task-item">
                                            <div class="accordion-header js-accordion-header">Past Activity</div>
                                            <div class="accordion-body js-accordion-body">
                                                <div class="accordion-body__contents">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="tab-pane" id="company-task-news">
                                <div class="row pt-3">
                                    <div class="col-md-12">
                                        <h4>News Items</h4>
                                        <p>Current news items about this Organization are sourced from Google News</p>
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

    <!--theme settings modal-->

    <div class="modal right fade settings" id="settings" role="dialog" aria-modal="true">
        <div class="toggle-close">
            <div class="toggle" data-toggle="modal" data-target="#settings">
                <i class="fa fa-cog fa-w-16 fa-spin fa-2x"></i>
            </div>

        </div>
        <div class="modal-dialog" role="document">
            <div class="modal-content">

                <div class="modal-header p-3">
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                    <h4 class="modal-title" id="myModalLabel2">Settings</h4>
                </div>

                <div class="modal-body pb-3">
                    <div class="scroll">

                        <div>




                            <ul class="list-group">
                                <li class="list-group-item border-0">
                                    <div class="row">
                                        <div class="col">
                                            <h5 class="pb-2">Primary Skin</h5>
                                        </div>
                                        <div class="col text-right">
                                            <a class="reset text-white bg-dark" id="ChangeprimaryDefault">Reset Default</a>
                                        </div>
                                    </div>
                                    <div class="theme-settings-swatches">
                                        <div class="themes">
                                            <div class="themes-body">
                                                <ul id="theme-change" class="theme-colors border-0 list-inline-item list-unstyled mb-0">
                                                    <li class="theme-title">Solid Color</li>
                                                    <li class="list-inline-item"><span class="theme-solid-black bg-black"></span></li>
                                                    <li class="list-inline-item"><span class="theme-solid-pink bg-primary"></span></li>
                                                    <li class="list-inline-item"><span class="theme-solid-orange bg-secondary1"></span></li>
                                                    <li class="list-inline-item"><span class="theme-solid-purple bg-success"></span></li>
                                                    <!-- <li class="list-inline-item"><span class="theme-solid-blue bg-info"></span></li> -->
                                                    <li class="list-inline-item"><span class="theme-solid-green bg-warnings"></span></li>
                                                    <li>
                                                        <br />
                                                    </li>
                                                    <li>
                                                        <hr />
                                                    </li>

                                                    <li class="theme-title">Gradient Color</li>


                                                    <li class="list-inline-item"><span class="theme-orange bg-sunny-morning"></span></li>
                                                    <li class="list-inline-item"><span class="theme-blue bg-tempting-azure"></span></li>
                                                    <li class="list-inline-item"><span class="theme-grey bg-amy-crisp"></span></li>
                                                    <li class="list-inline-item"><span class="theme-lgrey bg-mean-fruit"></span></li>
                                                    <li class="list-inline-item"><span class="theme-dblue bg-malibu-beach"></span></li>
                                                    <li class="list-inline-item"><span class="theme-pink bg-ripe-malin"></span></li>
                                                    <li class="list-inline-item"><span class="theme-purple bg-plum-plate"></span></li>

                                                </ul>
                                            </div>
                                        </div>


                                    </div>
                                </li>
                            </ul>
                        </div>

                        <div>
                            <ul class="list-group">
                                <li class="list-group-item border-0">
                                    <div class="row">
                                        <div class="col">
                                            <h5 class="pb-2">Header Style</h5>
                                        </div>
                                        <div class="col text-right">
                                            <a class="reset text-white bg-dark" id="ChageheaderDefault">Reset Default</a>
                                        </div>
                                    </div>
                                    <div class="theme-settings-swatches">
                                        <div class="themes">
                                            <div class="themes-body">
                                                <ul id="theme-change1" class="theme-colors border-0 list-inline-item list-unstyled mb-0">
                                                    <li class="theme-title">Solid Color</li>
                                                    <li class="list-inline-item"><span class="header-solid-black bg-black"></span></li>
                                                    <li class="list-inline-item"><span class="header-solid-pink bg-primary"></span></li>
                                                    <li class="list-inline-item"><span class="header-solid-orange bg-secondary1"></span></li>
                                                    <li class="list-inline-item"><span class="header-solid-purple bg-success"></span></li>
                                                    <!-- <li class="list-inline-item"><span class="header-solid-blue bg-info"></span></li> -->
                                                    <li class="list-inline-item"><span class="header-solid-green bg-warnings"></span></li>
                                                    <li>
                                                        <br />
                                                    </li>
                                                    <li>
                                                        <hr />
                                                    </li>

                                                    <li class="theme-title">Gradient Color</li>

                                                    <li class="list-inline-item"><span class="header-gradient-color1 bg-sunny-morning"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color2 bg-tempting-azure"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color3 bg-amy-crisp"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color4 bg-mean-fruit"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color5 bg-malibu-beach"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color6 bg-ripe-malin"></span></li>
                                                    <li class="list-inline-item"><span class="header-gradient-color7 bg-plum-plate"></span></li>

                                                </ul>
                                            </div>
                                        </div>

                                    </div>
                                </li>
                            </ul>
                        </div>
                        <div>
                            <ul class="list-group m-0">
                                <li class="list-group-item border-0">
                                    <div class="row">
                                        <div class="col">
                                            <h5 class="pb-2">Apps Sidebar Style</h5>
                                        </div>
                                        <div class="col  text-right">
                                            <a class="reset text-white bg-dark" id="ChagesidebarDefault">Reset Default</a>
                                        </div>
                                    </div>
                                    <div class="theme-settings-swatches">
                                        <div class="themes">
                                            <div class="themes-body">
                                                <ul id="theme-change2" class="theme-colors border-0 list-inline-item list-unstyled">
                                                    <li class="theme-title">Solid Color</li>
                                                    <li class="list-inline-item"><span class="sidebar-solid-black bg-black"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-solid-pink bg-primary"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-solid-orange bg-secondary1"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-solid-purple bg-success"></span></li>
                                                    <!-- <li class="list-inline-item"><span class="sidebar-solid-blue bg-info"></span></li> -->
                                                    <li class="list-inline-item"><span class="sidebar-solid-green bg-warnings"></span></li>
                                                    <li>
                                                        <br />
                                                    </li>
                                                    <li>
                                                        <hr />
                                                    </li>

                                                    <li class="theme-title">Gradient Color</li>

                                                    <li class="list-inline-item"><span class="sidebar-gradient-color1 bg-sunny-morning"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color2 bg-tempting-azure"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color3 bg-amy-crisp"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color4 bg-mean-fruit"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color5 bg-malibu-beach"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color6 bg-ripe-malin"></span></li>
                                                    <li class="list-inline-item"><span class="sidebar-gradient-color7 bg-plum-plate"></span></li>

                                                </ul>
                                            </div>
                                        </div>

                                    </div>
                                </li>
                            </ul>
                            <div class="row Default-font">
                                <div class="col">
                                    <h5 class="pb-2">Font Style</h5>
                                </div>
                                <div class="col text-right">
                                    <a class="reset text-white bg-dark font-Default" onclick="ChangeFontDefault()">Reset Default</a>
                                </div>
                            </div>
                            <ul class="list-inline-item list-unstyled font-family border-0 p-0">

                                <li class="list-inline-item roboto-font" onclick="changeFonts1();">Roboto</li>
                                <li class="list-inline-item poppins-font" onclick="changeFonts2();">Poppins</li>
                                <li class="list-inline-item montserrat-font" onclick="changeFonts3();">Montserrat</li>
                                <li class="list-inline-item inter-font" onclick="changeFonts4();">Inter</li>
                            </ul>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Slimscroll JS -->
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
                    ]
                });


            }
            else {
                $('#example').addClass("datatable");

            }

            $('#example').removeAttr("hidden");



            $('#example').dataTable({
                "order": [],
                // Your other options here...
            });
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


        function openModal() {

            $("#Update_ManageTeam").modal('show');

        }
        function CloseModal() {

            setTimeout(function () {

                $("#add_ManageTeam").modal('hide');
                window.location.reload();
            }, 2000);

        }
        function CloseUpdateModal() {

            setTimeout(function () {

                $("#Update_ManageTeam").modal('hide');
                window.location.href = "/Portals/ManageTeam/ManageTeam.aspx";
            }, 2000);

        }
        const togglePassword = document.querySelector('#togglePassword');
        const password = document.querySelector('.txtConfirmPassword');
        togglePassword.addEventListener('click', function (e) {
            // toggle the type attribute
            const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
            password.setAttribute('type', type);
            // toggle the eye / eye slash icon
            this.classList.toggle('bi-eye');
        });
        const togglePassword1 = document.querySelector('#togglePassword1');
        const password1 = document.querySelector('.txtpasswordField');
        togglePassword1.addEventListener('click', function (e) {
            // toggle the type attribute
            const type = password1.getAttribute('type') === 'password' ? 'text' : 'password';
            password1.setAttribute('type', type);
            // toggle the eye / eye slash icon
            this.classList.toggle('bi-eye');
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
<asp:Content ID="Scripts" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
