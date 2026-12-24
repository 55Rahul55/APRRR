<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PrintDoc.aspx.cs" Inherits="APRR.Views.PrintDoc" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>





        <div class="row" runat="server" style="margin-top: 30px;">
            <asp:FileUpload ID="fupload" runat="server" />
            <asp:TextBox ID="txtsign" runat="server" Width="50%" class="form-control"></asp:TextBox>
            <asp:Button ID="btnupload" OnClick="btnupload_Click" runat="server" Text="Submit" Style="margin-top: 5px;" CssClass="btn btn-primary pull-right"/>

        </div>



        <div>
            <iframe id="iframe1" runat="server" height="600px" width="100%"></iframe>
        </div>




    </form>
</body>
</html>
