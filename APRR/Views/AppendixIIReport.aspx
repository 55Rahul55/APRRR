<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="AppendixIIReport.aspx.cs" Inherits="APRR.Views.AppendixIIReport" %>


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
    <%--  <link rel="stylesheet" href="../assets/css/all.min.css" />
    <link rel="stylesheet" href="../assets/css/animate.min.css" />
    <link rel="stylesheet" href="../assets/css/style.css" />
    <link rel="stylesheet" href="../assets/css/responsive.css" />
    <link rel="stylesheet" href="../assets/css/color.css" />--%>

    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>

    <link href="../assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/sweetalert2.min.js"></script>
    <script src="../assets/assets/libs/spectrum-colorpicker2/SwalContent.js"></script>
    <link rel="stylesheet" href="assets/css/perfect-scrollbar.css" />

    <script src="../assets/js/html2canvas.js"></script>
    <script src="../assets/js/jspdf.min.js"></script>
    <script src="../assets/js/tableExport.js"></script>

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="assets/js/header.js"></script>
    <style type="text/css">
        .auto-style3 {
            text-decoration: underline;
        }
    </style>
    <style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
        }

        th {
            background-color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>

            <br />

            <asp:Panel ID="printpdf" runat="server">
                <div class="container" style="margin-right: 300px; border: 1px; margin-left: 180px; border-color: black;">
                    <div class="html-content" id="divpdfprint" style="background-color: White; border: 1px; border-color: black;">

                        <%-- <div class="card">--%>

                        <div id="divtoprint">
                            <%--class="card-body"--%>
                            <div class="row" runat="server">

                                <div class="clearfix" runat="server">

                                    <div class="col-md-16">
                                        <div class="mb-2">
                                            <br />
                                            <br />
                                            <br />

                                            <h5 style="text-align: center; font-size: 25px" class="auto-style3">Appendix-II
                                            </h5>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <br />
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>&nbsp;<strong>Name of the Project :</strong></label>
                                </div>
                                <div class="col-sm-1" style="margin-left: -55px;">
                                    <asp:Label ID="lblNameOfProject" runat="server"></asp:Label>
                                </div>
                                <br />
                                <br />
                                <center>
                          <table style="width:100%; line-height:40px;">
                              
                            <tr>
                                 <th style="width:50px;text-align:center;">1</th>
                                <th style="width:250px">Name of the Department or Government or Company,Local Authority,Institution : </th>
                                <th style="width:250px"> <asp:Label ID="lblDepartment" runat="server" Text=""></asp:Label></th>
                            </tr>
                             <tr>
                                 <th style="width:50px;text-align:center;">2</th>
                                <th style="width:300px">Official Designation of the representative of the requiring body authorised to sign the requisition : </th>
                                <th style="width:300px"> <asp:Label ID="lblDesignation" runat="server" Text=""></asp:Label></th>
                            </tr>
                             <tr>
                                 <th style="width:50px;text-align:center;">3</th>
                                <th style="width:300px">Purpose of Acquisition (in detail) : </th>
                                <th style="width:300px"> <asp:Label ID="lblPurpose" runat="server" Text=""></asp:Label></th>
                            </tr>
                            <tr>
                                 <th style="width:50px;text-align:center;">4</th>
                                <th style="width:300px">Whether the requisition is Filed u/s 2(1) of the Act by the Government or Department for its own use hold and control : </th>
                                <th style="width:300px"> <asp:Label ID="lblReq1" runat="server" Text=""></asp:Label></th>
                            </tr>
                            <tr>
                                 <th style="width:50px;text-align:center;">5</th>
                                <th style="width:300px" >Whether the requisition is Filed u/s 2(1)(a) to 2(1)(f) of the Act :</th>
                                 <th style="width:300px"> <asp:Label ID="lblReq2" runat="server" Text=""></asp:Label></th>
                                </tr>
                               <tr>
                                 <th style="width:50px;text-align:center;">6</th>
                                <th style="width:300px"> Whether the requisition is Filed u/s 2(2)(a) or (b) of the Act : </th>
                               <th style="width:300px"> <asp:Label ID="lblReq3" runat="server" Text=""></asp:Label></th>
                            </tr>
                               <tr>
                                 <th style="width:50px;text-align:center;">7</th>
                                <th style="width:300px"> How many families are affected as described u/s 3(c)(i) to (vi) of the Act :</th>
                                <th style="width:300px"> <asp:Label ID="lblFamilies" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">8</th>
                                <th style="width:300px"> Whether the requisition is Filed u/s 40 of the Act :</th>
                              <th style="width:300px"> <asp:Label ID="lblReq4" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">9</th>
                                <th style="width:300px">if so, on what ground ?</th>
                              <th style="width:300px"> <asp:Label ID="lblGround" runat="server" Text=""></asp:Label></th>
                            </tr>
                             <tr>
                                 <th style="width:50px;text-align:center;">10</th>
                                <th style="width:300px">Has the land to be acquired already been taken over form the owners by private negotiation :</th>
                                <th style="width:300px"> <asp:Label ID="lblLandacquired" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">11</th>
                                <th style="width:300px">If so, on what date and on what terms(please state the terms of negotiation in short and attach the copy of it)</th>
                               <th style="width:300px"> <asp:Label ID="lblDate" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">12</th>
                                <th style="width:300px">Date of issue of administrative approval for the project (copy to be attached)</th>
                               <th style="width:300px"> <asp:Label ID="lblDateofissue" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">13</th>
                                <th style="width:300px">Reason for delay in filing requisition is Filed after 6 weeks from the date of administrative of the project.</th>
                                <th style="width:300px"> <asp:Label ID="lblDelayReason" runat="server" Text=""></asp:Label></th>
                            </tr>
                              <tr>
                                 <th style="width:50px;text-align:center;">14</th>
                                <th style="width:300px">By what time possession of the land is required</th>
                                <th style="width:300px"> <asp:Label ID="lblpossession" runat="server" Text=""></asp:Label></th>
                            </tr>
                             
                        </table>
                            </center>
                                <br />
                                <br />
                                <p style="text-align: right; margin-left: 5px; margin-right: 5px">
                                    <br />
                                    <br />
                                    <strong style="color: black; font-weight: bold">Requiring body</strong>
                                </p>
                            </div>
                            <div>
                                <br />
                                <br />
                                <br />
                                <br />
                            </div>

                        </div>

                    </div>
                </div>
            </asp:Panel>

            <br />
            <br />

        </div>
    </form>
</body>
</html>
<%--<script type="text/javascript">

    $(function () {

        CreatePDFfromHTML("AppendixIIReport");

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