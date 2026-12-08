<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="Project.aspx.cs" Inherits="CRM.Portals.Companies.Companies" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0">
    <meta name="description" content="CRMS - Bootstrap Admin Template">
    <meta name="keywords" content="admin, estimates, bootstrap, business, corporate, creative, management, minimal, modern, accounts, invoice, html5, responsive, CRM, Projects">
    <meta name="author" content="Dreamguys - Bootstrap Admin Template">
    <meta name="robots" content="noindex, nofollow">
    <title>Project - CRMS admin template</title> 

   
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
                <div class="col">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-database"></i>
                        </span>Project </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Project</li>
                    </ul>
                </div>
            </div>
            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <%--<div class="col">
								<div class="dropdown">
									<a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"> Recently Viewed</a>
									<div class="dropdown-menu">
										<a class="dropdown-item" href="#">Recently Viewed</a>
				                        <a class="dropdown-item" href="#">Items I'm following</a>
				                        <a class="dropdown-item" href="#">All Companies</a>
				                        <a class="dropdown-item" href="#">Companies added in the last 24 hours</a>
				                        <a class="dropdown-item" href="#">Companies added in the last 7 days</a>
				                        <a class="dropdown-item" href="#">Companies with no notes in the last month</a>
				                        <a class="dropdown-item" href="#">Companies with no notes in the last 7 days</a>
									</div>
								</div>
							</div>--%>
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">
                            <%--<li class="nav-item dropdown list-inline-item add-lists">
					                    <a class="nav-link dropdown-toggle" id="profileDropdown" href="#" data-toggle="dropdown" aria-expanded="false">
					                        <div class="nav-profile-text">
					                          <i class="fa fa-th" aria-hidden="true"></i>
					                        </div>
					                    </a>
					                    <div class="dropdown-menu navbar-dropdown" aria-labelledby="profileDropdown">
					                        <a class="dropdown-item" href="#" data-toggle="modal" data-target="#add-new-list">Add New List View</a>
					                    </div>
					                </li>--%>
                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-task" data-toggle="modal" data-target="#add_company">New Project</a>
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
                            <div class="table-responsive">

                                <asp:Repeater ID="Repeater2" OnItemCommand="Repeater2_ItemCommand" runat="server">
                                    <HeaderTemplate>

                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>
                                            <thead>
                                                <tr>
                                                    
                                                    <th>Project</th>
                                                    <th>Title</th>
                                                    <th>Address</th>


                                                    <th class="text-center">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        
                                            <tr>

                                                <td>
                                                    <asp:LinkButton runat="server" CommandName="companydetails" CommandArgument='<%#Eval("CompanyId") %>'><span class="person-circle-a person-circle"><%# Eval("CompanyName").ToString().Substring(0,1) %></span>

                                                    <%# Eval("CompanyName") %>	
                                                        </asp:LinkButton>
                                                </td>
                                                <td><%# Eval("CompanyTitle") %></td>
                                                
                                               
                                               
                                                <td class="text-wrap"><%# Eval("CompanyAddress") %></td>
                                                <td class="text-center">
                                                    <div class="dropdown dropdown-action">
                                                        <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                        <div class="dropdown-menu dropdown-menu-right">
                                                            
                                                            <%--<a class="dropdown-item" href="ProjectFile.aspx">Files</a>--%>
                                                            <asp:LinkButton class="dropdown-item" runat="server" CommandName="editcompany" CommandArgument='<%#Eval("CompanyId") %>' Text="Edit This Company">Edit This Company</asp:LinkButton>
                                                            <asp:LinkButton class="dropdown-item" runat="server" CommandName="deletecompany" CommandArgument='<%#Eval("CompanyId") %>'>Delete This Company</asp:LinkButton>

                                                        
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
    <!-- /Page Wrapper -->


    <!-- /Main Wrapper -->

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
    <div class="modal right fade" id="update_company" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update Company</h4>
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

                    <div class="row">
                        <div class="col-md-12">
                            <asp:HiddenField ID="hdnCompanyId" runat="server" />
                            <h4>Organization Name</h4>
                            <div class="form-group row">
                                <div class="col-md-12">
                                    <label class="col-form-label">Organization Name <span class="text-danger">*</span></label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyName" class="form-control" placeholder="Organization Name"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Title <span class="text-danger">*</span></label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyTitle" class="form-control" placeholder="Title"></asp:TextBox>
                                </div>
                            </div>
                            <h4>Organization Contact Details</h4>

                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Phone</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyPhone" class="form-control" placeholder="Phone"></asp:TextBox>
                                </div>

                            </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Website</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyWebsite" class="form-control" placeholder="Website"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Linkedin</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyLinkedIn" class="form-control" placeholder="Linkedin"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Facebook</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyFacebook" class="form-control" placeholder="Facebook"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Twitter</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyTwitter" class="form-control" placeholder="Twitter"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Email Domains</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyEmail" class="form-control" placeholder="Email Domains"></asp:TextBox>
                                </div>

                            </div>
                            <h4>Address Information</h4>
                            <div class="form-group row">
                                <div class="col-sm-8">
                                    <label class="col-form-label">Address</label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyAddress" TextMode="MultiLine" Rows="3" class="form-control" placeholder="Address"></asp:TextBox>
                                </div>

                            </div>

                            <h4>Additional Information</h4>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Joining Date</label>
                                    <div class="cal-icon">
                                        <asp:TextBox runat="server" ID="txtUpdateCompanyJoiningDate" ReadOnly="true" CssClass="form-control datetimepicker" Text="" />
                                    </div>
                                </div>
                            </div>

                            <h4>Description Information</h4>
                            <div class="form-group row">
                                <div class="col-sm-12">
                                    <label class="col-form-label">Description </label>
                                    <asp:TextBox runat="server" ID="txtUpdateCompanyDescription" TextMode="MultiLine" Rows="3" class="form-control" placeholder="Description"></asp:TextBox>
                                </div>

                            </div>
                            <div class="text-center py-3">
                                <asp:LinkButton runat="server" class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdate" OnClick="btnUpdate_Click" CausesValidation="false" >Update</asp:LinkButton>
                                <button type="button" class="btn btn-secondary btn-rounded" data-dismiss="modal">Cancel</button>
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
    <div class="modal right fade" id="add_company" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add Project</h4>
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
                                    <asp:ValidationSummary ID="vsAddCompany" runat="server" ValidationGroup="vgAddCompany" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-12">

                                    <h4>Organization Name</h4>
                                    <div class="form-group row">
                                        <div class="col-md-12">
                                            <label class="col-form-label">Organization Name <span class="text-danger">*</span></label>
                                            <asp:TextBox runat="server" ID="txtCompanyName" class="form-control" placeholder="Organization Name"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvCompanyName" runat="server" ControlToValidate="txtCompanyName" ErrorMessage="Organization Name Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Title<span class="text-danger">*</span></label>
                                            <asp:TextBox runat="server" ID="txtCompanyTitle" class="form-control" placeholder="Title"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvCompanyTitle" runat="server" ControlToValidate="txtCompanyTitle" ErrorMessage="Organization Title Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <h4>Organization Contact Details</h4>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Phone</label>
                                            <asp:TextBox runat="server" ID="txtCompanyPhone" class="form-control" placeholder="Phone"></asp:TextBox>
                                            <%--<asp:RequiredFieldValidator ID="rfvCompanyPhone" runat="server" ControlToValidate="txtCompanyPhone" ErrorMessage="Phone No Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>--%>
                                        </div>

                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Website</label>
                                            <asp:TextBox runat="server" ID="txtCompanyWebsite" class="form-control" placeholder="Website"></asp:TextBox>
                                            <%--<asp:RequiredFieldValidator ID="rfvCompanyWebsite" runat="server" ControlToValidate="txtCompanyWebsite"
                                                ErrorMessage="Company Website is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>--%>

                                           <%-- <asp:RegularExpressionValidator ID="rgeAddWebsite" runat="server" ControlToValidate="txtCompanyWebsite"
                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)\.((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                CssClass="error" ErrorMessage="Website is invalid" ToolTip="Website is invalid."
                                                ValidationGroup="vgAddCompany" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>--%>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Linkedin</label>
                                            <asp:TextBox runat="server" ID="txtCompanyLinkdin" class="form-control" placeholder="Linkedin"></asp:TextBox>
                                           <%-- <asp:RequiredFieldValidator ID="rfvCompanyLinkedin" runat="server" ControlToValidate="txtCompanyLinkdin"
                                                ErrorMessage="Company Linkedin is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="rgeAddLinkedin" runat="server" ControlToValidate="txtCompanyLinkdin"
                                                ValidationExpression="^http(s)?:\/\/(www\.)?linkedin\.com\/in\/.*$"
                                                CssClass="error" ErrorMessage="Linkedin is invalid" ToolTip="Linkedin is invalid."
                                                ValidationGroup="vgAddCompany" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>--%>

                                        </div>
                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Facebook</label>
                                            <asp:TextBox runat="server" ID="txtCompanyFacebook" class="form-control" placeholder="Facebook"></asp:TextBox>
                                           <%-- <asp:RequiredFieldValidator ID="rfvCompanyFacebook" runat="server" ControlToValidate="txtCompanyFacebook"
                                                ErrorMessage="Company Facebook is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="rgeAddFacebook" runat="server" ControlToValidate="txtCompanyFacebook"
                                                ValidationExpression="^http(s)?:\/\/(www\.)facebook.com\/profile.php\?id=.*$"
                                                CssClass="error" ErrorMessage="Facebook is invalid" ToolTip="Facebook is invalid."
                                                ValidationGroup="vgAddCompany" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>--%>
                                        </div>
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Twitter</label>
                                            <asp:TextBox runat="server" ID="txtCompanyTwitter" class="form-control" placeholder="Twitter"></asp:TextBox>
                                         <%--   <asp:RequiredFieldValidator ID="rfvCompanyTwitter" runat="server" ControlToValidate="txtCompanyTwitter"
                                                ErrorMessage="Company Twitter is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="rgeAddTwitter" runat="server" ControlToValidate="txtCompanyTwitter"
                                                ValidationExpression="^http(s)?:\/\/twitter.com\/.*$"
                                                CssClass="error" ErrorMessage="Twitter is invalid" ToolTip="Twitter is invalid."
                                                ValidationGroup="vgAddCompany" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>--%>

                                        </div>
                                    </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Email Domains</label>
                                            <asp:TextBox runat="server" ID="txtCompanyEmail" class="form-control" placeholder="Email Domains"></asp:TextBox>
                                           <%-- <asp:RequiredFieldValidator ID="rfvCompanyEmail" runat="server" ControlToValidate="txtCompanyEmail"
                                                ErrorMessage="Company Email is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="rgeAddEmail" runat="server" ControlToValidate="txtCompanyEmail"
                                                ValidationExpression="^([a-zA-Z0-9_\-\.]+)@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.)|(([a-zA-Z0-9\-]+\.)+))([a-zA-Z]{2,4}|[0-9]{1,3})(\]?)$"
                                                CssClass="error" ErrorMessage="Email is invalid" ToolTip="Email is invalid."
                                                ValidationGroup="vgAddCompany" Display="Dynamic" ForeColor="Red"></asp:RegularExpressionValidator>--%>

                                        </div>

                                    </div>
                                    <h4>Address Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-8">
                                            <label class="col-form-label">Address</label>
                                            <asp:TextBox runat="server" ID="txtCompanyAddress" TextMode="MultiLine" Rows="3" class="form-control" placeholder="Address"></asp:TextBox>
                                           <%-- <asp:RequiredFieldValidator ID="rfvCompanyAddress" runat="server" ControlToValidate="txtCompanyAddress"
                                                ErrorMessage="Company Address is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>--%>

                                        </div>

                                    </div>

                                    <h4>Additional Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Joining Date</label>
                                            <div class="cal-icon">
                                                <asp:TextBox runat="server" ID="txtJoiningDate" CssClass="form-control datetimepicker" Text="DD/MM/YYYY" />
                                              <%--  <asp:RequiredFieldValidator ID="rfvJoiningDate" runat="server" ControlToValidate="txtJoiningDate"
                                                    ErrorMessage="Company Joining Date is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>--%>

                                            </div>
                                        </div>
                                    </div>

                                    <h4>Description Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-12">
                                            <label class="col-form-label">Description </label>
                                            <asp:TextBox runat="server" ID="txtCompanyDescription" TextMode="MultiLine" Rows="3" class="form-control" placeholder="Description"></asp:TextBox>
                                            <%--<asp:RequiredFieldValidator ID="rfvCompanyDescription" runat="server" ControlToValidate="txtCompanyDescription"
                                                ErrorMessage="Company Description is Required." Display="Dynamic" ValidationGroup="vgAddCompany">&nbsp;</asp:RequiredFieldValidator>--%>

                                        </div>
                                    </div>
                                    <div class="text-center py-3">
                                        <asp:LinkButton runat="server" ValidationGroup="vgAddCompany" class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" OnClick="btnSave_Click">Save</asp:LinkButton>
                                        <button type="button" class="btn btn-secondary btn-rounded" data-dismiss="modal">Cancel</button>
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
    <div class="modal right fade" id="company-details" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    <div class="row w-100">
                        <div class="col-md-7 account d-flex">
                            <div class="company_img">
                                <img src="../../../../assets/img/c-logo.png" alt="User" class="user-image img-fluid" />
                            </div>
                            <div>
                                <p class="mb-0">Company</p>
                                <span class="modal-title">Clampett Oil and Gas Corp</span>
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

                <div class="card due-dates">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                <span>Title</span>
                                <p>Enquiry</p>
                            </div>
                            <div class="col">
                                <span>Companies</span>
                                <p>Acme Corp</p>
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

                            <li class="nav-item"><a class="nav-link" href="#task-news" data-toggle="tab">News</a></li>
                        </ul>
                        <div class="tab-content">
                            <div class="tab-pane show active" id="task-details">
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
                                                            <td>Lorem ipsum</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Facebook</td>
                                                            <td>lorem Ipsum</td>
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
                                                            <td>United States</td>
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
                                                            <td>09/12/2005</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Organization Created</td>
                                                            <td>03-Jun-20 1:14 AM</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Next Activity </td>
                                                            <td>09/12/2005</td>
                                                        </tr>
                                                        <tr>
                                                            <td>Date of Last Activity </td>
                                                            <td>27/01/2006</td>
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

                            <div class="tab-pane task-related" id="task-related">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Companies</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Deals</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-success card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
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
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Contacts</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Notes</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Files</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="crms-tasks p-2">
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
                                                                            <img alt="" src="../../assets/img/c-logo2.png"></a>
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
                                                                            <img alt="" src="../../assets/img/c-logo.png"></a>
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
                                            <div class="accordion-header js-accordion-header">Contacts</div>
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
                                                                    <td>Email</td>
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
                                                                    <td>Phone call</td>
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
                                                                    <td>Phone Enquiry</td>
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
                                                                    <td>Email</td>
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
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-danger card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
                                                <h4 class="font-weight-normal mb-3">Total Activities</h4>
                                                <span>2</span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="card bg-gradient-info card-img-holder text-white h-100">
                                            <div class="card-body">
                                                <img src="../../assets/img/circle.png" class="card-img-absolute" alt="circle-image">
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
                            <div class="tab-pane" id="task-news">
                                <div class="row">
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

    <!--theme settings-->
    <div class="sidebar-contact">
        <div class="toggle" data-toggle="modal" data-target="#settings"><i class="fa fa-cog fa-w-16 fa-spin fa-2x"></i></div>

    </div>

    <!-- Slimscroll JS -->
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>

    <script type="text/javascript">


        function CloseModal() {

            setTimeout(function () {

                $("#add_ManageTeam").modal('hide');
                window.location.reload();
            }, 2000);
        }


        function openUpdateModal() {
            $("#update_company").modal('show');

        }

        function CloseUpdateModal() {

            setTimeout(function () {

                $("#update_company").modal('hide');
                window.location.href = "/Portals/Companies/Project.aspx";
            }, 2000);

        }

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
    <script type="text/javascript">

</script>

   
</asp:Content>
