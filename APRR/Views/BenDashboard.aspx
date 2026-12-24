<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BenDashboard.aspx.cs" Inherits="APRR.Views.BenDashboard" %>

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

         #gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: bold;
            font-size: 12px;
        }



    </style>


    <script>
        function ValidateData(e) {

            if (document.getElementById('<%= txtAadhaarNo.ClientID %>').value == "") {
                alert('Please enter Aadhar No');
                document.getElementById('<%= txtAadhaarNo.ClientID %>').focus();
                return false;
            }
            var txtAadharNumber = document.getElementById('<%= txtAadhaarNo.ClientID %>').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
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

                    alert("Please enter valid Aadhaar No");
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
                                         onchange="AadhaarMask(this);"   onKeyUp="AadhaarMask(this);" onKeyPress="AadhaarMask(this);" onkeydown="AadhaarMask(this);" 
                                           ></asp:TextBox>--%>
                                    <asp:TextBox ID="txtAadhaarNo" MaxLength="12" runat="server" class="form-control" AutoPostBack="true" OnTextChanged="txtAadhaarNo_TextChanged" 
                                          
                                           ></asp:TextBox>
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
                            <div class="" id="divButtons" runat="server">
                                <div class="btn-group btn-group-justified d-flex text-center justify-content-between" style="column-gap: 45px;">
                                    <div class="bg-primary border-0 p-2 col newbgs">
                                        <i class="fa fa-user fa-2x"></i>
                                        <asp:Button ID="btnPersonal" runat="server" Text="Personal Details" OnClick="btnPersonal_Click" />
                                    </div>
                                    <div class="bg-success border-0 p-2 col newbgs">
                                        <i class="fa fa-file-alt fa-2x"></i>
                                        <asp:Button ID="btnLA" runat="server" Text="LA Details" OnClick="btnLA_Click" />
                                    </div>
                                    <div class="bg-danger border-0 p-2 col newbgs">
                                        <i class="fa fa-pie-chart fa-2x"></i>
                                        <asp:Button ID="btnRR" runat="server" Text="R&R Details" OnClick="btnRR_Click" />
                                    </div>
                                    <div class="bg-vilet border-0 p-2 col newbgs">
                                        <i class="fa fa-file-pdf-o fa-2x"></i>
                                        <asp:Button ID="btnDocuments" runat="server" Text="Documents Details" OnClick="btnDocuments_Click" />
                                    </div>
                                    <div class="bg-default border-0 p-2 col newbgs">
                                        <i class="fa fa-briefcase fa-2x"></i>
                                        <asp:Button ID="btnGrievence" runat="server" Text="Grievence Details" OnClick="btnGrievence_Click" />
                                    </div>

                                </div>
                            </div>

                            <div class="tab-pane" id="divPDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                <div class="row m-0 mx-auto">
                                    <h6 class="bg-primary1 text-primary">Personal Details </h6>
                                </div>                                
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <table class="table tabstable table-default">
                                        <tbody>
                                            <tr>
                                                <th class="text-left w-20">Name</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPName" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">District</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPDist" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Father Name</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPFatherName" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Mandal</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPMandal" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Habitation</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPHabitation" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Cast</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPCast" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Gender</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPGender" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Phone</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPPhone" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Aadhaar Number</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPAadhaarNo" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Account Number</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPAccountNo" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Name of the Bank</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPBank" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Name of the Branch</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblPBranch" runat="server"></asp:Label></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                    
                                </div>
                            </div>

                            <div class="tab-pane" id="divLDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                <div class="row m-0">
                                    <h6 class="bg-success1 text-success">LA Details </h6>
                                </div> 
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <table class="table tabstable table-success">
                                        <tbody>
                                            <tr>
                                                <th class="text-left w-20">Name of the Project</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAProjectName" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">District</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLADist" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Sy.No</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLASyNo" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Mandal</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAMandal" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Extent under LA</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAExtentunderLA" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Village</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAVillage" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Extent under PN</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAExtentunderPN" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Extent under DD</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAExtentunderDD" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Extent under Award</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAExtentunderAward" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Payment Status</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAPaymentStatus" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-20">Amount</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAAmount" runat="server"></asp:Label></td>
                                                <th class="text-left w-20">Payment Date</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-28"><asp:Label ID="lblLAPaymentDate" runat="server"></asp:Label></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>                                
                            </div>

                            <div class="tab-pane" id="divRRDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                <div class="row m-0">
                                    <h6 class="bg-danger1 text-danger">R & R Details </h6>
                                </div>
                                <div class="row m-0">
                                    <h6 class="text-danger m-0 text-center mt-1">Name of the Project : <asp:Label ID="lblRRProjectName" runat="server" style="font-weight: 300;color: #111;font-size: 14px;"></asp:Label></h6>
                                </div> 
                                <div class="row m-0 mt-1" style="padding: 0px 0px 0px 10px;">
                                    <p class="bg-danger1 text-danger m-0 fw-bold">R & R Package : </p>
                                </div>
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <table class="table tabstable table-danger">
                                        <tbody>
                                            <tr>
                                                <th class="text-left w-29">One time assistance allowence</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRROneTimeassistance" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Transportation allowence</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRTransportation" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">Cattle shed & petty shops</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRCattle" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">One-Time amount to artisans & small Traders</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRROneTimeAmount" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">One-Time resettlement allowence</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRROnetimeResettlement" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Choice of Anninuty</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRChoice" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">Special provisions provided for SCs/STs</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRSpecial" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Total R&R benefits to be sanctioned</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRTotal" runat="server"></asp:Label></td>
                                            </tr>
                                         </tbody>
                                    </table>
                                </div>
                                <div class="row m-0" style="padding: 0px 0px 0px 10px;">
                                    <p class="bg-danger1 text-danger m-0 fw-bold">House Allocation : </p>
                                </div>
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <table class="table tabstable table-danger">
                                        <tbody>
                                            <tr>
                                                <th class="text-left w-29">Colony Name</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRColonyName" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Plot No</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRPlotNo" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">House Type</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRHouseType" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">House Stage</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRHouseStage" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">Toilet Stage</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRToiletStage" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Water Available</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRWater" runat="server"></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <th class="text-left w-29">Electrification</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRRElectrification" runat="server"></asp:Label></td>
                                                <th class="text-left w-29">Occupied Type</th>
                                                <td class="text-center w-2"> : </td>
                                                <td class="w-18"><asp:Label ID="lblRROccupiedType" runat="server"></asp:Label></td>
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                </div>
                            

                            <div class="tab-pane" id="divDocDetils" runat="server" role="tabpanel" style="padding: 10px;">
                                <div class="row m-0">
                                    <h6 class="bg-vilet1 text-vilet">Document Details</h6>
                                </div> 
                                
                                <%--Component	Extent	Date	Filepath--%>
                                                               
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <%--<table class="table tabstable table-default">
                                        <tbody>

                                        </tbody>
                                    </table> --%> 
                                    
                                    <div class="row">

                            <%--Component	Extent	Date	Filepath--%>
                            <div class="outer-wrapper" id="divAGData">

                                <asp:GridView ID="gvDocs" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                    Width="100%" EmptyDataText="No Data Found">

                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                            <ItemTemplate>
                                                <span>

                                                    <%# Container.DataItemIndex+1 %>
                                                     
                                                </span>
                                            </ItemTemplate>

                                            <ItemStyle HorizontalAlign="Center" Width="40px"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Component" >
                                            <ItemTemplate>
                                               
                                                <asp:Label ID="lblComponent" runat="server" Text='<%#Eval("Component") %>'></asp:Label>
                                                
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Extent" ItemStyle-Width="150" ItemStyle-HorizontalAlign="Right" >
                                            <ItemTemplate>
                                                <asp:Label ID="lblExtent" runat="server" Width="150" Text='<%#Eval("Extent") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Date" ItemStyle-Width="150" >
                                            <ItemTemplate>
                                                <asp:Label ID="lblDate" runat="server" Width="150" Text='<%#Eval("Date") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Download" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblFilepath" runat="server"  Text='<%#Eval("Filepath") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>
                                </asp:GridView>

                            </div>

                        </div>
                                       
                                </div>                           
                            </div>

                            <div class="tab-pane" id="divGrievanceDetails" runat="server" role="tabpanel" style="padding: 10px;">
                                <div class="row m-0">
                                    <h6 class="bg-primary1 text-primary">Grievance Details</h6>
                                </div>                                
                                <div class="row m-0" style="padding:10px;border-radius: 0px 0px 30px 30px;">
                                    <table class="table tabstable table-default">
                                        <tbody>

                                        </tbody>
                                    </table>     
                                </div>
                                <div class="row">
                                    <div class="col-md-3"></div>
                                     <%--<div class="col-md-3 text-center">
                                    

                                    <asp:HyperLink ID="hlSubmitGrievance" class="btn btn-primary" runat="server" NavigateUrl="~/Views/SubmitGrievance.aspx" Target="_blank" >Submit Grievance</asp:HyperLink>
                                    <asp:Button ID="btnTrack" class="btn btn-primary" runat="server" Text="Track Grievance"  />
                                        </div>--%>

                                    <div class="col-md-3">
                                              <div class="main-tab">               
                                                   <a href="SubmitGrievance.aspx" target="_blank"> 
                                                        <img src="../assets/images/submit.png" class="img-fluid" style="width:90%" /></a>
                                                </div>
                                         </div>
                                          <div class="col-md-3">
                                              <div class="main-tab"> 
                                                 <a href="#"> 
                                                     <img src="../assets/images/track.png" class="img-fluid"  style="width:90%"  /></a>
                                                </div>
                                          </div>


                                    <div class="col-md-3"></div>
                                </div>

                            </div>


                            <%--<div class="tabscontent">
                                
                                <ul class="nolist">
                                    <li><a href="#">Personal Details</a></li>
                                    <li><a href="#">LA Details</a></li>
                                    <li><a href="#">R&R Details</a></li>
                                    <li><a href="#">Documents Details</a></li>
                                    <li><a href="#">Grievence Details</a></li>
                                </ul>
                            </div>--%>
                        </div>
                    </div>
                </section>

                        </ContentTemplate>
                </asp:UpdatePanel>
                
            </main>
            <script src="/APRR/assets/js/footer.js"></script>
                


           

           
        </div>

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
