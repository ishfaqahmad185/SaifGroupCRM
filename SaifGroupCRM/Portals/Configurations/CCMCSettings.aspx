<%@ Page Title="" Language="C#" EnableEventValidation="false" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="CCMCSettings.aspx.cs" Inherits="CRM.Portals.Configurations.CCMCSettings" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
<%@ Register Src="~/UserControl/UC_Pagination.ascx" TagPrefix="uc1" TagName="UC_Pagination" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">

    <!-- Page Content -->
    <!-- Datatable CSS -->
     <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel10">
                <ProgressTemplate>
                    <uc1:ProgressBar runat="server" ID="ProgressBar" />
                </ProgressTemplate>
            </asp:UpdateProgress>
           

               <asp:UpdatePanel runat="server" ID="UpdatePanel10" UpdateMode="Always"  ChildrenAsTriggers="true">
                <ContentTemplate>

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
                        </span>CCMCSettings</h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">CCMCSettings</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                   
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">
                            
                            <li class="list-inline-item " id="liAddButton" runat="server">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="add-ccmcsettings" data-toggle="modal" data-target="#add_Status">Add CCMC Settings </a>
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

                                <asp:Repeater ID="RepeaterCCMCSettings" OnItemCommand="RepeaterCCMCSettings_ItemCommand" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 " id="example">
                                            <thead>
                                                <tr>
                                                   
                                                    <th>Calls</th>                                             
                                                    <th>Client Registrations</th>
                                                    <th>Meating</th>
                                                    <th>Conversions</th>
                                                    <th class="text-right">Actions</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>
                                            
                                            <td>
                                            
                                              <%# Eval("Calls") %>
                                            </td>
                                           
                                            <td><%# Eval("ClientRegistrations") %> </td>
                                            <td><%# Eval("Meating") %> </td>
                                            <td><%# Eval("Conversions") %> </td>
                                            <td class="text-center">
                                                <div class="dropdown dropdown-action">
                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>
                                                    <div class="dropdown-menu dropdown-menu-right">
<%--                                                        <asp:LinkButton class="dropdown-item" runat="server" CommandName="updateCCMCSettings" CommandArgument='<%# Eval("CCMCSettingsId") %>'>Update This Data</asp:LinkButton>--%>
                                                         <asp:LinkButton class="dropdown-item" runat="server"  ID="btnEdithCCMCSettings" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1||Convert.ToBoolean(Request.Cookies["userInfo"]["IsSuperUser"])==true)?true:false %>' CommandName="editccmcsettings" CommandArgument='<%#Eval("CCMCSettingsId") %>' Text="Edit This CCMCSettings">Edit This CCMCSettings</asp:LinkButton>
                                                                                                          
                                                    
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
                    <h4 class="modal-title text-center">Add CCMCSettings</h4>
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


                                    <asp:ValidationSummary ID="vsAddCCMCSettings" runat="server" ValidationGroup="vgAddCCMCSettings" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                        Font-Size="12" />

                                </div>

                            </div>


                            <div class="row">
                                <div class="col-md-12">

                                    <h4>Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Calls<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Calls" ID="txtCalls" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvCalls" runat="server" ControlToValidate="txtCalls" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgAddCCMCSettings">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Client Regestration<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Client Regestration" ID="txtClientRegistrations" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvClientRegistrations" runat="server" ControlToValidate="txtClientRegistrations" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgAddCCMCSettings">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Meating<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Meatings" ID="txtMeating" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvMeating" runat="server" ControlToValidate="txtMeating" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgAddCCMCSettings">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Conversions<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Conversions" ID="txtConversions" runat="server"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvConversions" runat="server" ControlToValidate="txtConversions" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgAddCCMCSetings">&nbsp;</asp:RequiredFieldValidator>
                                        </div>
                                        </div>



                                
                                    <div class="text-center py-3">
                                        <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" ValidationGroup="vgAddCCMCSettings"></asp:Button>&nbsp;&nbsp;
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
        
            <div class="modal right fade" id="updateccmcsettingsModel" tabindex="-1" role="dialog" aria-modal="true">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content">

                <div class="modal-header">
                    <h4 class="modal-title text-center">Update CCMCSettings</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body">
                    
                            <div class="row ">
                                <div class="col-sm-12">
                                    <uc:msg ID="uc_msgUpdateStatus" runat="server" />
                                </div>
                            </div>
                           <%-- <div class="row ">
                                <div class="col-sm-12 ">



                                    <asp:ValidationSummary class="alert alert-danger" ValidationGroup="vgUpdateCCMCSettings" runat="server" ID="ValidationSummary1" DisplayMode="BulletList"
                                        HeaderText="You must enter a value in the following fields:"
                                        Font-Names="verdana"
                                        Font-Size="12" />
                                </div>

                            </div>--%>
                            <div class="row">
                                <div class="col-md-12">
                                    <asp:HiddenField ID="hdnUpdateCCMCSettingsId" runat="server" />
                                     <h4>CCMCSettings Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Calls<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Calls" ID="txtUpdateCalls" runat="server"></asp:TextBox>
<%--                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtUpdateCalls" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgUpdateCCMCSettings">&nbsp;</asp:RequiredFieldValidator>--%>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Client Regestration<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Client Regestration" ID="txtUpdateClientRegistrations" runat="server"></asp:TextBox>
<%--                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtUpdateClientRegistrations" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgUpdateCCMCSettings">&nbsp;</asp:RequiredFieldValidator>--%>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Meating<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Meatings" ID="txtUpdateMeating" runat="server"></asp:TextBox>
<%--                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtUpdateMeating" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgUpdateCCMCSettings">&nbsp;</asp:RequiredFieldValidator>--%>
                                        </div>
                                        </div>

                                    <div class="form-group row">
                                        <div class="col-sm-6">
                                            <label class="col-form-label">Conversions<span class="text-danger">*</span></label>
                                            <asp:TextBox class="form-control" type="text" placeholder="Conversions" ID="txtUpdateConversions" runat="server"></asp:TextBox>
<%--                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtUpdateConversions" ErrorMessage="Status Name Required." Display="Dynamic" ValidationGroup="vgUpdateCCMCSettings">&nbsp;</asp:RequiredFieldValidator>--%>
                                        </div>
                                        </div>
                                    

                                      


                                    <div class="text-center py-3">

                                        <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnUpdateCCMCSettings" OnClick="btnUpdateCCMCSettings_Click" runat="server" Text="Update"></asp:Button>
                                        <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">Cancel</button>
                                    </div>

                                </div>
                            </div>
                    
                </div>

            </div>
            <!-- modal-content -->
        </div>
        <!-- modal-dialog -->
    </div>

                   
   </div>
   </div>

                     </ContentTemplate>
                </asp:UpdatePanel>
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

        function openModalld() {
            jQuery.noConflict();
            console.log("I am In Side Update Function");
            $("#updateccmcsettingsModel").modal('show');

        }
       

        function CloseUpdateStatusModal() {
            jQuery.noConflict();
            console.log("I am In Side");
            setTimeout(function () {

                $("#updateccmcsettingsModel").modal('hide');
                window.location.href = "/Portals/Configurations/CCMCSettings.aspx";
            }, 2000);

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
