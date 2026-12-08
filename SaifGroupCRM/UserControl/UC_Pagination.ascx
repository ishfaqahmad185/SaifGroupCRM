<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="UC_Pagination.ascx.cs" Inherits="UC_Pagination" %>
<div class="col-md-9 col-sm-9" runat="server" id="divpager">
    <div class=" pagination-detail">

        <span class="pagination-info">
            <label class="pagination-panel">
                Page
                <asp:LinkButton ID="lblpre" OnClick="lblpre_Click" runat="server" CssClass="btn btn-sm default prev"><i class="fa fa-angle-left" ></i></asp:LinkButton>
                <asp:TextBox runat="server" Text="1" ID="txtIndex" OnTextChanged="txtIndex_TextChanged" AutoPostBack="true" CssClass=" input-sm input-inline input-mini"  style="text-align: center; margin: 0 5px; border: 1px solid #ced4da; height:44px; width:150px" />
                
                <asp:LinkButton  ID="lblnext" OnClick="lblnext_Click" runat="server" CssClass="btn btn-sm default next"><i class="fa fa-angle-right"></i></asp:LinkButton>
                of
                <asp:Label  CssClass="pagination-panel-total" runat="server" ID="LblTotal" />
                
            </label>
        </span>
        <span class="page-list"><span class="btn-group dropup">


            <label>
                <asp:DropDownList runat="server" ID="dllNoRows" CssClass="form-control input-sm input-xsmall input-inline" OnSelectedIndexChanged="dllNoRows_SelectedIndexChanged" AutoPostBack="true" >
                    <asp:ListItem Text="10" Value="10" />
                    <asp:ListItem Text="20" Value="20" />
                    <asp:ListItem Text="50" Value="50" />
                    <asp:ListItem Text="100" Value="100" />
                    <asp:ListItem Text="150" Value="150" />
                    <asp:ListItem Text="200" Value="200" />
                    <asp:ListItem Text="400" Value="400" />
                    <asp:ListItem Text="1000" Value="1000" />
                    <asp:ListItem Text="All" Value="214748364" />
                </asp:DropDownList>
            </label>
        </span> records per page</span>
        |Found total 
                <asp:Label  CssClass="pagination-panel-total" Text="0" runat="server" ID="LblTotalRecord" />  records
    </div>
</div>
