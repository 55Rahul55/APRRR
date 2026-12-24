<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="IntegrationwithAmaravathi.aspx.cs" Inherits="APRR.Views.SesV2.IntegrationwithAmaravathi" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <link href="../assets/css/Datepicker.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="../assets/css/Datepicker.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <br />
    <br />
    <br />
    <br />
    <br />
    <div class="row">
        <div class="col-md-4">
            <asp:DropDownList ID="ddlsachivalayam" runat="server" CssClass="form-control" >
                <asp:ListItem Text="--select--" Value="0"></asp:ListItem>
                <asp:ListItem Text="Chintoor-10491263-Chintoor (P)" Value="1"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491246-Ramavarampadu" Value="2"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491232-Prathipaka" Value="3"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491232-Gundugudem" Value="4"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491256-Vaddigudem" Value="5"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491256-V.R. Puram" Value="6"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491256-Dharmatallagudem" Value="7"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491245-Rajupeta Colony" Value="8"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491246-Av Gudem" Value="9"></asp:ListItem>
                <asp:ListItem Text="Vararamachandrapuram-10491232-Chintaregupalli" Value="10"></asp:ListItem>
                   <asp:ListItem Text="Vararamachandrapuram-10491246-Ramavaram" Value="18"></asp:ListItem>
                 <asp:ListItem Text="Vararamachandrapuram-10491232-Kannaigudem" Value="19"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491215-Tekubaka" Value="11"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491210-Kunavaram" Value="12"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491210-Tekulaboru" Value="13"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491209-Kondarajupeta" Value="14"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491212-Peddarukuru" Value="15"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491205-Pandrajupalli" Value="16"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491209-S.Kothagudem" Value="17"></asp:ListItem>
                <asp:ListItem Text="Kunavaram-10491209-Walfordpeta" Value="20"></asp:ListItem>
                 
              
            </asp:DropDownList>
           
        </div>
          <div class="col-md-4">
                <asp:Button ID="btnget" runat="server" CssClass="btn btn-primary" Text="Fetch Data" OnClick="btnget_Click" />
          </div>

    </div>

</asp:Content>
