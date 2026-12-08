<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="TaskView.aspx.cs" Inherits="CRM.Portals.Task.TaskView" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <div class="page-wrapper">
        <!-- Page Content -->
        <div class="content container-fluid">

            <div class="crms-title row bg-white">
                <div class="col  p-0">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-check-square"></i>
                        </span>Tasks </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Task</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <%--<div class="col">
                        <div class="dropdown">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false">All Tasks </a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="#">Items I'm following</a>
                                <a class="dropdown-item" href="#">All Completed Tasks</a>
                                <a class="dropdown-item" href="#">My Delegated Tasks</a>
                                <a class="dropdown-item" href="#">My Completed Tasks</a>
                                <a class="dropdown-item" href="#">My Open Tasks</a>
                                <a class="dropdown-item" href="#">My Tasks</a>
                                <a class="dropdown-item" href="#">All Tasks</a>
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
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-task" data-toggle="modal" data-target="#add_task">New Task</a>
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
                                <uc:msg ID="uc_msg" runat="server" />
								<div class="card-body">
								<div class="table-responsive">
                                    <asp:Repeater ID="RepeaterTask" OnItemCommand="RepeaterTask_ItemCommand"  runat="server">
                                    <HeaderTemplate>
									<table class="table table-striped table-nowrap custom-table mb-0 datatable">
										<thead>
											<tr>
												
												<th>Task Name</th>
												<th>Assigned To</th>
												<th>Category</th>
												<th>Due Date</th>
												<th>Progress</th>
												
												<th>Priority</th>
                                                
												<th class="text-right">Actions</th>
											</tr>
										</thead>
                                        </HeaderTemplate>

										
                                    <ItemTemplate>

                                        <tr>
                                       
                                             <td class="text-wrap">
                                                <%# Eval("TaskName") %>	
                                            </td>

                                            <td class="text-wrap"><%# Eval("TeamName") %> </td>
                                            <td class="text-wrap"><%# Eval("FollowupTypeName") %></td>
                                            <td class="text-wrap"><%# Eval("DueDate", "{0: dd-MMM-yyyy}") %> </td>
                                            <td class="text-wrap"><%# Eval("Progress") %></td>
                                           
                                            <td class="text-wrap"><%# Eval("PriorityName") %></td>
                                         
                                            <td class="text-center">
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
                                                        <asp:linkbutton class="dropdown-item" runat="server" commandname="edittask" commandargument='<%# Eval("TaskId") %>' text="edit this manageteam">edit this Task</asp:linkbutton>
                                                        <asp:linkbutton class="dropdown-item" runat="server" commandname="deletetask" commandargument='<%# Eval("TaskId") %>'>delete this Task</asp:linkbutton>
														<%--<asp:linkbutton class="dropdown-item" runat="server" commandname="updatestatus" commandargument='<%#Eval("TaskId") %>'>update Task status</asp:linkbutton>--%>
                                                       <%-- <a class="dropdown-item" href="#">clone this followups</</a>
                                                        <a class="dropdown-item" href="#">change record owner</a>
                                                        <a class="dropdown-item" href="#">generate merge document</a>
                                                        <a class="dropdown-item" href="#">change followups</a>
                                                        <a class="dropdown-item" href="#">convert followups</</a>
                                                        <a class="dropdown-item" href="#">print this followups</</a>
                                                        <a class="dropdown-item" href="#">merge into followups</</a>
                                                        <a class="dropdown-item" href="#">smartmerge followups</</a>
                                                        <a class="dropdown-item" href="#">add activity set to followups</</a>
                                                        <a class="dropdown-item" href="#">add new event for followups</</a>--%>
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

     <div class="modal right fade" id="Update_taskData" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update Tasks</h4>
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


                                    <asp:ValidationSummary ID="vsTaskUpdate" runat="server" ValidationGroup="vgUpdateTask" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>
                    <div class="row">
                        <asp:HiddenField runat="server" ID="hdnTaskId" />
                        <div class="col-md-12">
                           
                                <h4>Task Details</h4>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Task Name <span class="text-danger">*</span></label>
                                        <asp:TextBox class="form-control" placeholder="Task Name" ID="txtUpdateTaskname" runat="server"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvtxtUpdateTaskname" runat="server" Display="Dynamic" ControlToValidate="txtUpdateTaskname" ErrorMessage="Enter the TaskName" ValidationGroup="vgUpdateTask">&nbsp;</asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Assigned To</label>
                                        <asp:DropDownList ID="ddlUpdateAssignedTo" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Category</label>
                                        <asp:DropDownList ID="ddlUpdateCategory" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Due Date <span class="text-danger">*</span></label>
                                        <div class="cal-icon">
                                            <asp:TextBox runat="server" class="form-control datetimepicker" ID="txtUpdateDuedate" type="text" placeholder="MM/DD/YY"></asp:TextBox></div>
                                    </div>
                                </div>
                                <h4>Task Information</h4>
                             <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Progress</label>
                                    <asp:TextBox type="text" class="form-control" placeholder="Progress" ID="txtUpdateProgress" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvtxtUpdateProgress" runat="server" Display="Dynamic" ControlToValidate="txtUpdateProgress" ErrorMessage="Enter the Progress" ValidationGroup="vgUpdateTask">&nbsp;</asp:RequiredFieldValidator>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Status</label>
                                    <asp:DropDownList ID="ddlUpdateStatus" runat="server" CssClass="form-control">
                                        <%--<asp:ListItem Value="1">Not Started</asp:ListItem> 
													 <asp:ListItem Value="2">Inprogress</asp:ListItem>
													 <asp:ListItem Value="3">Deferred</asp:ListItem>
													 <asp:ListItem Value="4">Waiting</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </div>
                                 </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Priority</label>
                                    <asp:DropDownList ID="ddlUpdatePriority" runat="server" CssClass="form-control">
                                        <%--<asp:ListItem Value="1">Low</asp:ListItem>
					                                <asp:ListItem Value="2">Medium</asp:ListItem>
					                                <asp:ListItem Value="3">High</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Related To</label>
                                    <asp:TextBox type="text"  placeholder="MM/DD/YY"  class="form-control datetimepicker"  ID="txtUpdateRelatedTo" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ControlToValidate="txtUpdateRelatedTo" ID="rfvtxtUpdateRelatedTo" runat="server" Display="Dynamic" ErrorMessage="RelatedTo Required" ValidationGroup="vgUpdateTask">&nbsp;</asp:RequiredFieldValidator>
                                </div>
                                </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                <label class="col-form-label">Details</label>
                                    <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" rows="4" ID="txtUpdateDetail" runat="server" placeholder="Enter details here"></asp:TextBox>
                                <asp:RequiredFieldValidator ControlToValidate="txtUpdateDetail" ID="rfvtxtUpdateDetail" runat="server" Display="Dynamic" ErrorMessage="Enter the Detail" ValidationGroup="vgUpdateTask">&nbsp;</asp:RequiredFieldValidator>
                                    </div>
                            </div>


                                <div class="text-center py-3">
                                    <asp:Button  class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdate" runat="server" OnClick="btnUpdate_Click" Text="Update" UseSubmitBehavior="false" ValidationGroup="vgUpdateTask"></asp:Button>&nbsp;&nbsp;
												<%--<asp:LinkButton class="border-0 btn btn-primary btn-gradient-primary btn-rounded" OnClick="btnSave_Click" ID="btnSave" runat="server">Save</asp:LinkButton>--%>&nbsp;&nbsp;
											<%--<linkbutton></linkbutton>--%>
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


   


     <div class="modal right fade" id="add_task" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add Tasks</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    <asp:UpdatePanel ID="up_AddTaskStatus" runat="server">
								<ContentTemplate>
						 <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="Uc_Msg2" runat="server" />
                                </div>
                            </div>
							<div class="row ">
                                <div class="col-sm-12 ">


                                    <asp:ValidationSummary ID="vsAddTask" runat="server" ValidationGroup="vgAddTask" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>

                    <div class="row">
                        <div class="col-md-12">
                           
                                <h4>Task Details</h4>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Task Name <span class="text-danger">*</span></label>
                                        <asp:TextBox class="form-control" placeholder="Task Name" ID="txtTaskName1" runat="server"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvtxtTaskName1" runat="server" Display="Dynamic" ControlToValidate="txtTaskName1" ErrorMessage="Enter the TaskName" ValidationGroup="vgAddTask">&nbsp;</asp:RequiredFieldValidator>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Assigned To</label>
                                        <asp:DropDownList ID="ddlAssignedTo" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Category</label>
                                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-6">
                                        <label class="col-form-label">Due Date <span class="text-danger">*</span></label>
                                        <div class="cal-icon">
                                            <asp:TextBox runat="server" class="form-control datetimepicker" ID="txtDueDate" type="text" placeholder="MM/DD/YY"></asp:TextBox></div>
                                    </div>
                                </div>
                                <h4>Task Information</h4>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Progress</label>
                                    <asp:TextBox type="text" class="form-control" placeholder="Progress" ID="txtProgress2" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="rfvtxtProgress2" runat="server" Display="Dynamic" ControlToValidate="txtProgress2" ErrorMessage="Enter the progress" ValidationGroup="vgAddTask">&nbsp;</asp:RequiredFieldValidator>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Status</label>
                                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                        <%--<asp:ListItem Value="1">Not Started</asp:ListItem> 
													 <asp:ListItem Value="2">Inprogress</asp:ListItem>
													 <asp:ListItem Value="3">Deferred</asp:ListItem>
													 <asp:ListItem Value="4">Waiting</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </div>
                                </div>
                            <div class="form-group row">
                                <div class="col-sm-6">
                                    <label class="col-form-label">Priority</label>
                                    <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control">
                                        <%--<asp:ListItem Value="1">Low</asp:ListItem>
					                                <asp:ListItem Value="2">Medium</asp:ListItem>
					                                <asp:ListItem Value="3">High</asp:ListItem>--%>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-6">
                                    <label class="col-form-label">Related To</label>
                                     <asp:TextBox type="text" placeholder="MM/DD/YY"  class="form-control datetimepicker" ID="txtRelatedTo" runat="server"></asp:TextBox>
                                    <asp:RequiredFieldValidator ControlToValidate="txtRelatedTo" ID="rfvtxtRelatedTo" Display="Dynamic" ErrorMessage="RelatedTo Required" runat="server" ValidationGroup="vgAddTask">&nbsp</asp:RequiredFieldValidator>
                                    </div>
                                </div>
                           
                            <div class="form-group row">     
                                <div class="col-sm-6">
                                    <label class="col-form-label">Details</label>
                                    <asp:TextBox class="form-control" TextMode="MultiLine" cols="30" rows="4" ID="txtDetail" runat="server" placeholder="Enter details here"></asp:TextBox>
                                    <asp:RequiredFieldValidator ControlToValidate="txtDetail" ID="rfvtxtDetail" Display="Dynamic" ErrorMessage="Enter The Details" runat="server" ValidationGroup="vgAddTask">&nbsp</asp:RequiredFieldValidator>
                                    </div>
                            </div>


                                <div class="text-center py-3">
                                    <asp:Button  class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" runat="server" OnClick="btnSave_Click" Text="Save" ValidationGroup="vgAddTask" UseSubmitBehavior="false"></asp:Button>&nbsp;&nbsp;
												<%--<asp:LinkButton class="border-0 btn btn-primary btn-gradient-primary btn-rounded" OnClick="btnSave_Click" ID="btnSave" runat="server">Save</asp:LinkButton>--%>&nbsp;&nbsp;
											<%--<linkbutton></linkbutton>--%>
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


    <!-- modal-content -->


		<!-- Slimscroll JS -->
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>	

    <script type="text/javascript">
        function openUpdateTaskModal() {
            $("#Update_taskData").modal('show');

        }
        
        function CloseUpdateTaskModal() {

            setTimeout(function () {

                $("#Update_task").modal('hide');
                window.location.href = "/Portals/Task/TaskView.aspx";
            }, 2000);

        }

        function CloseModal() {

            setTimeout(function () {

                $("#add_task").modal('hide');
                window.location.reload();
            }, 2000);

        }

    </script>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
  <%-- <script type="text/javascript">
       function openUpdateTaskModal() {
           alert("abc");
           $("#Update_taskData").modal('show');

       }

   </script>--%>
    
    
</asp:Content>
