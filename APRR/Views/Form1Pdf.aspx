<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form1Pdf.aspx.cs" Inherits="APRR.Views.Form1Pdf" %>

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
  <link rel="stylesheet" href="../assets/css/all.min.css" />
    <link rel="stylesheet" href="../assets/css/flaticon.css" />
    <link rel="stylesheet" href="../assets/css/animate.min.css" />

    <%-- <link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css"/>--%>
    <link href="../assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="../assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="../assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="../assets/css/slick.css" />
    <link rel="stylesheet" href="../assets/css/style.css" />
    <link rel="stylesheet" href="../assets/css/responsive.css" />
    <link rel="stylesheet" href="../assets/css/color.css" />
    <%--<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.6.2/css/font-awesome.min.css"
        integrity="sha384-aNUYGqSUL9wG/vP7+cWZ5QOM4gsQou3sBfWRr/8S3R1Lv0rysEmnwsRKMbhiQX/O" crossorigin="anonymous" />--%>
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <style type="text/css">
        .auto-style2 {
            font-size: medium;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
      <main>
            

          <div class="container" ">
        <div class="html-content" id="divpdfprint" style="background-color: White; border: 1px; border-color: black;">

           <%-- <div class="card">--%>

                <div id="divtoprint" > <%--class="card-body"--%>
                    <div class="row" runat="server">

                        <div class="clearfix" runat="server">

                            <div class="col-md-16">
                                <div class="mb-2">
                                    <br />
                                    <br />
                                    <br />

                                    <h5 style="text-align: center">FORM-I
                                      <br />
                                        <span class="auto-style2">[See rule-3]</span><br class="auto-style2" />
                                        <br />
                                        Requisition for Land Acquisition  </h5>
                                </div>
                            </div>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="col-md-4">
                                <p style="text-align: left; margin-left: 150px;">
                                    <b style="color:black">From : </b>
                                    <br />
                                    <strong>Name
                                    <asp:Label ID="lblName" runat="server"></asp:Label>
                                    <br />
                                    and/or Designation of the Requiring Body </strong>
                                </p>

                            </div>

                        </div>

                    </div>

                    <div class="row">
                        <div class="col-md-12">
                            <div class="col-md-5">
                                <p style="text-align: left; margin-left: 150px;">
                                    <b style="color:black">To : </b>
                                    <br />
                                    <strong>1. The District Collector
                                    <br />
                                    District _<asp:Label ID="lblDistrict" runat="server"></asp:Label>
                                    <br />
                                    2.Commissioner,<br /> Rehabilitation &amp; Resettlement, Andhra Pradesh State</strong>.
                                </p>

                            </div>

                        </div>

                    </div>




                    <p style="text-align: center">****</p>

                    <section>
                       <%-- <p style="text-align: justify; margin-left: 300px; margin-right: 110px;">--%>
                             <p style="text-align: left; margin-left: 150px;">
                                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp; <strong>It is requested to acquire
                                 <asp:Label ID="lblAcquire" runat="server"></asp:Label>
                                 ________________________ acre(s) of land for<asp:Label ID="lblProject" runat="server"></asp:Label>
                                 __________________ project/purpose and
                                 <br />
                                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;the details are furnished in Appendix I,II &amp; III along with three Combined Sketch showing the lands to be acquired. </strong>
                        </p>

                    </section>
                    <section>
                        <%--<p style="text-align: justify; margin-left: 320px; margin-right: 110px;">--%>
                             <p style="text-align: left; margin-left: 150px;">
                                 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<strong>Requisite cost of acquisition including cost of social impact assessment study (SIA) is available and will be deposited in
                                 <br />
                                 your office, as provided under provisions of the Right to Fair Compensation and Transparency in Land Acqusition, Rehabilitation
                                 <br />
                                 and Resettlement Act-2013, as and when required by you. It is Certified that the land to be acquired was demarcated on the field<br /> and all further necessary information and assistance will be provided on the date/time appointed/stipulated by you. </strong>
                        </p>
                        <br />
                        <br />
                    </section>
                    <p style="text-align: right; margin-left: 100px; margin-right: 110px;">
                        <br />
                        <br />
                        <strong>Yours faithfully</strong>
                        <br />
                        <strong style="color:black">Requiring body</strong>
                    </p>


               <%-- </div>--%>
            </div>

        </div>
            </div>

        </main>
   <%-- <div class="">
    </div>--%>
    <br />
    <br />
    <br />
   
    <br />
    <br />

    </form>
</body>
</html>
