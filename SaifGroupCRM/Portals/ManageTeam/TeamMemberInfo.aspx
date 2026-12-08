<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="TeamMemberInfo.aspx.cs" Inherits="CRM.Portals.ManageTeam.TeamMemberInfo" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">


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
            </div>
            <!-- /Page Header -->
            <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <hr />
                            <div class="table-responsive">

                                <asp:Repeater ID="RepeaterTeamMemberInfo" OnItemCommand="RepeaterTeamMemberInfo_ItemCommand" runat="server">
                                    <HeaderTemplate>
                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>
                                            <thead>
                                                <tr>

                                                    <th>Name</th>
                                                    <th>Phone Number</th>
                                                    <th>Designation</th>
                                                    <th>Role Name</th>
                                                    <th>IsSuperUser</th>
                                                </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr>

                                            <td>
                                                <asp:LinkButton runat="server" ID="lnkUserClick" CommandArgument='<%# Eval("TeamId")%>' CommandName="clientdetail">
                                                <span class="person-circle-a person-circle"><%# Eval("FirstName").ToString().Substring(0,1) %><%# Eval("LastName").ToString().Substring(0,1)  %> </span>
                                                <%# Eval("FirstName") %> <%# Eval("LastName") %>
                                                    </asp:LinkButton> 
                                            </td>


                                            <td><%# Eval("PhoneNo") %> </td>
                                            <td><%# Eval("Designation") %> </td>

                                            <td><%# Eval("RoleName") %></td>
                                            <td><%# (Convert.ToBoolean(Eval("IsSuperUser"))==true)?"Yes":"No" %></td>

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
