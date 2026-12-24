<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LetterSIAExemption.aspx.cs" Inherits="APRR.Views.LetterSIAExemption" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   <%-- <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />--%>
    <style type="text/css">
        .form-control {
            margin-bottom: 20px;
            height: 40px;
        }

        .on-lable label {
            float: left;
            width: 70%;
        }

        label {
            font-weight: 600;
            font-size: 15px;
            height: 50px;
            padding: 5px;
            padding-left: 8px;
        }

        .backs {
            background: #0000001f !important;
            overflow: hidden;
        }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 5px;
        }

        .remarks .form-control {
            height: 52px;
        }

        .file-s {
            margin-bottom: 20px;
        }

            .file-s input {
                width: 100%;
                padding: 2px;
            }

        .contact-box table td {
            padding: 5px 10px !important;
        }

        .contact-box table tr {
            background: #fff !important;
        }
    </style>

    <style type="text/css">
        .pull-right1 {
            position: relative;
            left: 96%;
            bottom: 15px;
            height: 0px;
            /* -webkit-transform:rotate(270deg);
        transform:rotate(270deg)*/
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">Appointment of LAO</h5>


                <div class="row">
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Select Project <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">

                            <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" Style="font-size: 15px">
                                <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>District <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:DropDownList ID="ddldistrict" runat="server" CssClass="form-control" Style="font-size: 15px" Enabled="false">
                                <%-- <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>--%>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Name of the LAO <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:TextBox ID="txtLAOname" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Present Working Designation <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:TextBox ID="txtdesignation" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Phone Number <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:TextBox ID="txtmobile" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Confirm Phone Number <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:TextBox ID="txtconfirmmobile" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Email-ID <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" MaxLength="50"
                                Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>Confirm Email-ID<span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                            <span style=""><i id="eclose" class="fa fa-close pull-right1" style="color: red; display: none;"></i>
                                <i id="eopen" class="fa fa-check pull-right1" style="color: green; display: none;"></i>
                            </span>
                            <asp:TextBox ID="txtConemail" runat="server" CssClass="form-control" MaxLength="50"
                                class="pull-right1" Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                        </div>
                    </div>



                    <div class="row">
                        <div class="text-center">
                            <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Text="Submit"></asp:Button>
                        </div>
                    </div>


                </div>
            </div>
        </div>

    </section>

    <script type="text/javascript" src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>



</asp:Content>

