<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BenfDashboard.aspx.cs" Inherits="APRR.Views.BenfDashboard" %>

<!DOCTYPE html>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>

    <%--<script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap.min.js"></script>--%>

    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />

    <%--<link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />
    <%--<script src="/APRR/assets/js/jquery.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>


    <style>
        .form-control {
            margin-bottom: 0px;
        }

        .bleft {
            border-top-left-radius: 50px;
            border-bottom-left-radius: 50px;
        }

        .bright {
            border-top-right-radius: 50px;
            border-bottom-right-radius: 50px;
        }

        input[type="text"],
        input[type="password"] {
            border: 1px solid #ced4da !important;
        }

        #txtusername, #txtpassword {
            border-left: transparent !important;
        }

        .input-group-text {
            background: transparent !important;
        }

        .registrationform {
            margin: 0px !important;
            border: none;
            border-radius: 15px;
            box-shadow: 0px 0px 5px #4796b5 !important;
        }

        .menu-wrap nav {
            height: auto;
        }

        .form-control,
        #btnLogin {
            padding: 0.6rem !important;
        }

        .fa-2x {
            font-size: 1.4em !important;
            color: #0d6efd !important;
        }

        .registrationform::before {
            content: "";
            position: absolute;
            top: 10%;
            left: -6%;
            width: 112%;
            height: 80%;
            background: #f1f3ff;
            z-index: -1;
            border-radius: 15px;
        }

        .copyright {
            position: relative !important;
            margin-top: 20px;
        }

        main {
            min-height: 100vh;
            height: 100%;
            display: block;
        }
        /*.login .registrationform{
            background:url(../assets/images/login-bg.jpg);
        }*/
        header {
            background: #fff !important;
            height: fit-content !important;
        }

        @media screen and (max-width:480px) {
            .copyright {
                position: unset !important;
            }
        }

        @media screen and (max-width:968px) {
            .headertoggle.visiblemenu {
                padding: 5px;
            }

            .menu-wrap .container:first-child {
                padding: 0px !important;
            }

            .login {
                margin-top: 60px;
            }
        }
    </style>
    <style>
        .header-right-btns > ul > li:hover > a {
            color: #fff !important;
        }

        @media (min-width: 968px) {

            .header-right-btns.headertoggle {
                display: flex !important;
                gap: 40px;
            }

                .header-right-btns.headertoggle > ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 10px;
                    border-radius: 40px;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                    color: #fff;
                    line-height: 30px;
                    font-weight: 400;
                }

                .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                    min-width: auto !important;
                }
        }

        @media (max-width: 768px) {
            .header-right-btns.headertoggle {
                display: flex !important;
            }
        }

        @media (max-width: 968px) {
            .header-right-btns.headertoggle {
                display: block;
                gap: 40px;
            }

                .header-right-btns.headertoggle ul.list-unstyled {
                    background-color: #ff5e15;
                    padding: 0px 5px;
                    border-radius: 40px;
                }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
                        color: #fff;
                        line-height: 30px;
                        font-weight: 400;
                    }

                    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
                        min-width: 250px !important;
                    }
        }


        /*tabs*/
        .nolist {
            padding: 0px;
            margin: 0px;
            display: flex;
            justify-content: space-between;
        }

            .nolist li {
                list-style-type: none;
            }

        .tabscontent {
            border: 1px solid #ddd;
            padding: 20px;
            min-height: 200px;
            margin-top: 30px;
        }

        .nolist {
            background-color: #ddd;
        }

        .tab-pane {
            border-bottom-left-radius: 30px;
            border-bottom-right-radius: 30px;
            box-shadow: 0 3px 6px rgba(0,0,0,0.16), 0 3px 6px rgba(0,0,0,0.23);
        }


        .bg-primary {
            background-color: #d7f0fb !important;
            border-bottom: 3px solid #0277bd !important;
        }

        .bg-primary1 {
            background-color: #d7f0fb !important;
            border-bottom: 3px solid #0277bd !important;
            display: inline-block;
            width: auto;
            margin: 0 auto;
            padding: 5px;
        }

        .bg-primary *,
        .text-primary {
            color: #0277bd !important;
        }

        .bg-success {
            background-color: #b0f3ce !important;
            border-bottom: 3px solid #00796b !important;
        }

        .bg-success1 {
            background-color: #b0f3ce !important;
            border-bottom: 3px solid #00796b !important;
            display: inline-block;
            width: auto;
            margin: 0 auto;
            padding: 5px;
        }

        .bg-success *,
        .text-success {
            color: #00796b !important;
        }

        .bg-danger {
            background-color: #ffdde0 !important;
            border-bottom: 3px solid #b71c1c !important;
        }

        .bg-danger1 {
            background-color: #ffdde0 !important;
            border-bottom: 3px solid #b71c1c !important;
            display: inline-block;
            width: auto;
            margin: 0 auto;
            padding: 5px;
        }

        .bg-danger *,
        .text-danger {
            color: #b71c1c !important;
        }

        .bg-vilet {
            background-color: #d7c9f9 !important;
            border-bottom: 3px solid #4f24b7 !important;
        }

        .bg-vilet1 {
            background-color: #d7c9f9 !important;
            border-bottom: 3px solid #4f24b7 !important;
            display: inline-block;
            width: auto;
            margin: 0 auto;
            padding: 5px;
        }

        .bg-vilet *,
        .text-vilet {
            color: #4f24b7 !important;
        }

        .bg-default {
            background-color: #e1f5fe !important;
            border-bottom: 3px solid #0277bd !important;
        }

            .bg-default * {
                color: #0277bd !important;
            }

        .newbgs {
            border-radius: 6px;
        }

            .newbgs input[type="submit"] {
                border: none !important;
                outline: none !important;
                background-color: transparent !important;
                /*min-width: 155px;*/
                font-weight: bold;
            }

        .text-left {
            text-align: left !important;
        }

        .tabstable tbody tr {
            width: 100%;
        }

        .w-20 {
            width: 16%;
        }

        .w-28 {
            width: 32%;
        }

        .w-2 {
            width: 2%;
        }

        .w-29 {
            width: 29%;
        }

        .w-18 {
            width: 18%;
        }


        .table * {
            font-size: 14px !important;
        }
        /*.table-primay tbody tr:nth-child(odd) td,
        .table-primay tbody tr:nth-child(odd) th {
            background-color: #cfe2ff !important;
        }
        .table-primay tbody tr:nth-child(even) td,
        .table-primay tbody tr:nth-child(even) th {
            background-color: aquamarine !important;
        }*/
        .table-default {
            border: 2px solid #0277bd;
        }

            .table-default th {
                background-color: #cfe2ff !important;
                border-width: 0px !important;
            }

            .table-default td {
                background-color: #fff !important;
                border-width: 0px !important;
            }

        .table-success {
            border: 2px solid #00796b;
        }

            .table-success th {
                background-color: #b0f3ce !important;
                border-width: 0px !important;
            }

            .table-success td {
                background-color: #fff !important;
                border-width: 0px !important;
            }

        .table-danger {
            border: 2px solid #b71c1c;
        }

            .table-danger th {
                background-color: #ffdde0 !important;
                border-width: 0px !important;
            }

            .table-danger td {
                background-color: #fff !important;
                border-width: 0px !important;
            }
        /*//New*/
        .table-vilet {
            border: 2px solid #b71c1c;
        }

            .table-vilet th {
                background-color: #d7c9f9 !important;
                border-width: 0px !important;
                /*background-color: #d7c9f9 !important;
            border-bottom: 3px solid #4f24b7 !important;*/
            }

            .table-vilet td {
                /*background-color: #d7c9f9 !important;*/
                border-width: 0px !important;
            }




        #gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: bold;
            font-size: 12px;
        }

        .newbgs {
            margin-top: 16px;
        }
    </style>


    <script>
        function ValidateData(e) {

            if (document.getElementById('<%= txtAadhaarNo.ClientID %>').value == "") {
                alert('Please enter Aadhar Number');
                document.getElementById('<%= txtAadhaarNo.ClientID %>').focus();
                return false;
            }
            var txtAadharNumber = document.getElementById('<%= txtAadhaarNo.ClientID %>').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar Number");
                document.getElementById('<%= txtAadhaarNo.ClientID %>').focus();
                e.preventDefault();
                return false;

            }
            else if (Number(txtAadharNumber.length) == 12) {

                if (txtAadharNumber.trim() == "000000000000" || txtAadharNumber.trim() == "111111111111" ||
                    txtAadharNumber.trim() == "222222222222" || txtAadharNumber.trim() == "333333333333" ||
                    txtAadharNumber.trim() == "444444444444" || txtAadharNumber.trim() == "555555555555" ||
                    txtAadharNumber.trim() == "666666666666" || txtAadharNumber.trim() == "777777777777" ||
                    txtAadharNumber.trim() == "888888888888" || txtAadharNumber.trim() == "999999999999") {

                    alert("Please enter valid Aadhaar Number");
                    document.getElementById('<%= txtAadhaarNo.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }

            }

    }



    function AadhaarMask(textvalue) {
        debugger;
        var AadharNo = document.getElementById('<%= txtAadhaarNo.ClientID %>').value;

        var lblNo = document.getElementById('<%= hdnOriginalNo.ClientID %>');//document.getElementById("hdnOriginalNo");
        var IntNo = "";
        if (AadharNo != "" && AadharNo.length <= 12) {
            //var Nolength = document.getElementById("txtAadhaarNo").length;

            //if (parseInt(Nolength)<=12)
            //{
            var str = AadharNo;

            for (i = 0; i < str.length; i++) {
                if (str.charAt(i) != 'X') {
                    IntNo = str.charAt(i);
                }
            }

            //}

            var strlbl = lblNo.value;
            if (strlbl.length <= 11) {
                lblNo.value = lblNo.value + IntNo;
            }


            if (str.length <= 8) {
                document.getElementById('<%= txtAadhaarNo.ClientID %>').value = AadharNo.replace('0', 'X').replace('1', 'X').replace('2', 'X').replace('3', 'X').replace('4', 'X').replace('5', 'X').replace('6', 'X').replace('7', 'X').replace('8', 'X').replace('9', 'X')
            }

            //if (strlbl.length == 12)
            //{
            var lblAadharno = document.getElementById('<%= lblAadharno.ClientID %>');//document.getElementById("lblAadharno");
            lblAadharno.innerHTML = lblNo.value;
            //
            //}
        }
        //else
        //{
        //    var lblAadharno = document.getElementById("lblAadharno");
        //    lblAadharno.innerHTML = "";
        //}
    }







    </script>




</head>
<body>

    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
        <div>




            <main>
                <%--<script src="assets/js/header.js"></script>--%>

                <script src="/APRR/assets/js/header.js"></script>


                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>



                        <section style="margin-top: 50px;">
                            <div class="container login">
                                <div>
                                    <div>
                                        <h4 style="background: #245076; color: #fff !important; text-align: center; padding: 5px; border-radius: 5px">Individual (Beneficiary wise)</h4>
                                    </div>
                                    <div class="form" style="width: 60%; margin: 0 auto;">
                                        <div class="d-flex align-items-center" style="column-gap: 20px;">
                                            <label class="col-md-3 fw-bold">Enter Aadhar Number</label>
                                            <%--<input type="text" placeholder="XXXXXXXXXXX" class="form-control" />
                                    <input type="submit" class="btn btn-primary col-md-2" value="Search" style="height: 45px;" />--%>

                                            <%--<asp:TextBox ID="txtAadhaarNo" MaxLength="12" runat="server" class="form-control" Text="X"
                                         onchange="AadhaarMask(this);" AutoComplete="off"   onKeyUp="AadhaarMask(this);" onKeyPress="AadhaarMask(this);" onkeydown="AadhaarMask(this);" 
                                           ></asp:TextBox>--%>
                                            <asp:TextBox ID="txtAadhaarNo" MaxLength="12" runat="server" class="form-control" AutoPostBack="true" OnTextChanged="txtAadhaarNo_TextChanged"></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                TargetControlID="txtAadhaarNo" ValidChars="0123456789X">
                                            </ajax:FilteredTextBoxExtender>
                                            <%--<asp:TextBox ID="txtAadhaarNo" MaxLength="12" runat="server" class="form-control"  ></asp:TextBox>--%>
                                            <asp:HiddenField ID="hdnOriginalNo" runat="server"></asp:HiddenField>

                                            <asp:Label ID="lblAadharno" runat="server" Visible="false"></asp:Label>

                                            <asp:Button ID="btnSearch" runat="server" class="btn btn-primary col-md-2" Text="Search" OnClick="btnSearch_Click" OnClientClick="return ValidateData(event);" />
                                            <div class="d-flex">
                                                <a href="DashboardMenu.aspx" class="btn btn-primary" style="min-width: 100px;"><i class="fa fa-arrow-left" aria-hidden="true"></i>&nbsp Back</a>
                                            </div>
                                        </div>
                                    </div>

                                    <br />
                                    <div id="divprint">
                                        <div class="" id="divPersonalbtn" runat="server">
                                            <div class="btn-group btn-group-justified d-flex text-center justify-content-between" style="column-gap: 45px;">
                                                <div class="bg-primary border-0 p-2 col newbgs col-md-3">
                                                    <i class="fa fa-user fa-2x"></i>
                                                    <asp:Button ID="btnPersonal" runat="server" Text="Personal Details" />
                                                </div>
                                                <div class="row">
                                                    <div class="col-md-12" style="text-align: right; padding-top: 20px">
                                                        <%-- <i class="fa fa-download" style="font-size: 24px; color: #od6efd"></i>--%>
                                                        <%--<asp:Button ID="btnPatta" runat="server" OnClick="btnPatta_Click" class="fa fa-download" Text="Download"  />--%>

                                                        <%--<asp:ImageButton ID="btnPatta" OnClick="btnPatta_Click"  ImageUrl="~/Images/download2.png" runat="server" Width="45px" Height="45px" Style="position: absolute; top: -8px; right: 21%; z-index: 2" />--%>
                                                        <%--<asp:ImageButton ID="btnexport"  class="fa fa-download" runat="server"  />--%>
                                                    </div>
                                                    <asp:ImageButton ID="imgDownload" runat="server" OnClick="imgDownload_Click" Style="height: 22px; width: 49px; border: 0px" ImageUrl="~/Images/download2.png" />
                                                </div>
                                                <%--<div class="bg-success border-0 p-2 col newbgs">
                                                <i class="fa fa-file-alt fa-2x"></i>
                                                <asp:Button ID="btnLA" runat="server" Text="Land Acquisition Package"  />
                                            </div>
                                            <div class="bg-danger border-0 p-2 col newbgs">
                                                <i class="fa fa-pie-chart fa-2x"></i>
                                                <asp:Button ID="btnRR" runat="server" Text="R&R Package"  />
                                            </div>
                                            <div class="bg-vilet border-0 p-2 col newbgs">
                                                <i class="fa fa-file-pdf-o fa-2x"></i>
                                                <asp:Button ID="btnDocuments" runat="server" Text="House Allocation"  />
                                            </div>--%>
                                            </div>
                                        </div>
                                        <div class="tab-pane" id="divPDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                            <%--<div class="row m-0 mx-auto">
                                            <h6 class="bg-primary1 text-primary">Personal Details </h6>
                                        </div>--%>
                                            <div class="row m-0" style="padding: 10px; border-radius: 0px 0px 30px 30px;">
                                                <table class="table tabstable table-default">
                                                    <tbody>
                                                        <tr>
                                                            <th class="text-left w-20">Name</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPName" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Aadhaar Number</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPAadhaarNo" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Father Name</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPFatherName" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">CFMS ID</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPCFMS" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Caste</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPCaste" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Housing Option</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPHousing" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">BankAccount Number</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPBankAccNo" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Annuity Option</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPAnunity" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Name of the Bank</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPBankName" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Branch</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblPBranch" runat="server"></asp:Label></td>
                                                        </tr>
                                                    </tbody>
                                                </table>

                                            </div>
                                        </div>
                                        <div class="" id="divLandbtn" runat="server">
                                            <div class="btn-group btn-group-justified d-flex text-center justify-content-between" style="column-gap: 45px;">
                                                <div class="bg-success border-0 p-2 col newbgs col-md-3">
                                                    <i class="fa fa-user fa-2x"></i>
                                                    <asp:Button ID="Button2" runat="server" Text="Land Acquisition Package" />
                                                </div>
                                            </div>
                                        </div>

                                        <div class="tab-pane" id="divLDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                            <%-- <div class="row m-0">
                                            <h6 class="bg-success1 text-success">Land Acquisition Package </h6>
                                        </div>--%>
                                            <div class="row m-0" style="padding: 10px; border-radius: 0px 0px 30px 30px;">
                                                <table class="table tabstable table-success">
                                                    <tbody>
                                                        <tr>
                                                            <th class="text-left w-20">LA Extent</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLAExtent" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Amount for Trees</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLAAmountTrees" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Total Amount</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLATotalAmount" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Amount for Structures</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLAAmountStructures" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Payment Status</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLAPayment" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Mode of Payment</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLAMode" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-20">Date of Payment</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLADatePayment" runat="server"></asp:Label></td>
                                                            <th class="text-left w-20">Transaction No</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-28">
                                                                <asp:Label ID="lblLATransaction" runat="server"></asp:Label></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>

                                            <%--<div class="row">
                                            <div class="col-md-12" style="text-align: right">
                                                <asp:Button ID="btnLADownload" runat="server" CssClass="btn btn-primary" Text="Download LA Award" />
                                            </div>
                                        </div>--%>
                                        </div>
                                        <div class="" id="divRRbtn" runat="server">
                                            <div class="btn-group btn-group-justified d-flex text-center justify-content-between" style="column-gap: 45px;">
                                                <div class="bg-danger border-0 p-2 col newbgs col-md-3">
                                                    <i class="fa fa-user fa-2x"></i>
                                                    <asp:Button ID="Button4" runat="server" Text="R&R Package" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tab-pane" id="divRRDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                            <%-- <div class="row m-0">
                                            <h6 class="bg-danger1 text-danger">R & R Package </h6>
                                        </div>--%>
                                            <div class="row m-0" style="padding: 10px; border-radius: 0px 0px 30px 30px;">
                                                <table class="table tabstable table-danger">
                                                    <tbody>
                                                        <tr>
                                                            <th class="text-left w-29">One time assistance allowance</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRROneTimeassistance" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">Transportation allowance</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRTransportation" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">Cattle shed & petty shops</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRCattle" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">One Time amount to  small Traders</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRROneTimeAmount" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">Choice of Annuity</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRROnetimeResettlement" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">Special provisions provided for SCs/STs</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRChoice" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">Total R&R benefits</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRSpecial" runat="server"></asp:Label></td>

                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                            <%-- <div class="row">
                                            <div class="col-md-12" style="text-align: right">
                                                <asp:Button ID="btnRRAward" runat="server" CssClass="btn btn-primary" Text="Download R&R Award" />
                                            </div>
                                        </div>--%>
                                        </div>
                                        <div class="" id="divHousetn" runat="server">
                                            <div class="btn-group btn-group-justified d-flex text-center justify-content-between" style="column-gap: 45px;">
                                                <div class="bg-vilet border-0 p-2 col newbgs col-md-3">
                                                    <i class="fa fa-user fa-2x"></i>
                                                    <asp:Button ID="Button5" runat="server" Text="House Allocation" />
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tab-pane" id="divDocDetils" runat="server" role="tabpanel" style="padding: 10px;">
                                            <%--<div class="row m-0">
                                            <h6 class="bg-vilet1 text-vilet">House Allocation</h6>
                                        </div>--%>
                                            <div class="row m-0" style="padding: 10px; border-radius: 0px 0px 30px 30px;">
                                                <table class="table tabstable table-vilet">
                                                    <tbody>
                                                        <tr>
                                                            <th class="text-left w-29">Colony/Layout Name</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRColonyName" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">Plot No</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRPlotNo" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">District</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRDistrict" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">Mandal</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRMandal" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">Village</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRVillage" runat="server"></asp:Label></td>
                                                            <th class="text-left w-29">Sy.No</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRSy" runat="server"></asp:Label></td>
                                                        </tr>
                                                        <tr>
                                                            <th class="text-left w-29">Plot Size (Sq.Yards)</th>
                                                            <td class="text-center w-2">: </td>
                                                            <td class="w-18">
                                                                <asp:Label ID="lblRRPlotSize" runat="server"></asp:Label></td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                            <%--<div class="row">
                                            <div class="col-md-12" style="text-align: right">
                                                <asp:Button ID="btnPatta" runat="server" CssClass="btn btn-primary" Text="Download Patta" />
                                            </div>
                                        </div>--%>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </main>
            <script src="/APRR/assets/js/footer.js"></script>

            <script src="../Plugins/PDFAutotablejs/jspdf.min.js"></script>




        </div>
        <script type="text/javascript">
            //function printDiv(divName) {
            //    var printContents = document.getElementById(divName).innerHTML;
            //    var originalContents = document.body.innerHTML;

            //    document.body.innerHTML = printContents;

            //    window.print();

            //    document.body.innerHTML = originalContents;
            //}
            var doc = new jsPDF();
            function printDiv(divName) {
                var printContents = document.getElementById(divName).innerHTML;
                var originalContents = document.body.innerHTML;

                document.body.innerHTML = printContents;

                window.print();

                document.body.innerHTML = originalContents;
                //let mywindow = window.open('', 'PRINT', 'height=650,width=900,top=100,left=150');

                //mywindow.document.write('<html><head><title></title>');
                //mywindow.document.write('</head><body >');
                //mywindow.document.write(document.getElementById(divName).innerHTML);
                //mywindow.document.write('</body></html>');

                //mywindow.document.close(); // necessary for IE >= 10
                //mywindow.focus(); // necessary for IE >= 10*/

                //mywindow.print();
                //mywindow.close();

                doc.fromHTML(originalContents);
                //doc.fromHTML('<html><head><title></title></head><body>' + document.getElementById(divName).innerHTML + '</body></html>');
                doc.save('div.pdf');
            }

        </script>
        <script type="text/javascript">
            $('.mobiletoggle').click(function (e) {
                //alert('hi');
                e.preventDefault();
                //$('.headertoggle').css('display', 'block');
                $('.headertoggle').toggleClass('visiblemenu');
                //$('');
            });
        </script>

        <style>
            @media (max-width: 968px) {
                section {
                    margin-top: 100px;
                }

                .topbar {
                    display: none;
                }

                .menu-wrap {
                    margin-top: 0px;
                }

                .menu-wrap {
                    background-color: #ebebeb !important;
                }

                .copyright p {
                    text-align: center !important;
                }

                .registrationform {
                    margin-bottom: 20px !important;
                }

                .rspn-mnu-btn {
                    height: 2.2rem !important;
                    margin: 0px !important;
                }
            }

            footer {
                display: none !important;
            }
        </style>
    </form>

</body>
</html>

