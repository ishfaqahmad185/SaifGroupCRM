<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="InventoryData.aspx.cs" Inherits="CRM.Portals.Inventory.InventoryData" %>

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
                            <i class="fa fa-eye"></i>
                        </span>Inventory </h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Inventory</li>
                    </ul>
                </div>
            </div>

            <div class="page-header pt-3 mb-3 ">
                <div class="row">

                    <div class="col " runat="server" id="divInventory">
                        <div class="dropdown smallDevicesShowOnly">
                            <a class="dropdown-toggle recently-viewed" href="#" role="button" data-toggle="dropdown" aria-expanded="false"><i class="fa fa-tasks"></i><span class="">Actions</span></a>
                            <div class="dropdown-menu" style="">
                                <asp:LinkButton CssClass="btn btn-primary text-left text-white w-100" href="../../Portals/Inventory/InventoryData.aspx" runat="server" ID="lnkTeamList"><i class="fa fa-eye"></i> View All Inventory</asp:LinkButton>


                                <asp:LinkButton CssClass="btn btn-light text-left  w-100 " href="../../Portals/Inventory/Inventory.aspx" runat="server" ID="lnkAssignTeamMember"><i class="fas fa-warehouse"></i>  Import Inventory From Excel</asp:LinkButton>
                            </div>
                        </div>
                        <asp:LinkButton CssClass="btn btn-primary largeDevicesShowOnly" href="../../Portals/Inventory/InventoryData.aspx" runat="server" ID="btnTeamList"><i class="fa fa-eye"></i> View All Inventory</asp:LinkButton>


                        <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Inventory/Inventory.aspx" runat="server" ID="btnAssignTeamMember"><i class="fas fa-warehouse"></i>  Import Inventory From Excel</asp:LinkButton>


                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                            <h3><span id="spanInventoryData" runat="server"></span>Inventory Data</h3>
                            <hr />
                            <div class="table-responsive">
                                     <div class="row">
                                         <div class="col-sm-12">
                                  <asp:ValidationSummary class="alert alert-danger" runat="server" ValidationGroup="assignGroup" ID="ValidationSummary2" DisplayMode="BulletList"
                                        HeaderText="You must enter a value in the following fields:"
                                        Font-Names="verdana"
                                        Font-Size="12" />
                                             </div>
                                        <div class="col-sm-4">
                                            <label class="col-form-label">
                                                Select Project
                                            </label>
                                            <asp:DropDownList CssClass="form-control custom-control"  runat="server" ID="ddlselectproject" OnSelectedIndexChanged="ddlselectproject_SelectedIndexChanged" AutoPostBack="true">

                                            </asp:DropDownList>
                                        </div>

                                        <div class="col-sm-4">
                                            <label class="col-form-label">
                                                Select Floor
                                            </label>
                                          <%-- <asp:TextBox OnTextChanged="floor_TextChanged"  type="text" class="form-control"  placeholder="Search Floor" runat="server" ID="txtselectfloor" />--%>

                                             <asp:DropDownList name="SelectFloor" ID="ddlSelectfloor" OnSelectedIndexChanged="ddlSelectfloor_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                                 
                                            </asp:DropDownList>
                                        </div>
                                             

                                        <div class="col-sm-4">
                                            <label class="col-form-label">
                                                Select Status
                                            </label>
                                            <%--<asp:TextBox type="text" class="form-control"  placeholder="Search Status" runat="server" ID="txtSelectstatus" />--%>
                                           <asp:DropDownList name="SelectStatus" ID="ddlselectstatus" OnSelectedIndexChanged="ddlselectstatus_SelectedIndexChanged" AutoPostBack="true" runat="server" CssClass="form-control">
                                                </asp:DropDownList>
                                        </div>
                                      <%--   <div class="col-sm-2 text-center">
                                     <label class="col-form-label">
                                            
                                     </label>
                                    <asp:LinkButton runat="server" ID="btnViewAllInventory" ValidationGroup="assignGroup" OnClick="btnViewAllInventory_Click" CssClass="btn bg-gradient-primary text-center text-white mt-4-5 " ><i class="fa fa-user"></i>View Inventory</asp:LinkButton>
                                        </div>--%>
                                            </div>
                                
                                         <hr />
                                  <asp:UpdatePanel runat="server" ID="upAssignTo">
                                        <ContentTemplate>
                                              <div class="form-group row">
                                <div class="col-sm-12">
                                  
                                               

                                        <asp:GridView  ID="RepeaterInventoryData"  runat="server" AutoGenerateColumns="false" OnRowCommand="RepeaterInventoryData_RowDataBound"  CssClass="table table-striped table-bordered table-hover  datatable" ForeColor="#333333">
                                            <AlternatingRowStyle BackColor="White" />
                                            <Columns>
                                                <asp:TemplateField >
                                                    <HeaderTemplate>
                                                        <asp:CheckBox runat="server" ID="CheckBox1" CssClass="checkBox1"  OnCheckedChanged="chckchanged" AutoPostBack="true" />
                                                    </HeaderTemplate>
                                                    <ItemTemplate>
                                                        <asp:CheckBox runat="server" ID="CheckBox2" CssClass="checkBox2" OnCheckedChanged="chckchanged2" AutoPostBack="true" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="S#">
                                                    
                                                    <ItemTemplate>
                                                         <asp:HiddenField runat="server" ID="hdnInventoryId" value='<%#  Eval("InventoryId")   %>'/>
                                                        <%#  Eval("SNo")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Project">
                                                    <ItemTemplate><%#  Eval("CompanyName")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="floor">
                                                    <ItemTemplate><%#  Eval("floor")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Unit">
                                                    <ItemTemplate><%#  Eval("Unit")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Rate">
                                                    <ItemTemplate><%#  Eval("Rate")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Down payment">
                                                    <ItemTemplate><%#  Eval("Down_payment")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Installment">
                                                    <ItemTemplate><%#  Eval("Installment")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Status">
                                                    <ItemTemplate><%#  Eval("Status")   %></ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Action">
                                                    <ItemTemplate>
                                                        <div class="dropdown dropdown-action">                                                    <a href="#" class="action-icon dropdown-toggle" data-toggle="dropdown" aria-expanded="false"><i class="material-icons">more_vert</i></a>                                                    <div class="dropdown-menu dropdown-menu-right">                                                        <%-- <asp:LinkButton class="dropdown-item" runat="server" CommandName="editinventorydata" CommandArgument='<%# Eval("InventoryId") %>' Text="Edit  InventoryData">Edit This InventoryData</asp:LinkButton>--%>                                                        <asp:LinkButton class="dropdown-item text-info" runat="server" CommandName="updatestatus" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1|| Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]) == 2|| Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]) == 3)?true:false %>' CommandArgument='<%#Eval("InventoryId") %>'><i class="fa fa-refresh"></i> Update InventoryData Status</asp:LinkButton>                                                         <asp:LinkButton class="dropdown-item text-danger" runat="server" CommandName="deleteinventry" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1)?true:false %>' CommandArgument='<%# Eval("InventoryId") %>'><i class="fa fa-trash-o"></i> Delete This InventoryData</asp:LinkButton>                                                                                                          </div>                                                </div>
                                                        </ItemTemplate>
                                                </asp:TemplateField>
                                                  
                                           
                                            </Columns>
                                        </asp:GridView>

                                  
                                    
                                 
                                </div>
                                                  <div class="col-sm-12 float-right">
                                                      <asp:LinkButton runat="server" CssClass="btn btn-lg btn-danger float-right" ID="btnDeleteBulk" OnClick="btnDeleteBulk_Click" Visible='<%# (Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"])==1)?true:false %>'><i class="fa fa-trash-o"></i> Delete Bulk Inventry</asp:LinkButton>
                                                  </div>
                               
                                   </div>
                                  </ContentTemplate>
                                    </asp:UpdatePanel>  
                                      
                            
                            </div>
                        </div>
                    </div>
                </div>




            </div>
         









            <div class="modal right fade" id="updatestatuss" tabindex="-1" role="dialog" aria-modal="true">
                <div class="modal-dialog" role="document">
                    <button type="button" class="close md-close" data-dismiss="modal" aria-label="close"><span aria-hidden="true">&times;</span></button>
                    <div class="modal-content">

                        <div class="modal-header">
                            <h4 class="modal-title text-center">InventoryData Status Update 
                            </h4>
                            <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                        </div>

                        <div class="modal-body">
                            <asp:UpdatePanel ID="updatepanel3" runat="server">
                                <ContentTemplate>
                                    <div class="row ">
                                        <div class="col-sm-12">
                                            <uc:msg ID="uc_msgUpdateInventoryDataStatus" runat="server" />
                                        </div>
                                    </div>



                                    <div class="row ">
                                        <div class="col-sm-12 ">



                                            <asp:ValidationSummary class="alert alert-danger" runat="server" ID="validationsummary1" DisplayMode="bulletlist"
                                                HeaderText="you must enter a value in the following fields:"
                                                Font-Names="verdana"
                                                Font-Size="12" />
                                        </div>




                                    </div>

                                    <div class="row">
                                        <asp:HiddenField runat="server" ID="hdnupdatestatusinventoryid" />
                                        <div class="col-md-12">
                                            <div class="form-group row">
                                                <div class="col-sm-6">
                                                    <label class="col-form-label">Project</label>
                                                    <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter Project Name" ID="updatetxtproject" runat="server"></asp:TextBox>
                                                </div>

                                                <div class="col-sm-4">
                                                    <label class="col-form-label">SNO</label>
                                                    <asp:TextBox class="form-control" ReadOnly="true" type="number" ID="updatetxtsno" runat="server"></asp:TextBox>
                                                </div>



                                            </div>

                                        </div>

                                        <div class="form-group row">
                                            <div class="col-sm-4">
                                                <label class="col-form-label">Floor</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter the Floor" ID="updatetxtfloor" runat="server"></asp:TextBox>


                                            </div>

                                            <div class="col-sm-4">
                                                <label class="col-form-label">Unit</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter the Unit" ID="updatetxtunit" runat="server"></asp:TextBox>


                                            </div>

                                            <div class="col-sm-4">
                                                <label class="col-form-label">Size(sq_ft)</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter Size in squrefeet" ID="updatetxtsizesqurefeet" runat="server"></asp:TextBox>


                                            </div>


                                        </div>
                                        <div class="form-group row">
                                            <div class="col-sm-4">
                                                <label class="col-form-label">Rate</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter the Rate" ID="updatetxtrate" runat="server"></asp:TextBox>


                                            </div>

                                            <div class="col-sm-4">
                                                <label class="col-form-label">Down Payment</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter the DownPayment" ID="updatetxtdownpayment" runat="server"></asp:TextBox>


                                            </div>

                                            <div class="col-sm-4">
                                                <label class="col-form-label">Installment</label>
                                                <asp:TextBox class="form-control" ReadOnly="true" type="text" placeholder="Enter the Installment" ID="updatetxtinstallment" runat="server"></asp:TextBox>


                                            </div>


                                        </div>
                                        <div class="form-group row">
                                            <div class="col-sm-6">
                                                <label class="col-form-label">Inventory OldStatus</label>
                                                <asp:TextBox class="form-control" name="inventoryoldstatus" runat="server" ID="txtoldstatusinventory" ReadOnly="true" type="text"></asp:TextBox>
                                            </div>
                                            <div class="col-sm-6">
                                                <label class="col-form-label">Inventory NewStatus</label>
                                                <asp:DropDownList name="inventorynewstatus" ID="ddlnewinventorystatus" runat="server" CssClass="form-control">
                                                    <asp:ListItem Value="-select-" Enabled="true">-select-</asp:ListItem>
                                                    <asp:ListItem Value="EOI">EOI</asp:ListItem>
                                                    <asp:ListItem Value="Token Received">Token Received</asp:ListItem>
                                                    <asp:ListItem Value="Sold">Sold</asp:ListItem>
                                                    <asp:ListItem Value="Available">Available</asp:ListItem>
                                                </asp:DropDownList>

                                            </div>

                                        </div>


                                        <div class="col-sm-6">
                                            <div class="text-center py-3">
                                                <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnupdatestatus" OnClick="btnupdatestatus_click" runat="server" Text="update"></asp:Button>
                                                <button type="button" class="border-0 btn btn-secondary  btn-rounded" data-dismiss="modal">cancel</button>
                                            </div>
                                        </div>




                                    </div>

                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>


                    </div>

                </div>
            </div>





            <!--Deal details Modal -->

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



            <script src="../../assets/js/jquery-3.5.0.min.js"></script>
            <!-- Bootstrap Core JS -->

            <script src="../../assets/js/bootstrap.min.js"></script>
            <script type="text/javascript">




                $(document).ready(function () {



                    $(".numbers").each(function () {


                        $(this).text($(this).text().replace(/(\d)(?=(\d\d\d)+(?!\d))/g, "$1,"))

                    });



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

                function openUpdateInventoryDataStatusModal() {

                    $("#updatestatuss").modal('show');
                    alert("hello");

                }



                function CloseUpdateInventoryDataStatusModal() {
                    setTimeout(function () {

                        $("#updatestatuss").modal('hide');
                        window.location.href = "/Portals/Inventory/InventoryData.aspx";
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

                $(function () {
                    $("input[type=text]").keypress(function () {
                        alert("Wow; Its Work!.")
                    });
                });
            

            </script>

          
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
