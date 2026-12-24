<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Testblockchain.aspx.cs" Inherits="APRR.Views.Testblockchain" Async="true" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <asp:Button ID="btngen" runat="server" Text="Generate" OnClick="btngen_Click" />
            <asp:Label ID="lblresp" runat="server"></asp:Label>
        </div>
    </form>
</body>
</html>
