<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Appendix1DocsView.aspx.cs" Inherits="APRR.Views.Appendix1DocsView" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
</head>
<body>
    <form id="form1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
      
        <div>
           <iframe id="iframe1" runat="server" aria-controls="nodownload" width="100%" height="600px"></iframe>
        </div>

    </form>
</body>
</html>
