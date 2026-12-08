<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="UnAssignLeads.aspx.cs" Inherits="CRM.Portals.Clients.UnAssignLeads" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
  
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
                        </span>Un Assign Leads </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Un Assign Leads</li>
                    </ul>
                </div>
            </div>

            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
         
            </div>
            <!-- /Page Header -->

            <!-- Content Starts -->
            <div class="row" id="divMyClients">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-lg-6">
                                    <h3><span id="spanClientName" runat="server"></span><span runat="server" id="spnTitle"></span></h3>
                                </div>
                               
                            </div>

                            <hr />
                            <div class="table-responsive">
                                
                                <asp:Repeater ID="Repeater1"  runat="server">

                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>
                                            <thead>
                                                <tr>


                                                    <th>Created At</th>
                                                    <th>Page Name</th>
                                                    <th>Form Name</th>


                                                    <th>ClientName</th>
                                                    <th>Phone No</th>
                                                    <th>Status</th>
                                                    <th runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="new")?true:false %>'>Actions</th>

                                                   
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>
                                            <td class="text-wrap"><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd MMMM, yyyy hh:mm tt") %></td>
                                            <td class="text-wrap"><%# Eval("PageName") %></td>
                                            <td class="text-wrap"><%# Eval("FormName") %></td>
                                            <td class="text-wrap"><%# Eval("DisplayName") %></td>
                                            <td class="text-wrap"><%# Eval("ClientContact") %></td>
                                            <td class="text-wrap">
                                                <span runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="new")?true:false %>'>New Leads</span>
                                                <span runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="total")?true:false %>'>Total Leads</span>
                                                <span runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="lost")?true:false %>'>Lost Leads</span>
                                                <span runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="success")?true:false %>'>Success Leads</span>

                                            </td>
                                            <td class="text-wrap" runat="server" visible='<%#(HttpContext.Current.Request.QueryString["data-id"]=="new")?true:false %>'><a class="btn btn-info text-white" onclick="GetAssignData('<%# Eval("ClientId") %>','<%# Eval("DisplayName") %>','<%# Eval("ClientContact") %>')">AssignNow</a></td>
                                           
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
            </div>
         </div>

     <div class="modal  fade AssignLeadToUser" id="AssignLeadToUser" role="dialog">
        <div class="modal-dialog" role="document">
            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
            <div class="modal-content " >

                <div class="modal-header">
                    <h4 class="modal-title text-center">Assign Leads</h4>
                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                </div>

                <div class="modal-body ">
                      
                           
                    <div class="for-group row">
                        <div class="col-sm-12">
                          <asp:HiddenField runat="server" ID="hdnClientId"  />
                        </div>
                        </div>
                        <div class="for-group row ">
                        <div class="col-sm-12">
                            <input type="text" readonly class="form-control" id="ClientName" />
                        </div>
                             </div>
                        <div class="for-group row mt-2" >
                         <div class="col-sm-12">
                            <input type="text" readonly class="form-control" id="ClientPhoneNo" />
                        </div>
                    </div>
                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                        <ContentTemplate>
                    <div class="for-group row mt-2" >
                         <div class="col-sm-12">
                            <asp:DropDownList runat="server" CssClass="form-control custom-control" ID="ddlAssignTo"></asp:DropDownList>
                        </div>
                    </div>
                             <div class="form-group row mt-2">
                                <div class="col-sm-12">
                                    <uc:msg runat="server" ID="uc_msgAssignTo" />
                                </div>
                            </div>
                    <div class="for-group row mt-2" >
                         <div class="col-sm-12 float-right">
                         <button type="button" class="btn btn-danger float-right" data-dismiss="modal" aria-label="Close"><i class="fa fa-cancel"></i> Cancle</button>

                            <asp:LinkButton runat="server" ID="btnAssignClient" OnClick="btnAssignClient_Click" CssClass="btn btn-primary float-right mr-2"><i class="fa fa-user "></i> Assign Now</asp:LinkButton>
                        </div>
                    </div>
                    

</ContentTemplate>
                          </asp:UpdatePanel>
                </div>


            </div>

        </div>
        <!-- modal-content -->
    </div>
      <script src="../../assets/js/jquery-3.5.0.min.js"></script>
    
    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>
 
    <script type="text/javascript">

        function GetAssignData(clientId,clientName,PhoneNo) {
            jQuery.noConflict();
            
            $(".modal-body input:hidden").val(clientId);
            $("#ClientName").val(clientName);
            $("#ClientPhoneNo").val(PhoneNo);
            $("#AssignLeadToUser").modal('show');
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
            <!-- /Content End -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
