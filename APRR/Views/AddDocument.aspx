<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddDocument.aspx.cs" Inherits="APRR.Views.AddDocument" %>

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
                <asp:TextBox ID="txtinput" Text="AddNewTexttoPdf123456"  runat="server" CssClass="form-control" AutoComplete="off" />
                <asp:Label ID="lblImageNames" runat="server"></asp:Label>

                 <asp:HiddenField ID="hdnfilepath" runat="server"/>
             <asp:HiddenField ID="hfcreatedby" runat="server"/>
                 <asp:HiddenField ID="hdnNewfilepath" runat="server"/>
                <asp:FileUpload ID="fupload" runat="server" />
              <asp:Button ID="btnAddNotes" runat="server" Text="AddNotes" CssClass="btn btn-success" OnClick="btnAddNotes_Click"/>
                <asp:Button ID="btnupload" runat="server" Text="Submit" CssClass="btn btn-success" OnClick="btnupload_Click"/>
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
