<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="APRR.Views.WebForm2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
 <div class="row">
            <div class="col-sm-5">
                <asp:TextBox ID="txtinput" Text="Attaching New Data from PDF" Enabled="false" runat="server" CssClass="form-control" />
                <asp:Label ID="lblImageNames" runat="server"></asp:Label>


                <asp:FileUpload ID="fupload" runat="server" />
                <asp:Button ID="btnupload" runat="server" Text="Submit" CssClass="form-control" OnClick="btnupload_Click" />
            </div>
        </div>
        <br />
        <br />
        <br />
          <div>
            <iframe id="iframe1" runat="server" aria-controls="nodownload" width="80%" height="500px"></iframe>
        </div>
    </form>
</body>
</html>
