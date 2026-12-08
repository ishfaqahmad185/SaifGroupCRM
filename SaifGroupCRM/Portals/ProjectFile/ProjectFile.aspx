<%@ Page Title="" Language="C#" Async="true"  MasterPageFile="~/Master/MasterPage.Master"  AutoEventWireup="true" EnableEventValidation="false" CodeBehind="ProjectFile.aspx.cs" Inherits="CRM.Portals.Companies.AddProjectFile"  %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>


<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
<%@ Register Src="~/UserControl/UC_Pagination.ascx" TagPrefix="uc1" TagName="UC_Pagination" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
   
    <!-- Page Wrapper -->
    
      
            <!-- Content Starts -->
      
    <div class="page-wrapper">

        <!-- Page Content -->
        <div class="content container-fluid">
            <div class="row">
                <div class="col-sm-12 m-2">
                    <uc:msg ID="uc_msg" runat="server" />

                </div>
            </div>

            <div class="crms-title row bg-white">
                <div class="col">
                    <h3 class="page-title m-0">
                        <span class="page-title-icon bg-gradient-primary text-white mr-2">
                            <i class="feather-database"></i>
                        </span>Project Files </h3>
                </div>
                <div class="col text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="../Dashboard/Dashboard.aspx">Dashboard</a></li>
                        <li class="breadcrumb-item active">Project Files</li>
                    </ul>
                </div>
            </div>


            <!-- Page Header -->
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <div class="col text-right">
                        <ul class="list-inline-item pl-0">
                            <li class="list-inline-item">
                                <a class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" id="addtask" runat="server" data-toggle="modal" data-target="#add_company">New File</a>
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
                        <div class="row mb-2">
                                <div class="col-md-2">
                                    <label class="Col-form-label">Project Name</label>
                                    </div>
                                    <div class="col-md-3 col-xl-4 ">
                                        <asp:DropDownList ID="ddlProjectIdName" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                        </asp:DropDownList>
                                    </div>


                                </div>
                        <div class="table-responsive">

                            <asp:Repeater ID="RepeaterProjectFile"  OnItemCommand="RepeaterProjectFile_ItemCommand" runat="server">
                                <HeaderTemplate>

                                    <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example" hidden>


                                        <thead>

                                            <tr>
                                                <th>File</th>
                                                <th>ProjectName</th>
                                             
                                                
                                                <th>FileName</th>
                                                <th>Description</th>

                                                <th class="text-left">Actions</th>
                                            </tr>
                                        </thead>
                                </HeaderTemplate>

                                <ItemTemplate>
                                    
                                        <tr>
                                            
                                             <td><asp:Image  src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' id="imgFileImage" style="width:80px; height:80px" runat="server" Visible='<%#  Eval("FileType").Equals("Image")?true:false %>'  />
                                               
                                                  <video id="vdFileVideo" runat="server" controls height="80" width="80" visible='<%#  Eval("FileType").Equals("Video")?true:false %>' >
                                            <source src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' />
                                                      </video>
                                                    
                                               
                                                 <%--<input src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                 <%--<asp:FileUpload  src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                    <%-- <asp:Hyperlink  NavigateUrl='<%# Eval("FileURL").ToString().Replace("~/","../../") %>'  width="80px" height="80px" visible="true" />crm</asp:Hyperlink>--%>
                                                 <%--<a src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' visible="true" width="80px" height="80px">Crm</a>--%>
                                                           
                                              <asp:Image id="imgFilePdf" runat="server" src="../../assets/img/pdf.png" style="width:80px; height:80px" visible='<%#  Eval("FileType").Equals("File (Pdf) or Word")?true:false %>' /></td>
                                            <%--<td><video src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80" height="80px" visible="true" /></td>
                                            <td><iframe src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="false"></iframe></td>
                                            <td><Source='<%# Eval ("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true"></td>--%>
                                            <%-- <td><FileUpload src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' width="80px" height="80px" visible="false"/>  </td>--%>

                                            <td>
                                                
                                                <span>
                                                    <%# Eval("CompanyName")  %>
                                                </span>

                                               
                                            </td>
                                         
                                           
                                           
                                            
                                            
                                            <td>
                                             <%# Eval("FileName")  %>	
                                            </td>
                                            <td>
                                            <span>
                                                <%# Eval ("Description")  %>
                                            </span>
                                          </td>
                                          

                                            <td class="text-right">
                                                  <asp:LinkButton runat="server" CssClass="btn btn-success" ID="LinkButton1" CommandArgument='<%# Eval("ProjectFileId")%>' CommandName="shareprojectfile"  ><i class="fa fa-whatsapp"></i> Share </asp:LinkButton>
                                                <a  class="btn btn-warning text-right" href='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' download><i class="fa fa-download"></i> Download</a>
                                                <asp:LinkButton runat="server" CssClass="btn btn-danger" ID="btnDeleteAssignTo" CommandArgument='<%# Eval("ProjectFileId")%>' CommandName="delprojectfile" Visible='<%# ((Convert.ToInt32(Eval("CreatedBy"))==Convert.ToInt32(Request.Cookies["userInfo"]["UserId"]))||((Convert.ToInt32(Request.Cookies["userInfo"]["RoleId"]))==1))?true:false %>' Text="Delete"><i class="fa fa-trash"></i> Delete</asp:LinkButton>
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
        </div>
            </div>
        
        
        <!-- /Content End -->


        <!-- Add Project File Modal start -->
        <div class="modal right fade" id="add_company" tabindex="-1" role="dialog" aria-modal="true">
            <div class="modal-dialog" role="document">
                <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                <div class="modal-content">

                    <div class="modal-header">
                        <h4 class="modal-title text-center">Add Project File</h4>
                        <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    </div>

                    <div class="modal-body">

                        <div class="row ">
                            <div class="col-sm-12">
                                <uc:msg ID="Uc_Msg2" runat="server" />
                            </div>
                        </div>
                        <div class="row ">
                            <div class="col-sm-12 ">
                                <asp:ValidationSummary ID="vsAddProjectFile" runat="server" ValidationGroup="vgAddProject" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                                    Font-Size="12" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <form method="post" enctype="multipart/form-data">
                                    <h4>Project File</h4>
                                   

                           
                                    <div class="form-group row">
                                        <div class="col-md-6">
                                            <%--<asp:FileUpload  runat="server" type="file" class="default" id="FileImgsave"/>--%>

                                            <label class="col-form-label">Organization Name <span class="text-danger"></span></label>
                                            <asp:FileUpload   runat="server" ID="upProjectFileData" class="form-control file-attached"></asp:FileUpload>
                                            <asp:RequiredFieldValidator ID="rfvProjectfiledata" runat="server" ControlToValidate="upProjectFileData"
                                                ValidationGroup="vgAddProject">&nbsp;</asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ErrorMessage="The Supportable Format is '.docx','.pdf','.mp4','.mkv',p'.jpg','.jpeg','.png'" ForeColor="Red"  ID="RegProjectFileData" runat="server" ValidationGroup="vgAddProject" ControlToValidate="upProjectFileData" ValidationExpression="^([a-zA-Z].*|[1-9].*)\.(?:(?:[dD][oO][cC][xX]?)|(?:[pP][dD][fF])|((?:[mM][pP][4])|))((?:[mM][kK][vV]|))(([pP][nN][gG]|))((?:[jJ][pP][gG]|))((?:[jJ][pP][eE][gG]|))$"></asp:RegularExpressionValidator>

                                        </div>

                                    </div>

                                    <div class="form-group row">
                                        <div class="col-md-6">
                                            <label class="Col-form-label">Project Name</label>
                                            <asp:DropDownList ID="ddlProjectId" runat="server" CssClass="form-control">
                                            </asp:DropDownList>


                                        </div>

                                    </div>
                                    <div class="form-group row">
                                        <div class="col-md-6">
                                            <label class="col-form-label">File Type</label>
                                            <asp:DropDownList ID="ddlFileType" runat="server" CssClass="form-control">
                                                <asp:ListItem Text="-Select-" Value="-Select-" Selected="True"></asp:ListItem>
                                                <asp:ListItem Value="Image" Text="Image"></asp:ListItem>
                                                <asp:ListItem Value="Video" Text="Video"></asp:ListItem>
                                                <asp:ListItem Value="File (Pdf) or Word" Text="File (Pdf) or Word"></asp:ListItem>
                                            </asp:DropDownList>
                                        </div>

                                    </div>





                                    <h4>Description Information</h4>
                                    <div class="form-group row">
                                        <div class="col-sm-12">
                                            <label class="col-form-label">File Description </label>
                                            <asp:TextBox runat="server" ID="txtProjectDescription" TextMode="MultiLine" Rows="3" class="form-control" placeholder="Description"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvProjectDescription" runat="server" ControlToValidate="txtProjectDescription"
                                                ErrorMessage="Project Description is Required." Display="Dynamic" ValidationGroup="vgAddProject">&nbsp;</asp:RequiredFieldValidator>

                                        </div>
                                    </div>
                                    <div class="text-center py-3">
                                        <asp:Button runat="server" ValidationGroup="vgAddProject" class="border-0 btn btn-primary btn-gradient-primary btn-rounded" ID="btnSaveFile" OnClick="btnSaveFile_Click" Text="Save" ></asp:Button>
                                        <button type="button" class="btn btn-secondary btn-rounded" data-dismiss="modal">Cancel</button>
                                    </div>
                                </form>
                            </div>

                        </div>

                    </div>

                </div>
                <!-- modal-content -->
            </div>
            <!-- modal-dialog -->
        </div>
        <!--Add Project modal end-->

        <!--Update Project file Modal Start -->
        <div class="modal right fade" id="update_company" tabindex="-1" role="dialog" aria-modal="true">
            <div class="modal-dialog" role="document">
                <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                <div class="modal-content">

                    <div class="modal-header">
                        <h4 class="modal-title text-center">Share File</h4>
                        <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                    </div>

                    <div class="modal-body">
                         <div class="row ">
                            <div class="col-sm-12">
                                <uc:msg ID="uc_msgShare" runat="server" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-12">
                                <asp:HiddenField ID="hdnProjectFileId" runat="server" />
                                <asp:HiddenField ID="hdnProjectFileUrl" runat="server" />
                                <h4>Share File</h4>
                                 <div class="form-group row">
                                    <div class="col-sm-12">
                                        <label class="col-form-label">Project Name</label>
                                        <asp:TextBox runat="server" ID="txtProjectName" class="form-control" ReadOnly="true" placeholder="Title"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <div class="col-md-12">
                                        <label class="col-form-label">File Name <span class="text-danger">*</span></label>
                                        <asp:TextBox runat="server" ID="txtshareFileName" class="form-control" ReadOnly="true" placeholder="Organization Name"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="form-group row">
                                    <div class="col-sm-12">
                                        <label class="col-form-label">Type</label>
                                        <asp:TextBox runat="server" ID="txtsharefileType" class="form-control" ReadOnly="true" placeholder="Title"></asp:TextBox>
                                    </div>
                                </div>  
                                <div class="form-group row">
                                   <div class="col-sm-12">
                                            <label class="col-form-label">Assign To</label>
                                            <asp:DropDownList ID="ddlUpdateAssignTo" runat="server" CssClass="form-control" >
                                            </asp:DropDownList>
                                        </div>
                                </div>

                                 <div class="text-center py-3">

                                        <asp:Button class="border-0 btn btn-warning  btn-rounded" ID="btnShareFile" OnClick="btnShareFile_Click" runat="server" Text="Share File"></asp:Button>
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
        <!--Update Project file modal end-->
  
               
    <script src="../../assets/js/jquery-3.5.0.min.js"></script>
    <!-- Bootstrap Core JS -->

    <script src="../../assets/js/bootstrap.min.js"></script>


   
     <script type="text/javascript">

         function UpdateModal() {

             console.log("inside Update Function");
             $("#update_company").modal('show');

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
        

         function openUpdateModal() {
             $("#update_company").modal('show');

         }


     </script>

    

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
