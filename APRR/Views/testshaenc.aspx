<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="testshaenc.aspx.cs" Inherits="APRR.Views.testshaenc" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />

    <%-- <link rel="stylesheet" href="../assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />

    <%--<script src="https://crypto-js.googlecode.com/svn/tags/3.1.2/build/rollups/sha256.js"></script>--%>
    <script src="../assets/js/sha256.js"></script>
    <style>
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

        /*p {
            text-align: justify;
            text-justify: inter-word;
        }*/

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
                gap: 10px;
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

        .footerlinks1 {
            padding-left: 0px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <main>
            <asp:HiddenField ID="Sha256ENC" runat="server" />
            <script src="/APRR/assets/js/header.js"></script>
            <section style="margin-top: 31px;">
                <div class="container" style="box-shadow: 0 1px 6px 0 rgb(32 33 36 / 28%);">
                    <div class="container" style="padding-bottom: 6px;">
                        <div class="serv-wrap text-center w-100" style="padding: 10px 0px 0px 10px;">
                            <div class="row">
                                <div class="row">
                                    <div class="col-md-4">
                                        <asp:TextBox runat="server" ID="txtaadhaar"></asp:TextBox>
                                    </div>
                                    <div class="col-md-4">
                                        <asp:Button runat="server" ID="btnsave" Text="save" OnClientClick="return encryptAadhaar();" OnClick="btnsave_Click" />
                                    </div>
                                    <%--//OnClick="btnsave_Click"--%>
                                    <div class="col-md-4">
                                        <asp:Label runat="server" ID="lblmsg" />
                                    </div>

                                </div>

                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <script src="/APRR/assets/js/footer.js"></script>
            <div class="hitCounter">
                <div style="display: flex; justify-content: center; align-items: center; gap: 15px; background: #003f6f; padding: 5px; border-radius: 20px; padding-right: 10px;">
                    <i class="fa fa-eye" style="float: left; background-color: #fff !important; padding: 5px; border-radius: 20px; color: #ff5e15;"></i>
                    <p style="margin: 0px; color: #fff;">
                        Visitors Count: <b style="margin-left: 10px; font-family: cursive; font-size: 20px;">
                            <asp:Label Style="color: White;" ID="lblVisitorsCount" runat="server"></asp:Label></b>
                    </p>
                </div>
            </div>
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
    <%--<script src="/APRR/assets/js/particles.min.js"></script>
    <script src="/APRR/assets/js/particle-int.js"></script>--%>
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
    <script type="text/javascript">
        $('.menu-item-has-children a').click(function () {
            //alert('hi');
            $('.menu-item-has-children ul').toggleClass('submenuvisible');
        });
    </script>
    <style type="text/css">
        @media (max-width: 768px) {
            .menu-item-has-children ul.list-unstyled.submenuvisible {
                display: block !important;
            }

            .menu-item-has-children ul {
                display: none !important;
            }
        }

        .blue-layer:before {
            background-color: transparent !important;
        }

        .sec-title-inner {
            width: 100% !important;
            max-width: 100% !important;
            position: relative;
        }

        .res-caro2 .text-center p {
            text-align: center !important;
            font-weight: 500 !important;
            font-size: 15px !important;
            color: #111 !important;
        }

        .m-0 .form-control,
        .m-0 * {
            margin: 0px !important;
        }

        .gap2 {
            column-gap: 20px;
            margin-bottom: 5px !important;
        }

        .doughnutgraphs .sec-title-inner {
            border-radius: 5px;
            background-color: #fff;
        }

        @media (min-width: 1200px) {


            .gap2 .form-group {
                width: 340px !important;
                min-width: 340px !important;
                max-width: 340px !important;
            }

            .gap2 select {
                background-color: #fff !important;
            }

            .sec-title-inner h6 {
                position: absolute;
                left: 38%;
                background-color: #ff5e15;
                color: #fff;
                padding: 5px 10px;
                border-radius: 20px;
                min-width: 140px;
                font-size: 16px;
                font-weight: 400;
            }
        }
    </style>
    <%--<script src="https://cdn.jsdelivr.net/npm/chart.js@3.0.0/dist/chart.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-data-labels@2.0.0"></script>--%>

    <script src="../assets/js/chartsJS.js"></script>

    <%--<script>
        function chart(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, flag) {


            //chart1
            var xValues1 = ["Acquired", "Balance"];
            var yValues1 = [acq1, bal1];
            var barColors1 = [
              "#834dcb",
              "#f57719"
              //"#2b5797",
              //"#e8c3b9",
              //"#1e7145"
              //"#834dcb",
              //         "#f57719"
            ];

            window.chart1 = new Chart("landOfAquisitionPhysical", {
                type: "doughnut",
                data: {
                    labels: xValues1,
                    datasets: [{
                        backgroundColor: barColors1,
                        data: yValues1
                    }]
                },
                options: {
                    title: {
                        display: true,
                        //  text: "World Wide Wine Production 2018"
                    }
                }
            });




            //chart 2
            var xValues2 = ["Incurred", "Balance"];
            var yValues2 = [acq2, bal2];
            var barColors2 = [
              "#2c9145",
              "#bb0ab1"
              //"#2b5797",
              //"#e8c3b9",
              //"#1e7145"
              ////"#2c9145",
              ////        "#bb0ab1"
            ];

            window.chart2 = new Chart("landOfAquisitionFinancial", {
                type: "doughnut",
                data: {
                    labels: xValues2,
                    datasets: [{
                        backgroundColor: barColors2,
                        data: yValues2
                    }]
                },
                options: {
                    title: {
                        display: true,
                        //  text: "World Wide Wine Production 2018"
                    }
                }
            });




            //chart 3
            var xValues3 = ["Completed", "Balance"];
            var yValues3 = [acq3, bal3];
            var barColors3 = [
              "#331d9f",
              "#c10048"
              //"#2b5797",
              //"#e8c3b9",
              //"#1e7145"
              ////"#331d9f",
              ////        "#c10048"
            ];

            window.chart3 = new Chart("rrPhysical", {
                type: "doughnut",

                data: {
                    labels: xValues3,
                    datasets: [{
                        backgroundColor: barColors3,
                        data: yValues3
                    }]
                },
                options: {
                    title: {
                        display: true,
                        //  text: "World Wide Wine Production 2018"
                    }
                }
            });

            //chart 4
            var xValues4 = ["Incurred", "Balance"];
            var yValues4 = [acq4, bal4, ];
            var barColors4 = [
              "#2e86de",
              "#fc5a8d"
              //"#2b5797",
              //"#e8c3b9",
              //"#1e7145"
              //"#2e86de",
              // "#fc5a8d"
            ];

            window.chart4 = new Chart("rrFinancial", {
                type: "doughnut",
                data: {
                    labels: xValues4,
                    datasets: [{
                        backgroundColor: barColors4,
                        data: yValues4
                    }]
                },
                options: {
                    title: {
                        display: true,
                        //  text: "World Wide Wine Production 2018"
                    }
                }
            });



        }

    </script>

    <script>




        $(function () {
            //lbltotallandacqphysical lbltotallandacqfinancial lblrrphysical lblrrfinancial
            debugger;

            $.ajax({
                type: "POST",
                url: "Home.aspx/GetProjects",
                dataType: "json",
                //data: post_data,
                contentType: "application/json",
                success: function (res) {
                    $("#ddlprojects").empty();
                    $("#ddlprojects").append($("<option value='-1'>select project</option>"));
                    $("#ddlprojects").append($("<option value='0'>ALL</option>"));
                    $("#ddldistricts").append($("<option value='-1'>select District</option>"));
                    //$("#ddldistricts").append($("<option value='0'>ALL</option>"));

                    //  $("#hdnproject").val(did);

                    $.each(res.d, function () {

                        //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                        $("#ddlprojects").append($("<option></option>").val(this['Value']).html(this['Text']));
                    })
                }
            });


            var post_data = JSON.stringify({ "ProjectID": "0", "DistrictID": "0" });
            $.ajax({
                type: "POST",
                url: "Home.aspx/GetProjectData",
                dataType: "json",
                data: post_data,
                contentType: "application/json",
                success: function (res) {
                    debugger;
                    var Result = res.d;


                    var totallandacqphysical = Result[0]['Total_Extent_1'];
                    var totallandacqfinancial = Result[0]['Total_Cost_2'];
                    var rrphysical = Result[0]['Total_Extent_3'];
                    var rrfinancial = Result[0]['Total_Extent_4'];

                    $('#lbltotallandacqphysical').text(totallandacqphysical);
                    $('#lbltotallandacqfinancial').text(totallandacqfinancial);
                    $('#lblrrphysical').text(rrphysical);
                    $('#lblrrfinancial').text(rrfinancial);

                    var acq1 = Result[0]['Acquired_Extent_1'];
                    var bal1 = Result[0]['Balance_Extent_1'];
                    var acq2 = Result[0]['Acquired_Cost_2'];
                    var bal2 = Result[0]['Balance_Cost_2'];
                    var acq3 = Result[0]['Acquired_Extent_3'];
                    var bal3 = Result[0]['Balance_Extent_3'];
                    var acq4 = Result[0]['Acquired_Extent_4'];
                    var bal4 = Result[0]['Balance_Extent_4'];



                    chart(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'L');

                }
            });



        });


        $("#ddlprojects").on("change", function () {

            var ProjectID = $(this).val();
            var post_data = JSON.stringify({ "ProjectID": $("#ddlprojects option:selected").val() });

            if (ProjectID == -1) {
                $("#ddldistricts").empty();
                $("#ddldistricts").append($("<option value='-1'>select District</option>"));
            }
            else if (ProjectID == 0) {
                $("#ddldistricts").empty();
                $("#ddldistricts").append($("<option value='-1'>select District</option>"));
                $("#ddldistricts").append($("<option value='0'>ALL</option>"));


                var post_data = JSON.stringify({ "ProjectID": $("#ddlprojects option:selected").val(), "DistrictID": "0" });
                $.ajax({
                    type: "POST",
                    url: "Home.aspx/GetProjectData",
                    dataType: "json",
                    data: post_data,
                    contentType: "application/json",
                    success: function (res) {

                        var Result = res.d;


                        var totallandacqphysical = Result[0]['Total_Extent_1'];
                        var totallandacqfinancial = Result[0]['Total_Cost_2'];
                        var rrphysical = Result[0]['Total_Extent_3'];
                        var rrfinancial = Result[0]['Total_Extent_4'];

                        $('#lbltotallandacqphysical').text(totallandacqphysical);
                        $('#lbltotallandacqfinancial').text(totallandacqfinancial);
                        $('#lblrrphysical').text(rrphysical);
                        $('#lblrrfinancial').text(rrfinancial);

                        var acq1 = Result[0]['Acquired_Extent_1'];
                        var bal1 = Result[0]['Balance_Extent_1'];
                        var acq2 = Result[0]['Acquired_Cost_2'];
                        var bal2 = Result[0]['Balance_Cost_2'];
                        var acq3 = Result[0]['Acquired_Extent_3'];
                        var bal3 = Result[0]['Balance_Extent_3'];
                        var acq4 = Result[0]['Acquired_Extent_4'];
                        var bal4 = Result[0]['Balance_Extent_4'];



                        chart(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'C');

                    }
                });
            }
            else {

                $.ajax({
                    type: "POST",
                    url: "Home.aspx/GetDistricts",
                    dataType: "json",
                    data: post_data,
                    contentType: "application/json",
                    success: function (res) {
                        $("#ddldistricts").empty();
                        $("#ddldistricts").append($("<option value='0'>ALL</option>"));

                        $("#hdnproject").val(ProjectID);

                        $.each(res.d, function () {

                            //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                            $("#ddldistricts").append($("<option></option>").val(this['Value']).html(this['Text']));
                        })
                    }
                });



                var post_data = JSON.stringify({ "ProjectID": $("#ddlprojects option:selected").val(), "DistrictID": "0" });
                $.ajax({
                    type: "POST",
                    url: "Home.aspx/GetProjectData",
                    dataType: "json",
                    data: post_data,
                    contentType: "application/json",
                    success: function (res) {

                        var Result = res.d;


                        var totallandacqphysical = Result[0]['Total_Extent_1'];
                        var totallandacqfinancial = Result[0]['Total_Cost_2'];
                        var rrphysical = Result[0]['Total_Extent_3'];
                        var rrfinancial = Result[0]['Total_Extent_4'];

                        $('#lbltotallandacqphysical').text(totallandacqphysical);
                        $('#lbltotallandacqfinancial').text(totallandacqfinancial);
                        $('#lblrrphysical').text(rrphysical);
                        $('#lblrrfinancial').text(rrfinancial);

                        var acq1 = Result[0]['Acquired_Extent_1'];
                        var bal1 = Result[0]['Balance_Extent_1'];
                        var acq2 = Result[0]['Acquired_Cost_2'];
                        var bal2 = Result[0]['Balance_Cost_2'];
                        var acq3 = Result[0]['Acquired_Extent_3'];
                        var bal3 = Result[0]['Balance_Extent_3'];
                        var acq4 = Result[0]['Acquired_Extent_4'];
                        var bal4 = Result[0]['Balance_Extent_4'];



                        chart(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'C');

                    }
                });

            }

        });

        $("#ddldistricts").on("change", function () {

            debugger;
            var DistrictID = $(this).val();
            var post_data = JSON.stringify({ "ProjectID": $("#ddlprojects option:selected").val(), "DistrictID": $("#ddldistricts option:selected").val() });


            $.ajax({
                type: "POST",
                url: "Home.aspx/GetProjectData",
                dataType: "json",
                data: post_data,
                contentType: "application/json",
                success: function (res) {
                    debugger;
                    var Result = res.d;

                    var totallandacqphysical = Result[0]['Total_Extent_1'];
                    var totallandacqfinancial = Result[0]['Total_Cost_2'];
                    var rrphysical = Result[0]['Total_Extent_3'];
                    var rrfinancial = Result[0]['Total_Extent_4'];

                    $('#lbltotallandacqphysical').text(totallandacqphysical);
                    $('#lbltotallandacqfinancial').text(totallandacqfinancial);
                    $('#lblrrphysical').text(rrphysical);
                    $('#lblrrfinancial').text(rrfinancial);

                    var acq1 = Result[0]['Acquired_Extent_1'];
                    var bal1 = Result[0]['Balance_Extent_1'];
                    var acq2 = Result[0]['Acquired_Cost_2'];
                    var bal2 = Result[0]['Balance_Cost_2'];
                    var acq3 = Result[0]['Acquired_Extent_3'];
                    var bal3 = Result[0]['Balance_Extent_3'];
                    var acq4 = Result[0]['Acquired_Extent_4'];
                    var bal4 = Result[0]['Balance_Extent_4'];


                    chart(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'C');


                }
            });



        });
    </script>

    <%--  <script>
        var ctx = document.getElementById("landOfAquisitionPhysical").getContext('2d');
        var myChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ["Aquired", "Balanced"],
                datasets: [{
                    backgroundColor: [
                       //"#2ebdca",
                       //"#284566"
                       "#834dcb",
                       "#f57719"
                    ],
                    data: [65, 35]
                }]
            }
        });
    </script>
    <script>
        var ctx = document.getElementById("landOfAquisitionFinancial").getContext('2d');
        var myChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ["Aquired", "Balanced"],
                datasets: [{
                    backgroundColor: [
                      "#2c9145",
                      "#bb0ab1"
                    ],
                    data: [65, 35]
                }]
            }
        });
    </script>
    <script>
        var ctx = document.getElementById("rrPhysical").getContext('2d');
        var myChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ["Aquired", "Balanced"],
                datasets: [{
                    backgroundColor: [
                      "#331d9f",
                      "#c10048"
                    ],
                    data: [65, 35]
                }]
            }
        });
    </script>
    <script>
        var ctx = document.getElementById("rrFinancial").getContext('2d');
        var myChart = new Chart(ctx, {
            type: 'doughnut',
            data: {
                labels: ["Aquired", "Balanced"],
                datasets: [{
                    backgroundColor: [
                      "#2e86de",
                      "#fc5a8d"
                    ],
                    data: [65, 35]
                }]
            }
        });
    </script>
    <style>
        @media (min-width: 1200px) {
            #menuskip1 .feat-caro,
            #menuskip1 .feat-wrap,
            #menuskip1 .slick-slide {
                height: 400px !important;
            }

            .para p {
                font-size: 13px;
            }
        }

        @media (min-width: 920px) {
            .doughnutgraphs .col-lg-2 {
                width: 22% !important;
            }

            .doughnutgraphs .col-lg-5 {
                width: 38% !important;
            }
        }

        .slick-initialized .slick-slide {
            margin-right: 5px;
        }

        .feat-caro > button.slick-arrow i {
            color: #ff5e15;
        }

        .title-with-shape:before {
            display: none !important;
        }
    </style>
    <%-- <script type="text/javascript">
        function startScrolling() {
            var scrollSpeed = 6000;
            var scrollBox = document.querySelector(".scroll1");
            var scrollInterval;

            function scrollDown() {
                scrollInterval = setInterval(function () {
                    scrollBox.scrollTop += 1;
                    if (scrollBox.scrollTop >= scrollBox.scrollHeight - scrollBox.clientHeight) {
                        clearInterval(scrollInterval);
                        setTimeout(function () {
                            scrollBox.scrollTop = 0;
                            if (!scrollBox.dataset.isPaused) {
                                scrollDown();
                            }
                        }, scrollSpeed);
                    }
                }, 30);
            }

            function stopScrolling() {
                clearInterval(scrollInterval);
            }

            scrollDown();

            scrollBox.addEventListener("mouseenter", function () {
                this.dataset.isPaused = "true";
                stopScrolling();
            });

            scrollBox.addEventListener("mouseleave", function () {
                this.dataset.isPaused = "false";
                scrollSpeed = 6000;
                scrollDown();
            });
        }

        window.onload = function () {
            startScrolling();
        };

    </script>
    <script type="text/javascript">
        (function () {

            function scroller(speed) {

                var scroll = $('div.scroll2');// Sets the div with a class of scroll as a variable

                var height = scroll.height(); // Gets the height of the scroll div

                var topAdj = -height - 30; /* '-height' turns the height of the UL into a negative #, 
               * '- 50' subtracts an extra 50 pixels from the height of 
        			 * the div so that it moves the trail of the UL higher to 
							 * the top of the div before the animation ends
							 */

                var isPaused = false; // Flag to keep track of animation pause state

                scroll.animate({
                    'top': [topAdj, 'linear']
                }, speed, function () {
                    scroll.css('top', 80); //resets the top position of the UL for the next cycle
                    if (!isPaused) {
                        scroller(8000); // Recalls the animation cycle to begin.
                    }
                });

                // Pause and resume animation on mouseenter and mouseleave events
                scroll.on('mouseenter', function () {
                    isPaused = true;
                    scroll.stop();
                }).on('mouseleave', function () {
                    isPaused = false;
                    //var remainingTime = speed * (1 - (scroll.position().top - topAdj) / (-height));
                    //scroller(remainingTime);
                    //scroller(6000);
                    scroller(8000);
                });
            }

            scroller(8000);

        })();
    </script>
    <script type="text/javascript">
        (function () {

            function scroller(speed) {

                var scroll = $('div.scroll3');// Sets the div with a class of scroll as a variable

                var height = scroll.height(); // Gets the height of the scroll div

                var topAdj = -height - 30; /* '-height' turns the height of the UL into a negative #, 
               * '- 50' subtracts an extra 50 pixels from the height of 
        			 * the div so that it moves the trail of the UL higher to 
							 * the top of the div before the animation ends
							 */

                var isPaused = false; // Flag to keep track of animation pause state

                scroll.animate({
                    'top': [topAdj, 'linear']
                }, speed, function () {
                    scroll.css('top', 80); //resets the top position of the UL for the next cycle
                    if (!isPaused) {
                        scroller(8000); // Recalls the animation cycle to begin.
                    }
                });

                // Pause and resume animation on mouseenter and mouseleave events
                scroll.on('mouseenter', function () {
                    isPaused = true;
                    scroll.stop();
                }).on('mouseleave', function () {
                    isPaused = false;
                    //var remainingTime = speed * (1 - (scroll.position().top - topAdj) / (-height));
                    //scroller(remainingTime);
                    //scroller(6000);
                    scroller(8000);
                });
            }

            scroller(8000);

        })();
    </script>--%>

    <script>
        
        function encryptAadhaar() {
            debugger;
            var AadharNo = $('#txtaadhaar').val();

      // Hash Aadhaar number using SHA-256
            var hashedAadhaar = CryptoJS.SHA256(AadharNo);
      return hashedAadhaar.toString(CryptoJS.enc.Hex);
    }

    // Example usage
        //var aadhaarNumber = "123456789012"; // Replace with the actual Aadhaar number
        var AadharNo = $('#txtaadhaar').val();
        var encryptedAadhaar = encryptAadhaar(AadharNo);
        //console.log("Encrypted Aadhaar:", encryptedAadhaar);
        $('#Sha256ENC').val(encryptedAadhaar);
  </script>

</body>
</html>
