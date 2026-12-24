<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="QRGeneration.aspx.cs" Inherits="APRR.Views.QRGeneration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <table>
        <tr>
            <td>Enter Project Name</td>
            <td><asp:TextBox ID="txtprojname" runat="server"></asp:TextBox> </td>
        </tr>
         <tr>
            <td>Enter URL</td>
            <td><asp:TextBox ID="TextBox1" runat="server" ></asp:TextBox> </td>
             <td><asp:Button ID="btngen" runat="server" Text="Generate QR" OnClick="btngen_Click"  /> </td>
               <td><asp:Button ID="Button1" runat="server" Text="Generate Bar Code" OnClick="Button1_Click" Visible="false"/> </td>
             <td><img id="imgqr" runat="server" /></td>
        </tr>
       <tr>
           <td><asp:Label ID="lblstatus" runat="server" ForeColor="Green" Font-Bold="true"></asp:Label></td>
       </tr>
    </table>
    </div>
    </form>
</body>
</html>
