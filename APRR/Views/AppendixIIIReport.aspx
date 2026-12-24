<%@ Page Title="" Language="C#"  AutoEventWireup="true" CodeBehind="AppendixIIIReport.aspx.cs" Inherits="APRR.Views.AppendixIIIReport" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <%--, shrink-to-fit=no--%>
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
   <%-- <link rel="stylesheet" href="../assets/css/all.min.css" />
    <link rel="stylesheet" href="../assets/css/animate.min.css" />
    <link rel="stylesheet" href="../assets/css/style.css" />
    <link rel="stylesheet" href="../assets/css/responsive.css" />
    <link rel="stylesheet" href="../assets/css/color.css" />--%>

    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>
    <script src="../assets/bootstrap/bootstrap.bundle.min.js"></script>

    <link href="../assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/sweetalert2.min.js"></script>
    <script src="../assets/assets/libs/spectrum-colorpicker2/SwalContent.js"></script>
    <link rel="stylesheet" href="assets/css/perfect-scrollbar.css" />
    
    <script src="../assets/js/html2canvas.js"></script>
    <script src="../assets/js/jspdf.min.js"></script>
    <script src="../assets/js/tableExport.js"></script>

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="assets/js/header.js"></script>
    <style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            
           
            <asp:Panel ID="printpdf" runat="server">
                <%--<div class="container" style="margin-right: 300px; border: 1px; border-color: black;">--%>
                <div class="html-content" id="divpdfprint" style="background-color: White; border: 1px; border-color: black;">

                    <div class="container" id="maindiv" style="margin: 20px auto; margin-left: 250px; height: 950px; margin-top: 80px; max-width: 1100px; border: 2px solid black;">
                        

                        <div id="divtoprint">
                            
                            <div class="row" runat="server" style="border: 1px">

                                <div class="clearfix" runat="server">

                                    <div class="col-md-16">
                                        <div class="mb-2">
                                            <br />
                                            <br />
                                            <br />

                                            <h5 style="text-align: center; font-size: 25px">Appendix-III
                                            </h5>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <br />
                            <div class="row">

                                <label style="text-align: left; font-weight: bold"></label>
                                <p style="text-align: left; font-size: medium; margin-left: 150px;">
                                    <strong><b style="color: black">Certificate to be furnished along with the requisition for acquisition of land by the requiring authorities</b>
                                    </strong>
                                    <br />
                                    <br />
                                    <strong><b style="color: black">Name of the Project :</b>
                                    </strong>
                                    <br />
                                    <br />
                                    <strong><b style="color: black">Certified that : -</b>
                                    </strong>
                                </p>


                                <%--  <label style="text-align: left; font-weight: bold">Certified that : -</label>--%>

                                <section>
                                    <%-- <p style="text-align: justify; margin-left: 300px; margin-right: 110px;">--%>
                                    <p style="text-align: left; font-size: medium; font-weight: 400; margin-left: 150px;">
                                        <strong><b style="color: black">1) The project for which the land is sought to be acquired has been</b><br />
                                            <b style="color: black">administratively approved vide Department letter No:----------<asp:Label ID="lblDeparmentLetter" runat="server"></asp:Label>
                                                , Dated-----<asp:Label ID="lblDate" runat="server"></asp:Label>
                                            </b></strong>

                                    </p>
                                    <br />
                                    <br />
                                    <br />
                                    <br />
                                    <p style="text-align: left; font-size: medium; margin-left: 150px;">
                                        <strong><b style="color: black">2)      The estimated cost of the project is of Rs._ ____<asp:Label ID="lblEstimateCost" runat="server"></asp:Label>and necessary budget</b></strong><br />
                                        <strong><b style="color: black">was sanctioned and funds are available towards the cost of acquisition. The funds</b>
                                        </strong>
                                        <br />
                                        <strong><b style="color: black">will be deposited as and when required.</b>
                                        </strong>

                                    </p>
                                    <br />
                                    <br />
                                    <br />
                                    <br />
                                    <p style="text-align: left; font-size: medium; margin-left: 150px;">
                                        <strong><b style="color: black">3)      The Department undertakes to pay the full amount, in case of decree by the Land</b></strong><br />
                                        <strong><b style="color: black">Acquisition, Rehabilitation and Resettlement Authority / High Court / Supreme Court</b>
                                        </strong>
                                        <br />
                                        <strong><b style="color: black">as and when asked to do so by the Collector/District Collector.</b>
                                        </strong>

                                    </p>
                                    <br />

                                    
                                   
                                </section>
                                <p style="text-align: right; font-size: medium; margin-right: 50px">
                                    <strong style="color: black; font-weight: bold">Requiring body</strong>

                                </p>
                                <br />
                                <br />
                            </div>
                        </div>
                    </div>
                </div>

            </asp:Panel>

            <br />
            <br />
            <br />
            <br />
            <br />

        </div>
    </form>
</body>
</html>

<%--<script type="text/javascript">

    $(function () {

        CreatePDFfromHTML("Form1");

    });


    function CreatePDFfromHTML(filename) {
        var HTML_Width = $(".container").width();
        var HTML_Height = $(".container").height();
        var top_left_margin = 15;
        var PDF_Width = HTML_Width + (top_left_margin * 2);
        var PDF_Height = (PDF_Width * 1.5) + (top_left_margin * 2);
        var canvas_image_width = HTML_Width;
        var canvas_image_height = HTML_Height;

        var totalPDFPages = Math.ceil(HTML_Height / PDF_Height) - 1;

        html2canvas($(".container")[0]).then(function (canvas) {
            var imgData = canvas.toDataURL("image/jpeg", 1.0);
            var pdf = new jsPDF('p', 'pt', [PDF_Width, PDF_Height]);
            pdf.addImage(imgData, 'JPEG', top_left_margin, top_left_margin, canvas_image_width, canvas_image_height);
            for (var i = 1; i <= totalPDFPages; i++) {
                pdf.addPage(PDF_Width, PDF_Height);
                pdf.addImage(imgData, 'JPEG', top_left_margin, -(PDF_Height * i) + (top_left_margin * 4), canvas_image_width, canvas_image_height);
            }
            pdf.save(filename);

        });

    }


</script>--%>