<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="Statuses.aspx.cs" Inherits="CRM.Portals.Statuses.Statuses" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
        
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
                        </span>Statuses</h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Statuses</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                   
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">
                            
                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-task" data-toggle="modal" data-target="#add_Status">Add Status</a>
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

                                <asp:Repeater ID="RepeaterStatuses" OnItemCommand="RepeaterStatuses_ItemCommand" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 " id="example">
                                            <thead>
                                                <tr>
                                                   
                                                    <th>Name</th>                                             
                                                    <th>Description</th>
                                                    <th class="text-right">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>
                                            
                                            <td>
                                              <span class="person-circle-a person-circle"><%# Eval("StatusName").ToString().Substring(0,1) %></span>
                                              <%# Eval("StatusName") %>
                                            </td>
                                           
                                            <td><%# Eval("StatusDescriptions") %> </td>
                                            <td class="text-center">
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="deletestatus" CommandArgument='<%# Eval("StatusId") %>'>Delete This Status</asp:LinkButton>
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

            <div class="modal right fade" id="add_Status" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Add Status</h4>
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


                                    <asp:ValidationSummary ID="vsAddStatus" runat="server" ValidationGroup="vgAddStatus" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>


                            <div class="row">
                                <div class="col-md-12">

                                    <h4>Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Status Name<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Status name" ID="txtStatusName" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvStatusName" runat="server" ControlToValidate="txtStatusName" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgAddStatus">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Status Descriptions<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" TextMode="MultiLine" placeholder="Status name" ID="txtStatusDescriptions" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvStatusDescriptions" runat="server" ControlToValidate="txtStatusDescriptions" ErrorMessage="Status Descriptions Required." Display="Dynamic" ValidationGroup="vgAddStatus">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>
                                    <div class="text-center py-3">
                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgAddStatus"></asp:Button>&nbsp;&nbsp;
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
       
        function CloseModal() {

            setTimeout(function () {

                $("#add_Status").modal('hide');
                window.location.reload();
            }, 2000);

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
</asp:Content>
