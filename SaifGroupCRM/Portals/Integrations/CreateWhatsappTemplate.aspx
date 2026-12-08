<%@ Page Title="" Language="C#" MasterPageFile="~/Master/MasterPage.Master" Async="true" AutoEventWireup="true" CodeBehind="CreateWhatsappTemplate.aspx.cs" Inherits="SaifGroupCRM.Portals.Integrations.CreateWhatsappTemplate" %>

<%@ Register Src="~/UserControl/Messages.ascx" TagPrefix="uc" TagName="msg" %>
<%@ Register Src="~/UserControl/ProgressBar.ascx" TagPrefix="uc1" TagName="ProgressBar" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="Content2" runat="server">
    <style>
        a:hover {
            cursor: pointer;
        }


        .mt-4-5 {
            margin-top: 2.5rem !important;
        }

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


            .radio-inline td {
                border: 1px solid #bab0b0;
            }
    </style>

    <div class="page-wrapper">
        <div class="content container-fluid">
            <div class="page-header pt-3 mb-0 ">
                <div class="row">
                    <div class="col-sm-9">
                        <div class="row">
                            <div class="col-sm-12  mb-3">

                                <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Integrations/Whatsapp.aspx" runat="server" ID="lnkWhatsAppTemplate">Send Broadcast Message</asp:LinkButton>
                                <asp:LinkButton CssClass="btn btn-outline-success largeDevicesShowOnly" href="../../Portals/Integrations/WhatsappTemplate.aspx" runat="server" ID="lnkWhatsApp"><i class="fa fa-file-alt"></i> Message Template</asp:LinkButton>


                            </div>
                        </div>

                    </div>
                    <div class="col-lg-3 text-right">
                        <ul class="list-inline-item pl-0">



                            <li class="list-inline-item">
                                <asp:LinkButton class="add btn btn-gradient-primary font-weight-bold text-white todo-list-add-btn btn-rounded" ID="createNew" runat="server" href="../../Portals/Integrations/CreateWhatsappTemplate.aspx">Create New Template</asp:LinkButton>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>

            <!-- Page Header -->
            <div class="crms-title row bg-white mb-4">
                <div class="col  p-0">
                    <h3 class="page-title">
                        <span class="page-title-icon bg-happy-itmeo text-white mr-2">
                            <i class="fa fa-whatsapp"></i>
                        </span>Whatsapp Lead Info</h3>
                </div>
                <div class="col p-0 text-right">
                    <ul class="breadcrumb bg-white float-right m-0 pl-0 pr-0">
                        <li class="breadcrumb-item"><a href="Integrations.aspx"><i class="fa fa-gear"></i>Integrations </a></li>
                        <li class="breadcrumb-item active"><a href="WhatsappTemplate.aspx"><i class="fa fa-Whatsapp"></i>Whatsapp Template</a></li>
                    </ul>
                </div>
            </div>
            
            <asp:UpdatePanel runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <div class="row ">
                <div class="col-sm-12">
                    <uc:msg ID="uc_msg" runat="server" />
                </div>
            </div>
            <div class="row ">
                <div class="col-sm-12 ">



                    <asp:ValidationSummary ID="vsCreateTemplate" runat="server" ValidationGroup="vgCreateTemplate" CssClass="alert alert-danger" DisplayMode="BulletList" Font-Names="verdana"
                        Font-Size="12" />

                </div>


            </div>

                    <div class="row">
                        <div class="col-md-12">
                            <div class="card">
                                <div class="card-body">

                                    <h2 class="bg-happy-itmeo p-3 text-white bold text-center">Create Whatsapp Template</h2>

                                    <div class="row">
                                        <div class="col-sm-12">


                                            <div class="row mt-2">
                                                <div class="col-sm-12">
                                                    <div class="card">
                                                        <div class="card-body">

                                                            <div class="row">
                                                                <div class="col-sm-12">
                                                                    <h3 class="pt-3 pb-3">Template Message</h3>
                                                                    <div class="row">

                                                                        <div class="col-sm-4">
                                                                            <label class="control-label">Template Name (without space)</label>
                                                                            <asp:TextBox runat="server" ID="txtTemplateName" CssClass="form-control" placeholder="eg. test_template"></asp:TextBox>
                                                                            <asp:RequiredFieldValidator ID="rfvTemplateName" runat="server" ControlToValidate="txtTemplateName" ErrorMessage="Template Name Required." Display="Dynamic" ValidationGroup="vgCreateTemplate">&nbsp;</asp:RequiredFieldValidator>

                                                                        </div>

                                                                        <div class="col-sm-4">
                                                                            <label class="control-label">Language</label>
                                                                                 <asp:DropDownList runat="server" ID="ddlLanguage" CssClass="custom-select">
                                                                             
                                                                                <asp:ListItem Value="en">English</asp:ListItem>
                                                                                <asp:ListItem Value="en_US">English(US)</asp:ListItem>
                                                                                <asp:ListItem Value="en_GB">English(UK)</asp:ListItem>
                                                                              
                                                                            </asp:DropDownList>
                                                                            
                                                                        </div>

                                                                        <div class="col-sm-4">
                                                                            <label class="control-label">Category</label>
                                                                            <asp:DropDownList runat="server" ID="ddlCategory" CssClass="custom-select">
                                                                                 <asp:ListItem Value="Marketing">Marketing</asp:ListItem>
                                                                                <asp:ListItem Value="Transactional">Transactional</asp:ListItem>
                                                                             
                                                                              
                                                                            </asp:DropDownList>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                            </div>

                                                        </div>
                                                    </div>
                                                </div>

                                            </div>

                                            <div class="row mt-2">
                                                <div class="col-sm-12">
                                                    <div class="card">
                                                        <div class="card-body">

                                                            <div class="row">
                                                                <div class="col-sm-12">
                                                                    <h3 class="pt-3 pb-3">Header <span class="muted font-12">Optional</span> </h3>
                                                                    <p>Add a title or choose which type of media you'll use for this header.</p>

                                                                </div>


                                                            </div>
                                                            <div class="row">
                                                                <div class="col-sm-4">

                                                                    <asp:DropDownList runat="server" ID="ddlSelectHeader" OnSelectedIndexChanged="ddlSelectHeader_SelectedIndexChanged" AutoPostBack="true" CssClass="custom-select">
                                                                        <asp:ListItem Value="None">None</asp:ListItem>
                                                                        <asp:ListItem Value="Text">Text</asp:ListItem>
                                                                        <asp:ListItem Value="Media">Media</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>
                                                                <div class="col-sm-8" runat="server" id="DivHeaderText" visible="false">
                                                                    <asp:TextBox runat="server" ID="txtHeaderText" CssClass="form-control" placeholder="Enter Text In English"></asp:TextBox>
                                                                </div>
                                                                <div class="col-sm-12 mt-2" runat="server" id="DivHeaderMedia" visible="false">
                                                                    <asp:RadioButtonList runat="server" ID="rdoSelectType" CssClass="radio-inline" AutoPostBack="true" OnSelectedIndexChanged="rdoSelectType_SelectedIndexChanged" RepeatColumns="3" RepeatDirection="Horizontal">
                                                                        <asp:ListItem Selected="True" class="radio-inline" Value="IMAGE">
                                                                <div class="row">
                                                                    <div class="col-sm-12">
                                                                    <img src="../../assets/img/photo.png" class="p-3" width="180"/>

                                                                    </div>
                                                                    <div class="col-sm-12 ">
                                                                        <h4 class="pl-4">Image</h4>
                                                                    </div>
                                                                </div>
                                                                        </asp:ListItem>
                                                                        <asp:ListItem Value="VIDEO" class="radio-inline"><div class="row">
                                                                    <div class="col-sm-12">
                                                                    <img src="../../assets/img/video.png" class="p-3" width="180"/>

                                                                    </div>
                                                                    <div class="col-sm-12 ">
                                                                        <h4 class="pl-5">Video</h4>
                                                                    </div>
                                                                </div></asp:ListItem>
                                                                        <asp:ListItem Value="DOCUMENT" class="radio-inline"><div class="row">
                                                                    <div class="col-sm-12">
                                                                    <img src="../../assets/img/document.png" class="p-3" width="180"/>

                                                                    </div>
                                                                    <div class="col-sm-12 ">
                                                                        <h4 class="pl-4">Document</h4>
                                                                    </div>
                                                                </div></asp:ListItem>
                                                                    </asp:RadioButtonList>

