<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Doughnut.aspx.cs" Inherits="APRR.Views.Doughnut" %>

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
      <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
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
        <%--<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.9.4/Chart.js"></script>--%>


    <script src="../assets/js/chartsJS.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <div>

          <section style="box-shadow: 0 1px 6px 0 rgb(32 33 36 / 28%)">
                <div class="w-100  blue-layer opc7 position-relative" style="padding: 0px;">
                    <div class="d-md-flex justify-content-center align-items-center gap2 m-0 p-1 text-white" style="background: #003f6f;">
                        <h6 class="mb-4 text-white">Status of LA & RR</h6>
                        <div class="form-group">
                            <asp:DropDownList ID="ddlprojects" runat="server" CssClass="form-control" Style="font-size: 15px">
                            </asp:DropDownList>
                            <asp:HiddenField runat="server" ID="hdnproject" />
                        </div>
                        <div class="form-group">
                            <asp:DropDownList ID="ddldistricts" runat="server" CssClass="form-control" Style="font-size: 15px">
                            </asp:DropDownList>
                            <asp:HiddenField runat="server" ID="hdndistrict" />
                            <%-- <select class="form-control">
                                                    <option>Select District</option>
                                                    <option>All</option>
                                                    <option>Some District</option>
                                                </select>--%>
                        </div>
                    </div>
                 <%--   <div class="container">
                        <div class="serv-wrap text-center w-100">
                            <div class="row res-caro2 doughnutgraphs">
                                <div class="col-md-6 col-sm-6 col-lg-6">
                                    <div class="sec-title-inner d-inline-block">
                                        <h6 class="mb-2">Land of Aquisition</h6>
                                        <div class="row">
                                            <div class="col-md-6"> 
                                                <div  id="divlandacqphy">
                                                     <canvas id="landOfAquisitionPhysical"></canvas>
                                                </div>
                                               
                                                <div class="text-center mt-2">
                                                    <p>Physical: <span id="lbltotallandacqphysical"></span></p>
                                                </div>
                                            </div>
                                            <div class="col-md-6" >
                                                <div id="divlandacqfin">
                                                      <canvas id="landOfAquisitionFinancial"></canvas>
                                                </div>
                                              
                                                <div class="text-center mt-2">
                                                    <p>Financial: <span id="lbltotallandacqfinancial"></span></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 col-sm-6 col-lg-6">
                                    <div class="sec-title-inner d-inline-block">
                                        <h6 class="mb-2">R&R</h6>
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div  id="divrrphy">
                                                    <canvas id="rrPhysical"></canvas>
                                                </div>
                                                
                                                <div class="text-center mt-2">
                                                    <p>PDF's: <span id="lblrrphysical"></span></p>
                                                </div>
                                            </div>
                                            <div class="col-md-6" >
                                                <div  id="divrrfin">
                                                    <canvas id="rrFinancial"></canvas>
                                                </div>
                                                
                                                <div class="text-center mt-2">
                                                    <p>Financial: <span id="lblrrfinancial"></span></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="facts-wrap thm-layer opc1 text-center position-relative overflow-hidden brd-rd5 w-100" style="margin-top: 0px; display: none;">
                            <div class="parallax-bg zoom-anim back-blend-multiply patern-bg thm-bg" style="background-image: url(../assets/images/pattern-bg1.png);"></div>
                            <div class="row">
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">18</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Experience</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">502</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Complete Projects</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">120</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Works Employed</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">12</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Running Projects</h4>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>--%>
                </div>
            </section>
          <div class="container">
                        <div class="serv-wrap text-center w-100">
                            <div class="row res-caro2 doughnutgraphs">
                                <div class="col-md-6 col-sm-6 col-lg-6">
                                    <div class="sec-title-inner d-inline-block">
                                        <h6 class="mb-2">Land of Aquisition</h6>
                                        <div class="row">
                                            <div class="col-md-6"> 
                                                <div  id="divlandacqphy">
                                                     <canvas id="landOfAquisitionPhysical"></canvas>
                                                </div>
                                               
                                                <div class="text-center mt-2">
                                                    <p>Physical: <span id="lbltotallandacqphysical"></span></p>
                                                </div>
                                            </div>
                                            <div class="col-md-6" >
                                                <div id="divlandacqfin">
                                                      <canvas id="landOfAquisitionFinancial"></canvas>
                                                </div>
                                              
                                                <div class="text-center mt-2">
                                                    <p>Financial: <span id="lbltotallandacqfinancial"></span></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6 col-sm-6 col-lg-6">
                                    <div class="sec-title-inner d-inline-block">
                                        <h6 class="mb-2">R&R</h6>
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div  id="divrrphy">
                                                    <canvas id="rrPhysical"></canvas>
                                                </div>
                                                
                                                <div class="text-center mt-2">
                                                    <p>PDF's: <span id="lblrrphysical"></span></p>
                                                </div>
                                            </div>
                                            <div class="col-md-6" >
                                                <div  id="divrrfin">
                                                    <canvas id="rrFinancial"></canvas>
                                                </div>
                                                
                                                <div class="text-center mt-2">
                                                    <p>Financial: <span id="lblrrfinancial"></span></p>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="facts-wrap thm-layer opc1 text-center position-relative overflow-hidden brd-rd5 w-100" style="margin-top: 0px; display: none;">
                            <div class="parallax-bg zoom-anim back-blend-multiply patern-bg thm-bg" style="background-image: url(../assets/images/pattern-bg1.png);"></div>
                            <div class="row">
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">18</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Experience</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">502</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Complete Projects</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">120</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Works Employed</h4>
                                    </div>
                                </div>
                                <div class="col-md-3 col-sm-6 col-lg-3">
                                    <div class="fact-box w-100">
                                        <h2 class="mb-0"><span class="counter">12</span><sup>+</sup></h2>
                                        <h4 class="mb-0">Running Projects</h4>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
 
        <input type="text" id="dataacq" />
          <input type="text" id="databal" />

        <button type="button" id="getdata">get</button>

