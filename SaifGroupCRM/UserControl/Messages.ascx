<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="Messages.ascx.cs" Inherits="UserControl_Messages" %>

<div  id="div_msg" runat="server"  class="alert" visible="false">
    <button class="close" data-dismiss="alert">×</button>
    <asp:Literal ID="ltl_Msg"  runat="server" ><strong>Warning!</strong> </asp:Literal>
</div>