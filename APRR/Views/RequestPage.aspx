<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="RequestPage.aspx.cs" Inherits="APRR.Views.RequestPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style type="text/css">
        .table tr td:first-child,
        .table tr td:nth-child(3) {
            background: #b3b3b3;
        }

        .table tr td label {
            font-size: 15px;
            color: black;
            font-weight: 600 !important;
            line-height: 15px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager runat="server" ID="sm1"></asp:ScriptManager>
    <asp:HiddenField ID="hfUserid" runat="server" />
    <section class="services-two" id="services">
        <div class="services-two__bg" style="background-image: url(../assets/images/shapes/services-two-shape-1.png);"></div>
        <div class="container">
            <div class="card" style="margin-top: 36px">
                <div class="row" style="margin: 6px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 18%; border-radius: 20px; float: left;">Change Request History</h5>
                    <br />
                    <div class="row" style="margin-top: 5px;">
                        <div class="col-sm-6">
                            <label>Department <span style="color: red;">*</span>:</label>
                            <asp:DropDownList ID="ddldepartment" runat="server" AutoPostBack="true" CssClass="form-control">
                                <asp:ListItem Value="0">AP R&R</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-6">
                            <label>Screen Name / Subject <span style="color: red;">*</span>:</label>
                            <asp:TextBox ID="txtsvreenname" type="multiline" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Description <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtdesc" runat="server" TextMode="MultiLine" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Source <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtsource" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Requested Date  <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtreqdate" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Implemented Date : </label>
                            <asp:TextBox ID="txtimpdate" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Changes Implemented : </label>
                            <asp:TextBox ID="txtchangesimp" runat="server" TextMode="MultiLine" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-6">
                            <label>Implemented By  : </label>
                            <asp:TextBox ID="txtimplementedby" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <%-- new--%>
                        <div class="col-sm-6">
                            <label>Upload Related Document :<span style="color: red;">* </span></label>
                            <asp:FileUpload ID="fileupload" CssClass="form-control" runat="server" />
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary pull-right my-2" Text="Submit" />
                        </div>
                    </div>
                </div>
            </div>
            <br />
            <br />
            <br />
        </div>
    </section>


</asp:Content>