<canvas id="myChart1" style="width:100%;max-width:600px"></canvas>



        <canvas id="myChart2" style="width:100%;max-width:600px"></canvas>

    </div>
    </form>
<%--    <script>
var xValues = ["Acquired", "Balance"];
var yValues = [55, 45];
var barColors = [
  "#b91d47",
  "#00aba9"
  //"#2b5797",
  //"#e8c3b9",
  //"#1e7145"
];

new Chart("myChart", {
  type: "doughnut",
  data: {
    labels: xValues,
    datasets: [{
      backgroundColor: barColors,
      data: yValues
    }]
  },
  options: {
    title: {
      display: true,
    //  text: "World Wide Wine Production 2018"
    }
  }
});
</script>--%>


     <script>

         function chart(acq1, bal1, acq2, bal2) {

             //chart1
             var xValues1 = ["Acquired", "Balance"];
             var yValues1 = [acq1, bal1];
             var barColors = [
               "#b91d47",
               "#00aba9"
               //"#2b5797",
               //"#e8c3b9",
               //"#1e7145"
             ];

             new Chart("myChart1", {
                 type: "doughnut",
                 data: {
                     labels: xValues1,
                     datasets: [{
                         backgroundColor: barColors,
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
             var xValues2 = ["Acquired", "Balance"];
             var yValues2 = [acq2, bal2];
             var barColors = [
               "#b91d47",
               "#00aba9"
               //"#2b5797",
               //"#e8c3b9",
               //"#1e7145"
             ];

             new Chart("myChart2", {
                 type: "doughnut",
                 data: {
                     labels: xValues2,
                     datasets: [{
                         backgroundColor: barColors,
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



         }

         //$(function () {


         //    chart(15,85);
   

         //});

         //$('#getdata').on("click", function () {

         //    var ac = $('#dataacq').val();
         //    var ba = $('#databal').val();
         //    chart(ac, ba);

         //});

         </script>

    <script>

        $(function () {
            //lbltotallandacqphysical lbltotallandacqfinancial lblrrphysical lblrrfinancial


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


                    chart(acq1, bal1, acq2, bal2);
                   // chartdata(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'L');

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

                    chart(acq1, bal1, acq2, bal2);
                 //   chartdata(acq1, bal1, acq2, bal2, acq3, bal3, acq4, bal4, 'C');


                }
            });



        });
    </script>
</body>
</html>
