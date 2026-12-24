<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Document.aspx.cs" Inherits="APRR.Views.Document" %>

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
            <%-- <asp:TextBox ID="txtStamPurchaseDate" runat="server" CssClass="form-control" onkeypress="return false;"></asp:TextBox>
            <ajax:CalendarExtender ID="CalendarExtender3" runat="server" Format="dd/MM/yyyy"
                TargetControlID="txtStamPurchaseDate">
            </ajax:CalendarExtender>--%>
        </div>

        <div>
            <asp:Literal ID="ltEmbed" runat="server" />
        </div>

        

    </form>
</body>
</html>
