<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="CRM.Portals.Profile.MyProfile" %>


<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                <div class="col  p-0">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-info"></i>
                        </span>My Profile </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">My Profile</li>
                    </ul>
                </div>
            </div>

            <div class="page-header pt-3 mb-0 ">
                <div class="row">
     <%--               <div class="col">
                        <div class="dropdown">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false">Propose Times </a>
                            <div class="dropdown-menu">
                                <a class="dropdown-item" href="#">Recently Viewed</a>
                                <a class="dropdown-item" href="#">Items I'm following</a>
                                <a class="dropdown-item" href="#">All Activity</a>
                                <a class="dropdown-item" href="#">All Closed Activity</a>
                                <a class="dropdown-item" href="#">All Open Activity</a>
                                <a class="dropdown-item" href="#">My Activity</a>
                            </div>
                        </div>
                    </div>--%>
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">
                        </ul>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">

                        <div class="card-body">
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="profile-view">
                                        <div class="profile-img-wrap">
                                            <div class="profile-img">
                                                <a href="#">
                                                    <asp:Image runat="server" ID="imgMenu" alt="profile" />

                                                </a>
                                            </div>
                                        </div>
                                        <div class="profile-basic">
                                            <div class="row">
                                                <div class="col-md-5">
                                                    <div class="profile-info-left">
                                                        <h3 class="user-name m-t-0 mb-0" id="hdrName" runat="server">Name</h3>
                                                        <h4 class="user-name m-t-0 mb-0 text-muted" id="hdrEmail" runat="server">Email</h4>
                                                        <%--<h6 class="text-muted">UI/UX Design Team</h6>--%>
                                                        <small class="text-muted" id="hdrDesignation" runat="server">Designation</small>
                                                        <%--<div class="staff-id">Employee ID : FT-0001</div>--%>
                                                        <div class="small doj text-muted">
                                                            <h6 class="text-muted" runat="server" id="hrdJoinDate"></h6>
                                                        </div>

                                                    </div>
                                                </div>
                                                <div class="col-md-7">
                                                     <asp:HiddenField runat="server" ID="hdnTeamId" />
                                                     <asp:HiddenField runat="server" ID="hdnRoleId" />
                                                    <ul class="personal-info">
                                                        <li>
                                                            <div class="title">First Name:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtfname" class="form-control"></asp:TextBox></div>
                                                        </li>
                                                        <li>
                                                            <div class="title">Last Name:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtlname" class="form-control"></asp:TextBox></div>
                                                        </li>
                                                        <li>
                                                            <div class="title">Phone:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtPhone" class="form-control"></asp:TextBox></div>
                                                        </li>
                                                        <li>
                                                            <div class="title">Whatapp:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtWhatapp" class="form-control"></asp:TextBox></div>
                                                        </li>
                                                        <li>
                                                            <div class="title">Designation:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtdesignation" class="form-control"></asp:TextBox>
                                                            </div>
                                                        </li>
                                                        <li>
                                                            <div class="title">Company:</div>
                                                            <div class="text">
                                                                <asp:TextBox runat="server" id="txtCompany" class="form-control"></asp:TextBox></div>
                                                        </li>
                                                        <li>
                                                            
                                                            <div class="staff-msg pull-right">
                                                                <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnUpdateManageTeam" runat="server" Text="Update" OnClick="btnUpdateProfile_Click" ValidationGroup="vgUpdateManageTeam"></asp:Button>&nbsp;&nbsp;
                                                                <%--<asp:Button class="btn btn-custom" onclick="btnUpdateProfile_Click" id="btnUpdate" runat="server" Text="Update"></asp:Button>--%>

                                                            </div>
                                                        </li>
                                                        <%-- <li>
                                                            <div class="title">Address:</div>
                                                            <div class="text"><input runat="server" id="txtAddress" /></div>
                                                        </li>--%>
                                                        <%--<li>
                                                            <div class="title">Gender:</div>
                                                            <div class="text">Male</div>
                                                        </li>--%>
                                                        <%-- <li>
                                                            <div class="title">Reports to:</div>
                                                            <div class="text">
                                                                <div class="avatar-box">
                                                                    <div class="avatar avatar-xs">
                                                                        <img src="assets/img/profiles/avatar-16.jpg" alt="">
                                                                    </div>
                                                                </div>
                                                                <a href="profile.html">Jeffery Lalor
																</a>
                                                            </div>
                                                        </li>--%>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <%--<div class="pro-edit"><a data-target="#profile_info" data-toggle="modal" class="edit-icon" href="#"><i class="fa fa-pencil"></i></a></div>--%>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>

            </div>
            <!-- /Page Content -->

        </div>
        <!-- /Page Wrapper -->

    </div>
    <!-- /Main Wrapper -->
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>
    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>


    <script src="../../assets/plugins/bootstrap-datepicker/flatpickr.min.js"></script>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
