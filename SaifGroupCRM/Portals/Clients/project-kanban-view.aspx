<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="project-kanban-view.aspx.cs" Inherits="CRM.Portals.project_kanban_view" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
        .kanban-col2 {
    width: 20% !important;
 
  
}
          .breadcrumli{
            width:20% !important;
        }
    </style>
    <!-- Page Wrapper -->
    <div class="page-wrapper">
        <div class="content container-fluid">
              
            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4 ">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="la la-table"></i>
                        </span>Projects Kanban View</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Projects Kanban View</li>
                    </ul>
                </div>
            </div>

            <div class="page-header  mb-0 ">
                <div class="row">
                   <%-- <div class="col">

                        <div class="dropdown">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false">All Projects</a>
                            <div class="dropdown-menu" x-placement="bottom-start">
                                <a class="dropdown-item" href="#">Recently Viewed</a>
                                <a class="dropdown-item" href="#">Items I'm following</a>
                                <a class="dropdown-item" href="#">All Projects</a>
                                <a class="dropdown-item" href="#">All Closed Deals</a>
                                <a class="dropdown-item" href="#">All Open Deals</a>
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
                                    <a class="dropdown-item" href="projects-kanban-view.aspx">Kanban View</a>
                                    <%--<a class="dropdown-item" href="#" data-toggle="modal" data-target="#add-new-list">Add New List View</a>--%>
                                </div>
                            </li>

                           <%-- <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-task" data-toggle="modal" data-target="#add_project">New Project</a>
                            </li>--%>
                            
                        </ul>
                    </div>
                </div>
            </div>
            <!-- /Page Header -->
            
            <div class="row m-0">
                <div class="col-md-12 grid-margin stretch-card kanban">
                    <div class="">
                        <div class="card-body p-0 row">
                            <div id="sortableKanbanBoards" class="col-md-12 kanban-views p-0">
                                <table class="table table-striped table-nowrap custom-table mb-0 datatable">
                                <div class="panel panel-primary kanban-col kanban-col2 m-0">
                                    <div class="panel-heading bg-transparent p-0">
                                        <h4 runat="server" id="h4NotContacted"  ></h4>
                                        <!-- <i class="fa fa-2x fa-plus-circle pull-right"></i> -->
                                    </div>
                                    <div class="panel-body slimScrollDiv">
                                        <div id="TODO" class="kanban-centered" runat="server">
                                        </div>
                                    </div>

                                </div>
                      


                                <div class="panel panel-primary kanban-col kanban-col2 mr-0">
                                    <div class="panel-heading bg-transparent p-0">
                                        <h4  runat="server" id="h4AttemptedContacted">&nbsp;</h4>
                                        <!-- <i class="fa fa-2x fa-plus-circle pull-right"></i> -->
                                    </div>
                                    <div class="panel-body slimScrollDiv">
                                        <div id="DOING" class="kanban-centered" runat="server">
                                        </div>
                                    </div>

                                </div>

                                <div class="panel panel-primary kanban-col kanban-col2 mr-0">
                                    <div class="panel-heading bg-transparent p-0">
                                        <h4 runat="server" id="h4Contacted"></h4>
                                        <!-- <i class="fa fa-2x fa-plus-circle pull-right"></i> -->
                                    </div>
                                    <div class="panel-body slimScrollDiv">
                                        <div id="DONE" class="kanban-centered" runat="server">
                                        </div>
                                    </div>

                                </div>

                                <div class="panel panel-primary kanban-col kanban-col2 mr-0">
                                    <div class="panel-heading bg-secondary bg-transparent p-0">
                                        <h4  runat="server" id="h4LostContacted"></h4>
                                        <!-- <i class="fa fa-2x fa-plus-circle pull-right"></i> -->
                                    </div>
                                    <div class="panel-body slimScrollDiv">
                                        <div id="closed" class="kanban-centered" runat="server">
                                        </div>
                                    </div>

                                </div>
                                            <div class="panel panel-primary kanban-col kanban-col2 m-0 ">
                                    <div class="panel-heading bg-transparent p-0">
                                        <h4 class="closed" runat="server" id="h4Converted" ></h4>
                                        <!-- <i class="fa fa-2x fa-plus-circle pull-right"></i> -->
                                    </div>
                                    <div class="panel-body slimScrollDiv">
                                        <div id="convertedLeads" class="kanban-centered" runat="server">
                                        </div>
                                    </div>

                                </div>

                                    </table>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
             
        </div>
    </div>
    <!-- /Page Wrapper -->
  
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


    <!-- Add project Modal -->
    <div class="modal right fade" id="add_project" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add Project</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <form>
                                <h4>Project Details</h4>
                                <div class="form-group row">
                                    <div class="col-md-6">
                                        <label class="col-form-label">Project Name <span class="text-danger">*</span></label>
                                        <input class="form-control" type="text" name="deal-name">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="col-form-label">Status</label>
                                        <select class="form-control">
                                            <option>In progress</option>
                                            <option>Deferred</option>
                                            <option>Cancelled</option>
                                            <option>Abandoned</option>
                                            <option>Completed</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <div class="col-md-6">
                                        <label class="col-form-label">Category</label>
                                        <select class="form-control">
                                            <option>Email</option>
                                            <option>Follow up</option>
                                            <option>Get Started</option>
                                            <option>Meeting</option>
                                            <option>Phone call</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="col-form-label">User Responsible</label>
                                        <select class="form-control">
                                            <option>Nothing selected</option>
                                            <option>ohn Doe</option>
                                        </select>
                                    </div>
                                </div>
                                <h4>Pipeline and Stage</h4>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Pipeline</label>
                                        <select class="form-control">
                                            <option>Nothing selected </option>
                                            <option>Project Pipeline </option>
                                        </select>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Stage</label>
                                        <select class="form-control">
                                            <option>Nothing selected </option>
                                        </select>
                                    </div>
                                </div>

                                <h4>Description Information</h4>
                                <div class="form-group row">
                                    <div class="col-sm-12">
                                        <label class="col-form-label">Description </label>
                                        <textarea class="form-control" rows="3" id="description" placeholder="Description"></textarea>
                                    </div>
                                </div>
                                <h4>Tag Information</h4>
                                <div class="form-group row">
                                    <div class="col-sm-12">
                                        <label class="col-form-label">Tag List</label>
                                        <input type="text" class="form-control" name="tag-name" placeholder="Tag List">
                                    </div>
                                </div>

                                <h4>Permissions</h4>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Visibility</label>
                                        <select class="form-control">
                                            <option>Everyone</option>
                                            <option>Select a team</option>
                                        </select>
                                    </div>

                                </div>
                                <div class="text-center py-3">
                                    <button type="button" class="border-0 btn btn-primary btn-gradient-primary btn-rounded">Save</button>&nbsp;&nbsp;
						                	<button type="button" class="btn btn-secondary btn-rounded">Cancel</button>
                                </div>
                            </form>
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
    <div class="modal right fade" id="CRMs-details" tabindex="-1" role="dialog" aria-modal="true">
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
                                <span class="modal-title spnTeammemberName" id="spnTeammemberName"  runat="server"></span>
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

                <div class="card due-dates">
                    <div class="card-body">
                        <div class="row">
                            <div class="col">
                                 
                                <span>Lead Status</span>
                                <p runat="server" class="pLeadStatus" id="pLeadStatus"></p>
                            </div>
                            <div class="col">
                                <span>Name</span>
                                <p runat="server" class="pClientName" id="pClientName"></p>
                            </div>
                            
                            <div class="col">
                                <span> Lead owner</span>
                                <p><span id="spnLeadOwner" class="spnLeadOwner" runat="server"></span></p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row">
                   
                          
                          <div class="col-sm-12">
                            <div class="form-group">
                            
                            </div>
                            <div class="btn-group mb-3">
                              <asp:LinkButton ID="btnPhone" runat="server" OnClick="btnPhone_Click" class="btn btn-light"><i class="fa fa-phone" aria-hidden="true"></i></asp:LinkButton>
                              <asp:LinkButton ID="btnWhatsapp" runat="server" OnClick="btnWhatsapp_Click" class="btn btn-light"><i class="fa fa-whatsapp"  aria-hidden="true"></i></asp:LinkButton>
                              <asp:LinkButton ID="btnMessage" runat="server" class="btn btn-light" OnClick="btnMessage_Click"><i class="fa fa-paper-plane-o" aria-hidden="true"></i></asp:LinkButton>
                              <asp:LinkButton ID="btnEmail" runat="server" OnClick="btnEmail_Click" class="btn btn-light"><i class="fa fa-envelope" aria-hidden="true"></i></asp:LinkButton>
                            </div>
                          </div>
                    </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-12">
                            <ul class="cd-breadcrumb triangle nav nav-tabs w-100 crms-steps" role="tablist">
                                <li role="presentation" class="breadcrumli">
                                    <a  runat="server" id="anotcontacted" class="anotcontacted" aria-controls="not-contacted" role="tab" data-toggle="tab" aria-expanded="true">
                                        <span class="octicon octicon-light-bulb"></span>Not Contacted
                                    </a>
                                </li>
                                <li role="presentation" class="breadcrumli">
                                    <a  runat="server" id="aattemptedcontact" class="aattemptedcontact" aria-controls="attempted-contact" role="tab" data-toggle="tab" aria-expanded="false">
                                        <span class="octicon octicon-diff-added"></span>Attempted Contact
                                    </a>
                                </li>
                                <li role="presentation" class="breadcrumli">
                                    <a  aria-controls="contact" runat="server" id="acontact" class="acontact" role="tab" data-toggle="tab" aria-expanded="false">
                                        <span class="octicon octicon-comment-discussion"></span>Contact
                                    </a>
                                </li>
                                <li role="presentation" class="breadcrumli">
                                    <a  aria-controls="converted" runat="server" id="alost" class="alost" role="tab" data-toggle="tab" aria-expanded="false">
                                        <span class="octicon octicon-verified"></span>Lost
                                    </a>
                                </li>
                                <li role="presentation" class="breadcrumli">
                                    <a  aria-controls="contact" runat="server" id="aconverted" class="aconverted" role="tab" data-toggle="tab" aria-expanded="false">
                                        <span class="octicon octicon-comment-discussion"></span>Converted
                                    </a>
                                </li>
                                

                            </ul>
                        </div>
                    </div>

                    <div class="tab-content pipeline-tabs border-0">
                        <div role="tabpanel" class="tab-pane active p-0" id="not-contacted">
                            <div class="">
                                <div class="task-infos">
                                    <ul class="nav nav-tabs nav-tabs-solid nav-tabs-rounded nav-justified">
                                        <li class="nav-item"><a class="nav-link active" href="#not-contact-task-details" data-toggle="tab">Details</a></li>
                                        <%--<li class="nav-item"><a class="nav-link" href="#not-contact-task-related" data-toggle="tab">Related</a></li>--%>
                                        <li class="nav-item"><a class="nav-link" href="#not-contact-task-activity" data-toggle="tab">Activity</a></li>

                                    </ul>
                                    <div class="tab-content">
                                        <div class="tab-pane show active p-0" id="not-contact-task-details">
                                            <div class="crms-tasks">
                                                <div class="tasks__item crms-task-item active">
                                                    <div class="accordion-header js-accordion-header">Lead Information</div>
                                                    <div class="accordion-body js-accordion-body">
                                                        <div class="accordion-body__contents">
                                                            <table class="table">
                                                                <tbody>
                                                                    <tr>
                                                                        <td class="border-0">Record ID</td>
                                                                        <td class="border-0"><span runat="server" class="spnClientId" id="spnClientId"></span></td>
                                                                    <asp:HiddenField runat="server"  ID="hdnField"  />
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Name</td>
                                                                        <td runat="server" id="tdLeadsName" class="tdLeadsName"></td>
                                                                    </tr>
                                                                   
                                                                    <tr>
                                                                        <td>Lead Status</td>
                                                                        <td><span runat="server" id="spnLeadsStatusTd" class="spnLeadsStatusTd"></span></td>
                                                                    </tr>
                                                                   
                                                                    <tr>
                                                                        <td>Link Email Address</td>
                                                                        <td><span runat="server" id="spnLeadsEmailTd" class="spnLeadsEmailTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Phone No</td>
                                                                        <td><span runat="server" id="spnLeadsPhoneNoTd" class="spnLeadsPhoneNoTd"></span></td>
                                                                    </tr>
                                                                     <tr>
                                                                        <td>WhatsApp No</td>
                                                                        <td><span runat="server" id="spnLeadsWhatsAppNoTd" class="spnLeadsWhatsAppNoTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Lead Created</td>
                                                                        <td><span runat="server" id="spnLeadsCreatedAt" class="spnLeadsCreatedAt" ></span></td>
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
                                                                        <td><span runat="server" id="spnTeamNameTd" class="spnTeamNameTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Company Name</td>
                                                                        <td><span runat="server" id="spnCompanyNameTd" class="spnCompanyNameTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Designation</td>
                                                                        <td><span runat="server" id="spnDesignationTd" class="spnDesignationTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Phone</td>
                                                                        <td><span runat="server" id="spnPhoneTd" class="spnPhoneTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>Email</td>
                                                                        <td><span runat="server" id="spnEmailTd" class="spnEmailTd"></span></td>
                                                                    </tr>
                                                                    <tr>
                                                                        <td>RoleName</td>
                                                                        <td><span runat="server" id="RoleNameTd" class="RoleNameTd"></span></td>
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
                                                                        <td >Interested in model:<span id="FormName" class="FormName" runat="server"></span>  </td>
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

                        
                                        <div class="tab-pane p-0" id="not-contact-task-activity">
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
                                                    <div class="card bg-gradient-success card-img-holder text-white h-100">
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
                                                        <div class="accordion-header js-accordion-header">Past Activity</div>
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
                        

                    </div>
                </div>

            </div>
            <!-- modal-content -->
        </div>
        <!-- modal-dialog -->
    </div>
    <!-- modal -->
     <script src="../../assets/js/jquery-3.5.0.min.js" type="text/javascript"></script>
    <script>
        function GetClientProfile(clientId) {
            $.ajax({
                type: "POST",
                url: "project-kanban-view.aspx/ClientProfile",
                data: "{'clientId': '" + clientId + "'}",
                contentType: "application/json; charset=utf-8",
                datatype: "json",
                success: function (msg) {
                    var result = msg.d;
                    if (result != "") {
                        console.log(result.ClientId);
                    

                        $('#<% =hdnField.ClientID %>').attr('value', result.ClientId);
                        $(".spnTeammemberName").html(result.AssignName);
                        $(".spnLeadOwner").html(result.AssignName);
                        $(".pLeadStatus").html(result.StatusName);
                        $(".pClientName").html(result.DisplayName);
                        $(".tdLeadsName").html(result.DisplayName);
                        $(".spnLeadsStatusTd").html(result.StatusName);
                        $(".spnLeadsEmailTd").html(result.ClientMail);
                        $(".spnClientId").html(result.ClientId);
                        $(".spnLeadsPhoneNoTd").html(result.ClientContact);
                        $(".spnLeadsWhatsAppNoTd").html(result.PhoneNo);
                        $(".spnLeadsWhatsAppNoTd").html(result.WhatsappContact);
                        $(".spnLeadsCreatedAt").html(result.CreatedDate);
                        $(".spnTeamNameTd").html(result.AssignName);
                        $(".spnCompanyNameTd").html(result.CompanyName);
                        $(".spnDesignationTd").html(result.Designation);
                        $(".spnPhoneTd").html(result.PhoneNo);
                        $(".spnEmailTd").html(result.Email);
                        $(".RoleNameTd").html(result.RoleName);
                        $(".FormName").html(result.IntresetedIn);

                        $(".anotcontacted").removeClass("active");
                        $(".aattemptedcontact").removeClass("active");
                        $(".acontact").removeClass("active");
                        $(".alost").removeClass("active");
                        $(".aconverted").removeClass("active");
                        if (result.StatusId === 1) {
                            $(".anotcontacted").addClass("active");
                        }
                        else if (result.StatusId === 2) {
                            $(".aattemptedcontact").addClass("active");
                        }
                        else if (result.StatusId === 3) {
                            $(".acontact").addClass("active");
                        }
                        else if (result.StatusId === 4) {
                            $(".alost").addClass("active");
                        }
                        else if (result.StatusId === 5) {
                            $(".aconverted").addClass("active");
                        }
                        $("#CRMs-details").modal("show");

                    }
                },
                error: function (msg) {
                    console.log(msg);
                    alert("attention Some thing is going wrong please try again");
                }
            });
        }
    </script>
</asp:Content>
