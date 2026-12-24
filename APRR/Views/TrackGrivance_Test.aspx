<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrackGrivance_Test.aspx.cs" Inherits="APRR.TrackGrivance_Test" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />
    <style>
        /*header {
            height: 150px;
        }*/

        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
        }

        .copyright {
            position: absolute !important;
            bottom: 0px;
        }

        .card table tr td:first-child, .card table tr td:last-child {
            text-align: center;
        }

        .card table thead {
            color: #fff;
            background: #003f6f;
        }

        body {
            min-height: 100vh;
        }

        .main-tab h3 {
            padding: 15px;
            background-color: #003f6f;
            color: white;
            text-align: center;
            font-size: 20px;
        }

        /*only for before login css requiring body*/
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
                    min-width: 250px !important;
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

        .para {
            word-break: break-all;
        }

        .form-control {
            background-color: transparent;
            border: 1px solid #5a688f;
        }

        header .menu-wrap {
            background-image: linear-gradient(90deg, rgba(0, 63, 111) 36%,rgba(75, 209, 80)) 100%);
        }

        .solutions-list > li > h4 {
            color: #fff;
        }

        @media (min-width: 768px) {
            .logo {
                min-height: 50px;
            }
        }

        @media (min-width: 769px) {
            .logo {
                min-height: 115px;
            }
        }

        @media(max-width:480px) {
            .left-img {
                width: 50% !important;
            }

            .right-img {
                width: 50% !important;
            }
        }

        p {
            text-align: justify;
            text-justify: inter-word;
        }

        @media screen and (max-width:968px) {
            .menu-wrap {
                padding: 23px !important;
                margin-top: 0px !important;
            }

            nav .list-unstyled {
                z-index: 1111;
            }
        }

        /*only for before login css requiring body*/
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
                    min-width: 250px !important;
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

        .nav-pills .nav-link.active, .nav-pills .show > .nav-link {
            background: none !important;
        }

        .nav-pills .nav-link {
            border-radius: 0px;
            border: 0;
            margin: 0px 10px;
            color: none;
            padding: 4px 14px;
        }

        .copyright {
            position: initial !important;
        }

        .main-text {
            text-align: center;
            margin: 0 auto;
            background: linear-gradient(90deg, #00761F 13.11%, #00B42F 149.12%);
            padding: 8px;
            width: 19%;
            border-radius: 30px;
            font-weight: 400;
            color: white;
        }

        @media only screen and (max-width:628px) {

            .radio_btn_ttle {
                display: block !important;
            }

            .radio_btn {
                width: 50%;
            }
        }

        .h3 {
            background-color: #198754;
            text-align: center;
            border-radius: 10px;
            color: #fff;
        }
    </style>
    <script type="text/javascript">
        function validatedata() {
            if (document.getElementById('<%= txtAadharNum.ClientID %>').value == "") {
                //Message('Error', 'Please Enter Aadhar Number', 'error');
                alert("Please Enter Aadhar Number");
                document.getElementById('<%= txtAadharNum.ClientID %>').focus();
                return false;
            }

       <%-- if (document.getElementById('<%= txtadhar.ClientID %>').value == "") {
            //Message('Error', 'Please Enter Aadhar Number', 'error');
            alert("Please Enter Aadhar Number");
            document.getElementById('<%= txtadhar.ClientID %>').focus();
            return false;
        }
        else
        {
            $('#divDetails').css("display", "block");
        }--%>
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>

        <div class="container">
            <div class="card-style1" style="padding-top: 18px; margin-top: 42px; margin-bottom: 18px; position: relative">
                <%--<h5 class="main-text">Submit Grievance</h5>--%>
                <div style="text-align: center">
                    <img src="../assets/images/track.png" style="width: 250px" />
                </div>
                <a href="Grievances.aspx" class="btn btn-primary" style="position: absolute; top: 18px; right: 18px"><i class="fa fa-arrow-left" aria-hidden="true">back</i></a>
                <div class="row">
                    <div class="col-md-4">
                        <label><b>Enter Aadhar Number<span style="color: red">*</span></b>:</label>
                    </div>
                    <div class="col-sm-4">

                        <asp:TextBox runat="server" ID="txtAadharNum" placeholder="Enter Aadhar Number" CssClass="form-control" onkeyup="mask();"
                            MaxLength="12"></asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <asp:Button ID="btnsearch" runat="server" class="btn btn-primary" Text="Search" />
                    </div>
                    <%--OnClientClick="return validatedata()"--%>
                </div>

                <div class="row" id="DivDetails" runat="server" visible="false">
                    <h3>Personal Details </h3>
                    <div class="col-md-4">
                        <label>District :</label>
                        <%-- <label id="lblDis" runat="server">Hyderabad</label>--%>
                        <asp:TextBox runat="server" ID="txtDist" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Mandal :</label>
                        <asp:TextBox runat="server" ID="txtmand" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Village :</label>
                        <asp:TextBox runat="server" ID="txtvlg" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Full Name :</label>
                        <asp:TextBox runat="server" ID="txtname" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Aadhar Number :</label>
                        <asp:TextBox runat="server" ID="txtAdhar" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Ration Card No:</label>
                        <asp:TextBox runat="server" ID="txtRationCard" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Voter ID No:</label>
                        <asp:TextBox runat="server" ID="txtVoteId" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Age :</label>
                        <asp:TextBox runat="server" ID="txtAge" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Caste:</label>
                        <asp:TextBox runat="server" ID="txtCaste" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Phone Number:</label>
                        <asp:TextBox runat="server" ID="txtPhone" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="col-md-4">
                        <label>Occupation:</label>
                        <asp:TextBox runat="server" ID="txtOcuptn" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Grivance Type:</label>
                        <asp:TextBox runat="server" ID="txtGivType" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label>Grievance Given:</label>
                        <%-- <asp:TextBox runat="server" ID="txtGivGive" CssClass="form-control"></asp:TextBox>--%>
                        <asp:LinkButton ID="LnkGrievance" runat="server"></asp:LinkButton>
                        <%--  <a href="" target="_blank" runat="server" id=""><i class="fa fa-file-pdf-o fa-2x pink"></i></a>--%>
                        <asp:HyperLink ID="fileProof1view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server">View / Download</asp:HyperLink>

                    </div>
                    <div>
                        <asp:Button ID="BtnGetDetails" runat="server" class="btn btn-success pull-right" Text="Get Details" />
                    </div>
                    <br />
                </div>




            </div>
            <asp:HiddenField ID="hdnaadhaar" runat="server" />
        </div>


    </form>
    <script src="../assets/js/footer.js"></script>
    <%--<script src="/APRR/assets/js/header.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script>
        function mask() {
            debugger;
            var onum = $('#txtAadharNum').val();
            //var arronum = new Array();
            //for (i = 0; i < onum.length; i++) {
                var fnum = $('#hdnaadhaar').val();
                fnum = fnum + onum.substring(onum.length - 1)
                $('#hdnaadhaar').val(fnum);
          //  }
            var mask = onum.substring(0, 9).replace(/\d/g, "*")
            var last4 = onum.substring(onum.length - 4);
            if (onum.length > 8) {
               // $('#txtAadharNum').val(mask + last4);
            }
            else {
                $('#txtAadharNum').val(mask);
            }
        }
    </script>
</body>

</html>
