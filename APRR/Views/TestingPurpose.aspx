<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TestingPurpose.aspx.cs" Inherits="APRR.Views.TestingPurpose" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../assets/assets/css/bootstrap.min.css" rel="stylesheet" />
    <script src="../assets/bootstrap.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <label>Enter Question:</label>
                 <asp:TextBox runat="server" ID="txtquestion" CssClass="form-control"></asp:TextBox>
            </div>
        <asp:HiddenField runat="server" ID="hdnques" />
       </div>
        <br />
         <div class="row">
            <div class="col-md-6">
                <label>Most Matching Question:</label>
        <asp:Label runat="server" ID="lblmatchque"></asp:Label>
                </div>
            </div>
        <br />
         <div class="row">
            <div class="col-md-6">
                <label>Answer:</label>
        <asp:Label runat="server" ID="lblanswer"></asp:Label>
                </div>
            </div>
        <br />
        <asp:Button runat="server" ID="btnsubmit" Text="submit" CssClass="btn btn-success" OnClick="btnsubmit_Click"/>
        
    </div>
    </form>
</body>
</html>