<%--                                                                    <div class="col-sm-12">
                                                                    <label class="control-label">File Url</label>
                                                                    <textarea type="text" readonly="readonly" id="txtFileUrl" class="form-control"></textarea>
                                                                </div>--%>
                                                                </div>
                                                            </div>
                                                           

                                                        </div>
                                                    </div>
                                                </div>

                                            </div>

                                            <div class="row mt-2">
                                                <div class="col-sm-12">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <div class="row ">
                                                                <div class="col-sm-12">
                                                                    <h3>Body Optional</h3>
                                                                    <p>Enter the text for your message in the language you've selected.</p>

                                                                    <asp:TextBox runat="server" ID="txtBodyText" TextMode="MultiLine" Rows="10" CssClass="form-control" placeholder="e.g Body Text"></asp:TextBox>
                                                                    <asp:RequiredFieldValidator ID="rfvTxtBodytext" runat="server" ControlToValidate="txtBodyText" ErrorMessage="Body Required Required." Display="Dynamic" ValidationGroup="vgCreateTemplate">&nbsp;</asp:RequiredFieldValidator>


                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>

                                            <div class="row mt-2">
                                                <div class="col-sm-12">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <h3>Footer Optional</h3>
                                                            <p>Add a short line of text to the bottom of your message template.</p>
                                                            <div class="row mt-2">
                                                                <div class="col-sm-12">
                                                                    <asp:TextBox TextMode="MultiLine" Rows="2" runat="server" ID="txtFootertext" CssClass="form-control"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>


                                                </div>
                                            </div>

                                              <div class="row mt-2">
                                                <div class="col-sm-12">
                                                    <div class="card">
                                                        <div class="card-body">
                                                            <h3>Button Optional</h3>
                                                            <p>Create buttons that let customers respond to your message or take action.</p>
                                                             <div class="row mt-2">
                                                                <div class="col-sm-4">
                                                                    

                                                                    <asp:DropDownList runat="server" ID="ddlButtonFooter" OnSelectedIndexChanged="ddlButtonFooter_SelectedIndexChanged"  AutoPostBack="true" CssClass="custom-select">
                                                                        <asp:ListItem Value="None">None</asp:ListItem>
                                                                        <asp:ListItem Value="Call To Action">Call To Action</asp:ListItem>
                                                                      
                                                                    </asp:DropDownList>
                                                               
                                                                    </div>
                                                                
                                                                 </div>
                                                            <div class="row mt-2" runat="server" id="divButtonCallToAction">
                                                                <div class="col-sm-4">
                                                                   <asp:DropDownList runat="server" ID="ddlCallType" CssClass="custom-select">
                                                                       <asp:ListItem  Value="Visit Website">Visit Website</asp:ListItem>
                                                                   </asp:DropDownList>
                                                                </div>
                                                                 <div class="col-sm-4">
                                                                     <asp:TextBox runat="server" ID="txtButtontext" CssClass="form-control" placeholder="Button text required"></asp:TextBox>
                                                                   
                                                                 </div>
                                                                <div class="col-sm-4">
                                                                     <asp:TextBox runat="server" ID="txtPhoneNo_Url" CssClass="form-control" placeholder="Add Phone No Or Url"></asp:TextBox>
                                                                   
                                                                 </div>
                                                            </div>
                                                            
                                                        </div>
                                                    </div>


                                                </div>
                                            </div>

                                           <div class="text-center py-3">
                                                                    <asp:Button class="border-0 btn btn-primary btn-gradient-primary btn-rounded" OnClick="btnSave_Click"  ValidationGroup="vgCreateTemplate" ID="btnSave" runat="server" Text="Save"></asp:Button>&nbsp;&nbsp;
						                	<asp:LinkButton runat="server" class="border-0 btn btn-secondary  btn-rounded" href="../../Integrations/WhatsappTemplate.aspx">Cancel</asp:LinkButton>
                                                                </div>
                                        </div>
                                    </div>


                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="modal   " id="ShareAllFile" tabindex="-1" role="dialog" aria-modal="true">
                        <div class="modal-dialog" style="max-width: 850px !important" role="document">
                            <button type="button" class="close md-close" data-dismiss="modal" aria-label="Close"><span aria-hidden="true">&times;</span></button>
                            <div class="modal-content ">

                                <div class="modal-header">
                                    <h4 class="modal-title text-center">Share File</h4>
                                    <button type="button" class="close xs-close" data-dismiss="modal">×</button>
                                </div>

                                <div class="modal-body">
                                    <div class="row" id="shareSuccessFully" hidden>
                                        <div class="col-sm-12">
                                            <div class="alert alert-success">
                                                File Shared SuccessFully
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-12">
                                            <uc:msg runat="server" ID="ShareFileMessage" />
                                        </div>
                                    </div>




                                    <div class="row">
                                        <div class="col-sm-12">
                                            <div class="card">
                                                <div class="card-body">

                                                    <asp:UpdatePanel ID="UpdatePanel10" runat="server" UpdateMode="Always">
                                                        <ContentTemplate>
                                                            <div class="row mb-2">
                                                                <div class="col-md-2">
                                                                    <label class="Col-form-label">Project Name</label>
                                                                </div>
                                                                <div class="col-md-3 col-xl-4 ">
                                                                    <asp:DropDownList ID="ddlProjectIdName" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                                                    </asp:DropDownList>
                                                                    <asp:HiddenField runat="server" ID="hdnFileUrl" />
                                                                </div>


                                                            </div>
                                                            <div class="table-responsive">

                                                                <asp:Repeater ID="RepeaterProjectFile" OnItemCommand="RepeaterProjectFile_ItemCommand" runat="server">
                                                                    <HeaderTemplate>

                                                                        <table class="table table-striped table-nowrap custom-table mb-0 clientTable display nowrap" id="example">


                                                                            <thead>

                                                                                <tr>
                                                                                    <th>File</th>



                                                                                    <th>FileName</th>
                                                                                    <th>Project</th>


                                                                                    <th class="text-left">Actions</th>
                                                                                </tr>
                                                                            </thead>
                                                                    </HeaderTemplate>

                                                                    <ItemTemplate>

                                                                        <tr>

                                                                            <td>
                                                                                <asp:Image src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' ID="imgFileImage" Style="width: 80px; height: 80px" runat="server" Visible='<%#  Eval("FileType").Equals("Image")?true:false %>' />

                                                                                <video id="vdFileVideo" runat="server" controls height="80" width="80" visible='<%#  Eval("FileType").Equals("Video")?true:false %>'>
                                                                                    <source src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' />
                                                                                </video>


                                                                                <%--<input src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                                                <%--<asp:FileUpload  src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true" />--%>
                                                                                <%-- <asp:Hyperlink  NavigateUrl='<%# Eval("FileURL").ToString().Replace("~/","../../") %>'  width="80px" height="80px" visible="true" />crm</asp:Hyperlink>--%>
                                                                                <%--<a src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' visible="true" width="80px" height="80px">Crm</a>--%>

                                                                                <asp:Image ID="imgFilePdf" runat="server" src="../../assets/img/pdf.png" Style="width: 80px; height: 80px" Visible='<%#  Eval("FileType").Equals("File (Pdf) or Word")?true:false %>' /></td>
                                                                            <%--<td><video src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80" height="80px" visible="true" /></td>
                                            <td><iframe src='<%# Eval("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="false"></iframe></td>
                                            <td><Source='<%# Eval ("FileURL").ToString().Replace("~/","../../") %>' width="80px" height="80px" visible="true"></td>--%>
                                                                            <%-- <td><FileUpload src='<%# Eval("FileURL").ToString().Replace("~/","../../")  %>' width="80px" height="80px" visible="false"/>  </td>--%>






                                                                            <td>
                                                                                <%# Eval("FileName")  %>	
                                                                            </td>
                                                                            <td>
                                                                                <%# Eval("CompanyName")  %>	
                                                                            </td>



                                                                            <td class="text-right">
                                                                                <asp:LinkButton runat="server" CssClass="btn btn-primary" ID="LinkButton1" CommandArgument='<%# Eval("ProjectFileId").ToString() %>' CommandName="shareprojectfile"><i class="fa-light fa-square-check"></i> Select File </asp:LinkButton>
                                                                            </td>

                                                                        </tr>


                                                                    </ItemTemplate>
                                                                    <FooterTemplate>
                                                                        </table>
                                                                    </FooterTemplate>
                                                                </asp:Repeater>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </div>
                                            </div>
                                        </div>
                                    </div>








                                </div>


                            </div>

                        </div>
                        <!-- modal-content -->
                    </div>
                    
                </ContentTemplate>
            </asp:UpdatePanel>

        </div>
    </div>


    <script src="../../assets/js/jquery-3.5.0.min.js"></script>

    <script src="../../assets/js/bootstrap.min.js"></script>


    <script type="text/javascript">
       

        function OpenShareAllFile() {
            jQuery.noConflict();
            console.log("Inside Function");
            $("#ShareAllFile").modal('show');

        }

        function ClosedShareAllFile(data) {
            jQuery.noConflict();
            console.log("Inside Function");
            $("#ShareAllFile").modal('hide');
     

        }

        function ChangeBorderColor() {
            jQuery.noConflict();
            console.log("event triggered");
            $(".radio-inline td").css('border', '1px solid #bab0b');

        }


    </script>

</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentScripts" runat="server">
</asp:Content>
