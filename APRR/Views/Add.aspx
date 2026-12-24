<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Add.aspx.cs" Inherits="APRR.Views.Add" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <asp:Button ID="btnAdd" runat="server" Text="+" OnClick="btnAdd_Click" />
<hr />
<asp:Panel ID="pnltxtBoxes" runat="server">
</asp:Panel>
    </div>
    </form>
</body>
</html>
