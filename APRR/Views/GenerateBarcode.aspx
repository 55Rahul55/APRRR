<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="GenerateBarcode.aspx.cs" Inherits="APRR.Views.GenerateBarcode" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <style>
    @font-face {
        font-family: barcode;
        src: url(/APRR/assets/fonts/free3of9.ttf);
    }
    
    /*<a href="../assets/fonts/free3of9.ttf">../assets/fonts/free3of9.ttf</a>*/
</style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <br /><br /><br /><br />

   <%-- <asp:TextBox ID="txtBarcode" runat="server"></asp:TextBox>
<asp:Button ID="btnGenerate" runat="server" Text="Generate" OnClick="GenerateBarcodeM" />
<hr />
<asp:Image ID="imgBarcode" runat="server" Visible="false" />--%>








   <%-- <div>
<asp:TextBox ID="txtCode" runat="server"></asp:TextBox>
<asp:Button ID="btnGenerate" runat="server" Text="Generate QR Code" OnClick="btnGenerate_Click" />
<hr />
<asp:Image ID="imgQRCode" Width="100px" Height="100px" runat="server" Visible="false" />     <br /><br />
<asp:Button ID="btnRead" Text="Read QR Image" runat="server" OnClick="btnRead_Click" />  <br /><br />
<asp:Label ID="lblQRCode" runat="server"></asp:Label>
</div>



    <div class="container py-3">
            <%--<h3 class="text-center">HOW TO GENERATE BARCODE IN ASP.NET</h3>
            <div class="row">
                <div class="form-group">
                    <br /><br /><br />
                    <div class="input-group">
                        <asp:TextBox ID="txtBarcode" CssClass="form-control" runat="server"></asp:TextBox>
                        <div class="input-group-append">
                            <asp:Button ID="btnGenrate" CssClass="btn btn-outline-primary" runat="server" Text="Generate" OnClick="btnGenrate_Click" />                           
                        </div>
                    </div>
                </div>                
            </div>
            <asp:PlaceHolder ID="PlaceHolder1" runat="server"></asp:PlaceHolder>
        <asp:Image ID="imgbarcode" runat="server" />
        </div>--%>

    ABC
    <div style='font-family:barcode;font-size:32px;'>123456789</div>
    DEF


</asp:Content>
