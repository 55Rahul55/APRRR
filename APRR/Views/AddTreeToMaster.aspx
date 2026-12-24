<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AddTreeToMaster.aspx.cs" Inherits="APRR.Views.AddTreeToMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />

    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <%--  <script src="../assets/assets/jquery.ui.datepicker.js"></script>--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <style>
        .alert-info table {
            margin: auto;
        }

        .alert-info label {
            margin-left: 5px;
        }

        .formmainheading {
            display: inline-block !important;
            width: auto !important;
        }

        .dis {
            background: #e9ecef !important;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
            overflow-y: auto !important;
            overflow-x: hidden !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
        }

        .form-control:disabled {
            background-color: #e9ecef;
        }

        .form-control {
            height: 37px;
        }

        .gen {
            margin: auto;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        span.select2-selection {
            height: 36px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row" style="margin-top: 5px;">
                            <div class="col-sm-3">
                                <asp:Label ID="Label1" runat="server">Item Type: <span style="color:red;">*</span> </asp:Label>
                                <div class="form-control">
                                    <asp:RadioButton ID="rbnForest" Text="Forest" runat="server" GroupName="Trees" />
                                    <asp:RadioButton ID="rbnHorticulture" Text="Horticulture" runat="server" GroupName="Trees" />
                                    <asp:RadioButton ID="rbnAggriculture" Text="Agriculture" runat="server" GroupName="Trees" />
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:Label ID="lblName" runat="server">Item Name: <span style="color:red;">*</span> </asp:Label>
                                <asp:TextBox ID="txtTreename" runat="server" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                            </div>
                            <div class="col-sm-2">
                                <asp:Button ID="btnAdd" runat="server" Text="Add Item" Font-Bold="true" OnClientClick="return Validation();" OnClick="btnAdd_Click" CssClass="btn btn-primary pull-right mt-2" Style="margin-top: 22px!important; " />
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </section>

    <script type="text/javascript">
        function Validation() {
            var Forest = document.getElementById('ContentPlaceHolder1_rbnForest').checked == true;
            var Horticulture = document.getElementById('ContentPlaceHolder1_rbnHorticulture').checked == true;
            var Agriculture = document.getElementById('ContentPlaceHolder1_rbnAggriculture').checked == true;
            if (Forest == false && Horticulture == false && Agriculture == false) {

                Message('Error', 'Please Select Atleast One Item Type', 'error');
                return false;
            }

            var Name = $("#ContentPlaceHolder1_txtTreename").val();
            if (Name == "" || Name == undefined || Name == null) {
                Message('Error', 'Please Enter Item Name', 'error');
                $("#ContentPlaceHolder1_txtTreename").val("");
                $("#ContentPlaceHolder1_txtTreename").focus();
                return false;
            }
        }
    </script>
</asp:Content>
