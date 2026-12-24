<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignDocument.aspx.cs" Inherits="APRR.Views.SignDocument" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="row">
            <div class="col-sm-5">
                <asp:TextBox ID="txtinput"  runat="server" CssClass="form-control" />


<%--                <asp:Button ID="btnupload" runat="server" Text="Upload" CssClass="btn btn-success" OnClick="btnupload_Click" />
            </div>
        </div>

        <div class="row">
            <div class="col-sm-3">



                <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="btn btn-success" />--%>
                   <asp:Label ID="lblImageNames" runat="server"></asp:Label>


                <asp:FileUpload ID="fupload" runat="server" />
              
                <asp:Button ID="btnupload" runat="server" Text="Upload" CssClass="btn btn-success" OnClick="btnupload_Click" />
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
