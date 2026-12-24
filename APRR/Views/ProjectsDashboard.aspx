<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProjectsDashboard.aspx.cs" Inherits="APRR.Views.ProjectsDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
     <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Monitoring and Management</title>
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
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        /*header {
            height: 150px;
        }*/

        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
            margin-top: 50px !important;
        }
        /*.copyright {
            position: absolute !important;
            bottom: 0px;
        }*/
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
    </style>
    <style>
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
    </style>
    <style>
        .table-striped > tbody > tr:nth-of-type(odd) > * {
            background-color: #f5f5f5 !important;
        }

        .table-striped > tbody > tr:nth-of-type(even) > * {
            background-color: rgba(0,0, 0, 0.075) !important;
        }
    </style>
    <style>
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
                min-height: 102px;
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
    </style>
    <style>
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
    </style>


    <script>
        // divtotalpdf divdistricts divmandals divvillages
        $(document).ready(function () {

            $('#divtotalpdf').hide();
            $('#divdistricts').hide();
            $('#divmandals').hide();
            $('#divvillages').hide();

        });


        function checkproject() {
            //ddlproject
            var proj = $('#ddlproject')
            if (proj.val() == "0") {

                alert('Please select a project');
            }
            else {

            }

        }


        function getprojname() {
            //lblprojectname ddlproject Project Name

            var projVal = $('#ddlproject').find(":selected").val();
            var projName = $('#ddlproject').find(":selected").text();
            if (projVal == "0") {
                $('#divtotalpdf').hide();
                $('#lblprojectname').text('');
                return false;
            }
            else {
                $('#divtotalpdf').show();
                $('#lblprojectname').text(projName);
                return false;
            }
        }

        function OpenDistricts() {
           
        
            $('#divdistricts').show();
        }
        function OpenMandals() {

            
            $('#divmandals').show();
        }
        function OpenVillages() {


            $('#divvillages').show();
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <main>

            <script src="/APRR/assets/js/header.js"></script>
            <section style="width: 100%; margin-bottom: 25px;">
                <div class="container">
                    <asp:UpdatePanel ID="up1" runat="server">
                        <ContentTemplate>

                               <div class="col-md-12">
                        <h3 class="contacts" id="lblprojectname"></h3>
                        <div class="card">
                            <br />
                            <div class="row m-0 p-2">
                                <div class="col-sm-4">

                                    <asp:DropDownList ID="ddlproject" runat="server" CssClass="form-control"
                                        Style="font-size: 18px">

                                        <asp:ListItem Value="0">--Select--</asp:ListItem>
                                        <asp:ListItem Value="1">Polavaram Irrigation Project</asp:ListItem>
                                        <asp:ListItem Value="2">Rayalaseema Lift Scheme</asp:ListItem>
                                        <asp:ListItem Value="3">Somasila Project</asp:ListItem>
                                        <asp:ListItem Value="4">Gandikota Reservoir Project</asp:ListItem>
                                        <asp:ListItem Value="5">BRR Vamsadhara Project</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                                <div class="col-auto">
                                    <button class="btn btn-primary" disabled="disabled">Land Aquisition</button>
                                </div>
                                <div class="col-sm-1">
                                   <%-- <button class="btn btn-primary" onclick="getprojname()">R & R</button>--%>
                                     <asp:Button ID="btnRR" runat="server" Text="R & R" CssClass="btn btn-primary" OnClientClick="return getprojname()" />
                                </div>

                            </div>
                        </div>
                        <br />
                        <div class="registrationform m-0" id="divtotalpdf">
                            <div class="row m-0">
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box bg-primary" style="background-color: #003f6f !important;" onclick="return OpenDistricts()">
                                        <div class="count">
                                            <h5>
                                                <label id="lbltotalpdfcount">12345567</label>
                                            </h5>
                                        </div>
                                        <div class="name">
                                            <h6 style="font-size: 15px !important;">Total PDF's</h6>
                                        </div>
                                        <div class="progress" style="height: 10px;">
                                            <div class="progress-bar progress-bar-striped bg-primary" style="width: 90%" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <div class="registrationform m-0" id="divdistricts">
                            <div class="row m-0">
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box bg-primary" onclick="return OpenMandals()">
                                        <div class="count">
                                            <h5>43210</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Nellore</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-primary" style="width: 90%" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box bg-info">
                                        <div class="count">
                                            <h5>4567890</h5>
                                        </div>
                                        <div class="name">
                                            <h6>East Godavari</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-info" style="width: 70%" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box bg-success">
                                        <div class="count">
                                            <h5>7654321</h5>
                                        </div>
                                        <div class="name">
                                            <h6>West Godavari</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-success" style="width: 85%;" role="progressbar" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box bg-danger">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Krishna</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-danger" style="width: 50%;" role="progressbar" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box bg-warning">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Kadapa</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-warning" style="width: 60%" role="progressbar" aria-valuenow="60" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box bg-primary">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Ananthapur</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar progress-bar-striped bg-primary" style="width: 40%;" role="progressbar" aria-valuenow="40" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <div class="registrationform m-0" id="divmandals">
                            <h5 class="formmainheading">Nellore District - Mandals</h5>
                            <div class="row m-0">
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light" onclick="return OpenVillages()">
                                        <div class="count">
                                            <h5>43210</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Kovuru</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-primary" style="width: 90%" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>4567890</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Buchireddypalem</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-info" style="width: 70%" role="progressbar" aria-valuenow="70" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>7654321</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Alluru</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-success" style="width: 85%;" role="progressbar" aria-valuenow="85" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Marripadu</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-danger" style="width: 50%;" role="progressbar" aria-valuenow="50" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Manubolu</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-warning" style="width: 60%" role="progressbar" aria-valuenow="60" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Sangam</h6>
                                        </div>
                                        <div class="progress">
                                            <div class="progress-bar bg-primary" role="progressbar" aria-valuenow="90" aria-valuemin="0" aria-valuemax="100"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <div class="registrationform m-0" id="divvillages">
                            <h5 class="formmainheading">Kovuru Mandal - Villages</h5>
                            <div class="row m-0">
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>43210</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Rajupalem</h6>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>4567890</h5>
                                        </div>
                                        <div class="name">
                                            <h6>B.N kandriga</h6>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>7654321</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Ramvaram</h6>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3 mt-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Saguturu</h6>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Some Village Name1</h6>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <div class="box1 bg-light">
                                        <div class="count">
                                            <h5>12345</h5>
                                        </div>
                                        <div class="name">
                                            <h6>Some Village Name2</h6>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                 
                </div>
            </section>

            <script src="/APRR/assets/js/footer.js"></script>

        </main>
    </form>
    <%--<script src="../assets/js/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>

    <script src="/APRR/assets/js/popper.min.js"></script>
    <script src="/APRR/assets/js/wow.min.js"></script>
    <script src="/APRR/assets/js/counterup.min.js"></script>
    <script src="/APRR/assets/js/jquery.fancybox.min.js"></script>
    <script src="/APRR/assets/js/perfect-scrollbar.min.js"></script>
    <script src="/APRR/assets/js/slick.min.js"></script>
    <script src="/APRR/assets/js/particles.min.js"></script>
    <script src="/APRR/assets/js/particle-int.js"></script>
    <script src="/APRR/assets/js/custom-scripts.js"></script>
    <%--<script src="/APRR/assets/js/main.js"></script>--%>
    <style>
        @media (max-width: 768px) {
            .topbar {
                display: none !important;
            }

            nav {
                padding-left: 0px !important;
                height: 100%;
            }

            .menu-wrap {
                padding: 15px;
                background-color: #245076;
            }

                .menu-wrap nav {
                    height: 100% !important;
                    min-height: 100% !important;
                }

            .headertoggle {
                padding-right: 0px !important;
            }

            .feat-item {
                height: 100% !important;
            }

            .slick-dots > li button {
                background-color: var(--theme-color) !important;
            }
        }

        @media (max-width: 850px) {
            .feat-item {
                padding: 13rem 0 0rem !important;
            }
        }
    </style>
    <script type="text/javascript">
        var $affectedElements = $("*");
        $affectedElements.each(function () {
            var $this = $(this);
            $this.data("orig-size", $this.css("font-size"));
        });

        $("#btn-increase").click(function () {

            $("p, a, li, td, th, span, label").css("font-size", "15px");

            $("h1, h2, h3, h4, h5, h6").css("font-size", "17px");

        })

        $("#btn-decrease").click(function () {
            $("p, a, li, td, th, span, label").css("font-size", "12px");

            $("h1, h2, h3, h4, h5, h6").css("font-size", "15px");
        })

        $("#btn-orig").click(function () {
            $affectedElements.each(function () {
                var $this = $(this);
                $this.css("font-size", $this.data("orig-size"));
            });
        })

        function changeFontSize(direction) {
            $affectedElements.each(function () {
                var $this = $(this);
                $this.css("font-size", parseInt($this.css("font-size")) + direction);
            });
        }



        $(".color1").click(function () {
            $(".menu-wrap").css("background", "#e12454");
            $(".topbar").css("background", "#e12454");


        });
        $(".color2").click(function () {
            $(".menu-wrap").css("background", "#5cb75c");
            $(".topbar").css("background", "#5cb75c");
        });

        $(".color3").click(function () {
            $(".menu-wrap").css("background", "#33b2dc");
            $(".topbar").css("background", "#33b2dc");
        });
        $(".color4").click(function () {
            $(".menu-wrap").css("background", "#245076");
            $(".topbar").css("background", "#245076");
        });

        $(".nocolor").click(function () {
            $("body").css({ "-moz-filter": "grayscale(0%)", "-webkit-filter": "grayscale(0%)", "filter": "white", "filter": "grayscale(0%)" });

            $("body").css("background", "url(../images/bg-ts.jpg)");

        });

        $(".color1").click(function () {
            $("body").css({ "-moz-filter": "grayscale(0%)", "-webkit-filter": "grayscale(0%)", "filter": "white", "filter": "grayscale(0%)" });

            $("body").css("background", "url(../images/bg-ts.jpg)");

        });
    </script>
    <style>
        @media (max-width: 768px) {
            .topbar {
                display: none !important;
            }

            nav {
                padding-left: 0px !important;
                height: 100%;
            }

            .menu-wrap {
                padding: 15px;
                background-color: #245076;
            }

                .menu-wrap nav {
                    height: 100% !important;
                    min-height: 100% !important;
                }

            .headertoggle {
                padding-right: 0px !important;
            }

            .feat-item {
                height: 100% !important;
            }

            .slick-dots > li button {
                background-color: var(--theme-color) !important;
            }
        }

        @media (max-width: 850px) {
            .feat-item {
                padding: 13rem 0 0rem !important;
            }
        }
    </style>
    <script type="text/javascript">
        $('.menu-item-has-children a').click(function () {
            //alert('hi');
            $('.menu-item-has-children ul').toggleClass('submenuvisible');
        });
    </script>
    <style>
        @media (max-width: 768px) {
            .menu-item-has-children ul.list-unstyled.submenuvisible {
                display: block !important;
            }

            .menu-item-has-children ul {
                display: none !important;
            }
        }
    </style>

    <style type="text/css">
        .box1 .name h6 {
            font-size: 12px !important;
            font-weight: 100 !important;
        }

        .formmainheading {
            font-size: 12px;
            padding: 4px 10px;
            display: inline-block;
            margin: 0px 10px;
            border-radius: 40px;
        }

        .box, .box1 {
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 10px;
        }

            .box .count h5 {
                color: #fff !important;
            }

            .box .name h6 {
                color: #fff !important;
                font-size: 12px !important;
                font-weight: 100 !important;
            }

        .bg-primary .progress-bar {
            background-color: #975f11 !important;
        }

        .bg-success .progress-bar {
            background-color: #01562f !important;
        }

        .bg-danger .progress-bar {
            background-color: #a10110 !important;
        }

        .bg-info .progress-bar {
            background-color: #107083 !important;
        }

        .bg-warning .progress-bar {
            background-color: #a97e00 !important;
        }

        .progress {
            height: 5px;
        }
    </style>
</body>
</html>
