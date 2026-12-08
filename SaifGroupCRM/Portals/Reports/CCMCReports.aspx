<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" AutoEventWireup="true" CodeBehind="CCMCReports.aspx.cs" Inherits="SaifGroupCRM.Portals.Reports.CCMCReports" %>
<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg"  %>
<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
<%--<%@ Register Assembly="BasicFrame.WebControls.BasicDatePicker" Namespace="BasicFrame.WebControls" TagPrefix="BDP" %>--%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    

    <style>
        .radio-inline {
            position: relative;
            display: inline-block;
            padding-left: 20px;
            margin-bottom: 0;
            font-weight: 400;
            vertical-align: middle;
            cursor: pointer;
            border-collapse: separate
        }
        .radio {
  flex: 1 0 auto;
  display: flex;
  flex-direction: column;
  align-items: center;
}
        .w-20 {
  width: 20% !important;
}

        .modal-dialog {
  max-width: 75% !important;
  margin: 1.75rem auto;
}
    </style>
     <div class="page-wrapper">
        <div class="content container-fluid">
           

            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-happy-itmeo text-white mr-2">
                           <i class="fa fa-file" aria-hidden="true"></i>

                        </span>CCMC Reports</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="#">Reports </a></li>
                        <li class="breadcrumb-item active"><a href="CCMCReports.aspx"><i class="fa fa-file" aria-hidden="true"></i>
 CCMC Reports</a></li>
                    </ul>
                </div>
            </div>
            
            
            <asp:UpdateProgress ID="UpdateProgress1" runat="server" AssociatedUpdatePanelID="UpdatePanel9">
                <ProgressTemplate>
                    <uc1:ProgressBar runat="server" ID="ProgressBar" />
                </ProgressTemplate>
            </asp:UpdateProgress>

            <asp:UpdatePanel runat="server" ID="UpdatePanel9" UpdateMode="Conditional">
                <ContentTemplate>
                    <div class="row">
                <div class="col-sm-12">
                    <uc:msg runat="server" ID="uc_msg" />
                </div>
            </div>
                      <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-lg-6">
                                    <label class="control-label">Select Team</label>
                                    <asp:DropDownList runat="server" CssClass="custom-select" ID="ddlTeamId" >
                                        <asp:ListItem Value="-1">--Select--</asp:ListItem>
                                    </asp:DropDownList>
                                </div> 
                                 
                                <div class="col-lg-6 ">
                                    <label class="control-label">Report Type</label>
                                    <asp:DropDownList runat="server" ID="ddlReportType" OnSelectedIndexChanged="ddlReportType_SelectedIndexChanged" AutoPostBack="true" CssClass="custom-select">
                                        <asp:ListItem Selected="True" Value="-1" Text="--Select--"></asp:ListItem>
                                        <asp:ListItem Value="1"  Text="Today"></asp:ListItem>
                                        <asp:ListItem Value="2"  Text="Yesterday"></asp:ListItem>
                                        <asp:ListItem Value="3"  Text="Current Week"></asp:ListItem>
                                        <asp:ListItem Value="4"  Text="Last Week"></asp:ListItem>
                                        <asp:ListItem Value="5"  Text="Current Month"></asp:ListItem>
                                        <asp:ListItem Value="6"  Text="Last Month"></asp:ListItem>
                                        <asp:ListItem Value="7"  Text="Custom Date"></asp:ListItem>
                                    </asp:DropDownList>

                                  
                                </div>
                                
                            </div>
                            <div class="row mt-2" runat="server" id="divCustomDate">
                                <div class="col-sm-6">
                                    <label class="control-label">From Date</label>
                                    <asp:TextBox runat="server" ID="txtFromDate" CssClass="form-control" TextMode="Date"></asp:TextBox>
                                
                                </div>
                                 <div class="col-sm-6">
                                    <label class="control-label">To Date</label>
                                    <asp:TextBox runat="server" ID="txtToDate" CssClass="form-control" TextMode="Date"></asp:TextBox>

                                    <%-- <BDP:BasicDatePicker ReadOnly="true" AutoPostBack="true" ShowTodayButton="false" runat="server"  ID="txtToDate" TextBoxStyle-CssClass="textbox1" Enabled="true" ShowNoneButton="false">
                                <TextBoxStyle CssClass="form-control w-75" />
                            </BDP:BasicDatePicker>--%>
                            

                                </div>
                            </div>
                            <div class="row mt-2">
                                <div class="col-sm-12">
                                    <asp:LinkButton runat="server" ID="btnClear" OnClick="btnClear_Click" CssClass="btn bg-gradient-warning btn-rounded float-right w-20 m-2"  ><i class="fa fa-eraser"></i> Clear</asp:LinkButton>
                                    <asp:LinkButton runat="server" ID="btnSearchReport" OnClick="btnSearchReport_Click" CssClass="btn btn-primary btn-rounded float-right w-20 m-2"  ><i class="fa fa-search"></i> Search</asp:LinkButton>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
                    <div class="row "id="DivIdToPrint">
                        <div class="col-sm-12">


             <div class="row">
                <div class="col-sm-12" id="divTotalTarget" runat="server"> 
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-sm-12" >
                                    <h3>Total Target </h3>
                                  
                                        <table class="table table-striped table-nowrap custom-table mb-0 " id="example">
                                            
                                            <thead>
                                                <tr>
                                                   <th></th>
                                                    <th>Calls</th>                                             
                                                    <th>Client Registrations</th>
                                                    <th>Meating</th>
                                                    <th>Conversions</th>
                                                   <th></th>
                                                </tr>
                                            </thead>
                             

                                        <tr>
                                            <td></td>
                                            <td>
                                            
                                             <span id="spnCalls" runat="server" ></span> 
                                            </td> 
                                            <td>
                                            
                                             <span id="spnClientsRegistration" runat="server" ></span> 
                                            </td>

                                            <td>
                                            
                                             <span id="spnMeating" runat="server" ></span> 
                                            </td>
                                             <td>
                                            
                                             <span id="spnConversions" runat="server" ></span> 
                                            </td>
                                           
                                       
                                         <td></td>
                                        </tr>

                                    
                                        </table>
                                
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-sm-12">
                    <div class="card">
                        <div class="card-body">
                            <div class="row">
                                <div class="col-sm-12" id="divCCMCTable" runat="server">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
                            
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-12">
                            <button class="btn btn-primary" onclick="printDiv()"><i class="fa fa-print"></i> Print</button>
                        </div> 
                       
                    </div>

                </ContentTemplate>
            </asp:UpdatePanel>
         
          
      

        </div>
           </div>

     <div class="modal   " id="FollowupDetail" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" role="dialog" aria-modal="true">
         <div class="modal-dialog w-75 modal-dialog-scrollable" role="document">
             <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
             <div class="modal-content ">

                 <div class="modal-header">
                     <h4 class="modal-title text-center">Add Task</h4>
                     <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                 </div>

                 <div class="modal-body">
                  
                     <div class="row">
                         <div class="col-sm-12 " id="divFollowupDetail">

                         </div>
                     </div>



                 </div>


             </div>

         </div>
         <!-- modal-content -->
     </div>
   
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
        <script src="//cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <script type="text/javascript">
      function printDiv() {

          var divToPrint = document.getElementById('DivIdToPrint');

          var newWin = window.open('', 'Print-Window');

          newWin.document.open();

          newWin.document.write('<html><body onload="window.print()">' + divToPrint.innerHTML + '</body></html>');

          newWin.document.close();

         

      }

      function GetFollowUpData(data,type, teamId, formDate, toDate) {
          console.log("Data :" + data + " Type :" + type + " TeamId :" + teamId + "FromDate :" + formDate + "ToDate :" + toDate);
          if (data == 0) {
              Swal.fire('Warning', 'Zero record found', 'warning');
          } else
          {
              $.ajax({
                  type: "POST",
                  url: "CCMCReports.aspx/GetAllFollowUpData",
                  data: JSON.stringify({Type: type, TeamId: teamId, FormDate: formDate, ToDate: toDate}),
                  contentType: "application/json; charset=utf-8",
                  datatype: "json",
                  success: function (msg) {
                      console.log("Testing Data");
                      console.log(msg);
                      var result = JSON.parse(msg.d);
                      console.log(result);
                      var html = "";

                      if (type == 'Calls' || type == 'Meetings') {

                          html += '<table class="table table-inverse">';
                          html += '<thead>';
                          html += '<tr>';
                          html += '<td>Followup Detail</td>';
                          html += '<td>Cleint Name</td>';
                          html += '<td>Followup Date/Time</td>';
                          html += '<td>Followup Type</td>';
                        
                          html += '<td>Team Member</td>';
                          html += '</tr>';
                          html += '</thead>';
                          html += '<tbody>';
                          $.each(result, function (key, item) {
                              html += '<tr>';
                              html += '<td>' + item.Message+'<br />'+item.Details+'</td>';
                              html += '<td>' + item.DisplayName+'</td>';
                              html += '<td>' + item.FollowupDate + ' ' + item.FollowupTime+'</td>';

                              html += '<td>' + type + '</td>';
                              html += '<td>'+item.TeamName+'</td>';
                              html += '</tr>';
                          });
                          html += '</tbody>';
                          html += '</table>';



                      }
                      else {

                          html += '<table class="table table-inverse">';
                          html += '<thead>';
                          html += '<tr>';
                        
                          html += '<td>Cleint Name</td>';
                          html += '<td>Contact No</td>';
                          html += '<td>ClientType</td>';
                          html += '<td>CreatedAt</td>';
                          html += '<td>Report Type</td>';
                          html += '<td>Team Member</td>';
                          html += '</tr>';
                          html += '</thead>';
                          html += '<tbody>';
                          $.each(result, function (key, item) {
                              html += '<tr>';
                              
                              html += '<td>' + item.DisplayName + '</td>';
                              html += '<td>' + item.ClientContact + '</td>';
                              html += '<td>' + item.ClientType + '</td>';
                              html += '<td>' + item.CreatedAt+ '</td>';
                              html += '<td>' + type + '</td>';
                              html += '<td>' + item.TeamName + '</td>';
                              html += '</tr>';
                          });
                          html += '</tbody>';
                          html += '</table>';

                      }

                      $('#divFollowupDetail').html(html);
                      $('#FollowupDetail').modal('show');
                  },
                  error: function(msg) {

                  }
              });

          }
      }
  </script>
</asp:Content>
