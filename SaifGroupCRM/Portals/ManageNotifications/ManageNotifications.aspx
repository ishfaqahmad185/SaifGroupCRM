<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master"  AutoEventWireup="true" CodeBehind="ManageNotifications.aspx.cs" Inherits="CRM.Portals.ManageNotifications.ManageNotifications" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <!-- Page Content -->
    <!-- Datatable CSS -->
    <style>
         tr{
            cursor:pointer !important
        }
        tbody tr:hover {
          background-color: #eeeeaa;
        }
    </style>
    <div class="page-wrapper">
        <div class="content container-fluid">
            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msgNotification" runat="server" />

                </div>
            </div>

            <div class="crms-title row bg-white">
                <div class="col ">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-bell"></i>
                        </span>Notifications</h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="/ManageNotifications/ManageNotifications.aspx">Notifications</a></li>
                        <li class="breadcrumb-item active">Notifications</li>
                    </ul>
                </div>
            </div>
              <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <hr />
                       

                                <asp:Repeater ID="RepeaterNotifications"   runat="server">
                                    <HeaderTemplate>
                                        <table class="table  table-nowrap custom-table mb-0 " id="example">
                                            <thead>
                                                <tr>

                                                    <th>Notification Text</th>
                                                    <th class="largeDevicesShowOnly">Notification Type</th>
                                                    <th>Notification Date</th>
                                                    

                                                        </tr>
                                            </thead>
                                    </HeaderTemplate>

                                    <ItemTemplate>

                                        <tr  onclick="ReadNotifications('<%# Eval("NotificationId")  %>','<%# Eval("NotificationType")  %>')" class='<%# FormatColorRow(Convert.ToBoolean(DataBinder.Eval(Container.DataItem,"isAdminRead")),Convert.ToBoolean(DataBinder.Eval(Container.DataItem,"isRead"))) %>'>

                                           
                                            <%--<td><%# DataBinder.Eval(Container.DataItem,"LastName") %></td>--%>

                                            <td class="text-wrap">
                                                
                                                <%# Eval("NotificationMessage").ToString().Replace("#Client#",Eval("ClientName").ToString()).Replace("#ActivityOn#",Eval("AssignONUser").ToString()).Replace("#ActivityBy#",Eval("AssignByUser").ToString()) %> </td>
                                            <td class="largeDevicesShowOnly"><%# Eval("NotificationType") %> </td>

                                            <td><%# Convert.ToDateTime(Eval("CreatedAt")).ToString("dd-MMM-yyyy hh:mm tt") %></td>
                                         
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
        <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>
    <script type="text/javascript">
const { swal } = require("../../assets/global/plugins.bundle");


        function ReadNotifications(id, type) {

            jQuery.noConflict();
            $.ajax({
                type: "POST",
                url: "ManageNotifications.aspx/ReadNotification",
                data: "{'followupId': '" + id + "'}",
                contentType: "application/json; charset=utf-8",
                datatype: "json",
                success: function (msg) {
                    console.log(msg);
                    var result = msg.d;
                    console.log(result);
                    if (result === "true") {

                        if (type === "Client") {
                            window.location.href = "/Portals/Clients/Clients.aspx"
                        }
                        else {
                            window.location.href = "/Portals/FollowUps/FollowUps.aspx"
                        }
                    }
                    else {
                        swal({
                            title: 'Somethings went wrongs!',
                            icon: 'error'
                        });
                    }

                }




            });
            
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
    </script>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
