<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PDfGeneration.aspx.cs" Inherits="APRR.Views.PDfGeneration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <asp:FileUpload runat="server" ID="fileupload" />
        <asp:Button runat="server" ID="btnUpload" />

        <asp:Label runat="server" ID="lblData"></asp:Label>
    </div>
    </form>
</body>
</html>
