<%@ Page Title="Import Clients In Bluk" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="ImportClientsInBulk.aspx.cs" Inherits="CRM.Portals.Integrations.ImportClientsInBulk" EnableEventValidation="false" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
       
    </style>
   
    <!-- Page Wrapper -->
    <div class="page-wrapper">
        <!-- Page Content -->
        <div class="content container-fluid">
            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>

            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-gradient-blue text-white mr-2">
                            <i class="fa fa-solid fa-file-excel"></i>
                        </span>Import CSV</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa fa-gears"></i> Integration </a></li>
                        <li class="breadcrumb-item active"><a href="ImportClientsInBulk.aspx"><i class="fa fa-file-csv"></i>Import CSV</a></li>
                        
                    </ul>
                </div>
            </div>

              

            <div class="row mt-3" runat="server" id="divShowData"> 
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                              <div class="row" id="rowFileInfo" runat="server">
                                <div class="col-sm-12">
                                    <span>
                                        The CSV file should have 10 columns in the exact order below:
                                    </span>
                                </div>
                                       <div class="col-md-12">
                                    <table class="table table-bordered">
                                        <tr>
                                            <th>
                                                Column Name
                                            </th>
                                            <th>
                                                Max value
                                            </th>
                                        </tr>
                                        <tr>
                                            <td>ClientFirstName</td>
                                            <td>Max 100 Characters</td>
                                        </tr> 
                                        <tr>
                                            <td>ClientLastName</td>
                                            <td>Max 100 Characters</td>
                                        </tr> 
                                        <tr>
                                            <td>DisplayName</td>
                                            <td>Max 100 Characters</td>
                                        </tr>  <tr>
                                            <td>ClientMail</td>
                                            <td>Max 100 Characters (optional)</td>
                                        </tr>  <tr>
                                            <td>ClientContact</td>
                                            <td>Max 50 Characters (Required)</td>
                                        </tr>  <tr>
                                            <td>WhatappContact</td>
                                            <td>Max 100 Characters (optional)</td>
                                        </tr>  <tr>
                                            <td>ClientMail2</td>
                                            <td>Max 100 Characters (optional)</td>
                                        </tr>  <tr>
                                            <td>ClientContact2</td>
                                            <td>Max 100 Characters (optional)</td>
                                        </tr>  <tr>
                                            <td>Address</td>
                                            <td>Max 500 Characters (optional)</td>
                                        </tr>  <tr>
                                            <td>Remarks</td>
                                            <td>Max 1000 Characters (optional)</td>
                                        </tr>
                                    </table>
                                </div>
                                  <div class="col-sm-12">
                                      Please download the <a  id="lnkDownloadFile" runat="server" download><span class="text-info font-18">sample CSV template</span></a> and follow the columns & formatting used.
                                  </div>
                            </div>


                            <hr />
                            <form method="post" >
                                <div class="form-group row">
                                    <div class="col-sm-12">

                                        <asp:FileUpload runat="server" ID="upColdCallingFile"  CssClass="form-control-file btn btn-info" />
                                    </div>
                                    <div class="col-sm-12 m-2">
                                        <asp:Button runat="server" ID="btnShowFile"  OnClick="btnShowFile_Click" CssClass="btn btn-lg bg-gradient-success w-25 widthSmallScreenOnly" Text="Show Data" />

                                    </div>


                                </div>
                                


                            </form>

                          
                            

                        </div>
                    </div>
                </div>




            </div>

            <div class="row" id="divColdCallingGrid" runat="server">
                <div class="col-md-12">
                    <div class="card mb-0">
                        <div class="card-body">
                           
                                     <div class="row m-3">
                                <div class="col-sm-12">
                                     <asp:ValidationSummary class="alert alert-danger" ValidationGroup="vgImortColdCallingData" runat="server" ID="ValidationSummary1" DisplayMode="BulletList"
                                        HeaderText="You must enter a value in the following fields:"
                                        Font-Names="verdana"
                                        Font-Size="12" />
                                </div>
                            </div>
                       
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="table-responsive">

                                        <asp:GridView ID="grvColdCalling"  OnRowDataBound="grvColdCalling_RowDataBound" runat="server" CellPadding="4" CssClass="table table-striped table-bordered table-hover  tablenowrap dataTable" ForeColor="#333333">
                                 
                                            <AlternatingRowStyle BackColor="White" />

                                        </asp:GridView>

                                    </div>
                                </div>
                                <div class="col-sm-12 mt-2">
                                    <div class="row">
                                        <div class="col-sm-9">
                                            <div class="row">
                                               
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Total</label>
                                                    <asp:TextBox runat="server" ID="txtTotalClients" ReadOnly="true" CssClass="form-control">

                                                    </asp:TextBox></div>
                                                
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Duplicate</label>
                                                    <asp:TextBox runat="server" ID="txtTotalDuplicateClients" ReadOnly="true" CssClass="form-control"></asp:TextBox></div> 
                                                <div class="col-sm-4">
                                                    <label class="col-form-label bold">Unique</label>
                                                   <asp:TextBox runat="server" ID="txtTotalNotDuplicateClients" ReadOnly="true" CssClass="form-control"></asp:TextBox></div>
                                            </div>
                                        </div>
                                        <div class="col-sm-3 ">
                                            <label class="col-form-label bold">Upload Data</label>
                                    <asp:Button runat="server" ID="btnfileUpload" ValidationGroup="vgImortColdCallingData" OnClick="btnfileUpload_Click" CssClass="btn btn-lg w-100 text-center bg-gradient-success" Text="Upload Data" />

                                        </div>
                                    </div>
                                </div>
                            </div>
                              

                        </div>
                    </div>
                </div>

            </div>
            <!-- /Page Content -->
             <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg2" runat="server" />

                </div>
            </div>
        </div>
        <!-- /Page Wrapper -->

    </div>


    <!-- /Main Wrapper -->
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
