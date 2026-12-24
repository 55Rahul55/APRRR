<%@ Page Title="" Language="C#"  AutoEventWireup="true" CodeBehind="FormE1.aspx.cs" Inherits="APRR.Views.FormE1" %>



<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <meta charset="utf-8" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />


    <style type="text/css">
        /*.gvHeader table thead th:first-child {
            display: none;
        }

         .gvHeader table thead th:first-child {
            display: none;
        }*/

        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }

        .appentable > tbody > tr:last-child {
            background-color: #074a86 !important;
            color: white;
            font-weight: bold;
        }
    </style>
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }

        .total-border {
            border: 2px solid black;
            height: auto !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
            padding: 20px !important;
        }

        table {
            width: 100% !important;
            min-width: 100% !important;
        }

        #ContentPlaceHolder1_gvAgri1,
        #ContentPlaceHolder1_gvAgri1 * {
            width: 100% !important;
        }

        .table.pad-2 tr,
        .table.pad-2 td {
            padding: 2px !important;
        }

        @media print {
            .table.pad-2 tr,
            .table.pad-2 td {
                padding: 2px !important;
            }
        }
    </style>
    <style type="text/css">
        .auto-style4 {
            text-decoration: underline;
        }
    </style>
    <style>
        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }

        tbody > tr:last-child {
            background-color: #074a86 !important;
            color: white;
            font-weight: bold;
        }
        /*#gvAgri1 td, #gvAgri1 th {
            font-size: 14px !important;
            margin-left: -15px;
        }

        #gvNonAgri td, #gvNonAgri th {
            font-size: 14px !important;
            margin-left: -15px;
        }*/

        .auto-style1 {
            position: relative;
            width: 100%;
            -ms-flex: 0 0 50%;
            flex: 0 0 50%;
            max-width: 50%;
            left: 0px;
            top: 0px;
            padding-left: 15px;
            padding-right: 15px;
        }
    </style>
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }

        .total-border {
            border: 2px solid black;
            height: auto !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
            padding: 20px !important;
        }

        @media print {
            .row {
                display: flex;
                justify-content: center;
                width: 100%;
                align-items: center;
            }

            .col-md-2 {
                width: 20%;
            }

            .col-md-8 {
                width: 80%;
            }
        }
    </style>
</head>
<body>


    <form id="form1" runat="server">
        <%-- first page starts --%>
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="container-fluid">
                <div id="divPrints">
                    <div class="row" runat="server">
                        <div class="col-md-12">
                            <div style="width: 80%; display: block; margin: 0 auto;">
                                <div style="width: 10%; float: left; margin-top: 25px">
                                    <img src="../assets/assets/images/logo-l.png" style="width: 100%;" />
                                </div>
                                <div style="width: 80%; float: left;">
                                    <div class="mb-2">
                                        <h5 style="text-align: center; font-size: 30px; font-family: Poppins;">FORM-E-I

                                       <br />
                                            For Land owners
                                                 <br />(See rule 7 (b)(i))

                                            <br /><br /><br />
                                            <span style="text-align: center; font-size: 30px; font-family: Poppins;">Affidavit to be executed by the Person(s) interested before the 
                                            </span>
                                            <br /> <span style="text-align: center; font-size: 30px; font-family: Poppins;">DLLPC on Rs. 10/- Non-Judicial Stamp Paper. 
                                            </span>

                                        </h5>
                                    </div>
                                </div>
                                <div style="width: 10%; float: left; margin-top: 25px">
                                    <asp:Image ID="imgqr" runat="server" Height="100px" Width="100px" />
                                </div>
                            </div>
                        </div>
                    </div>
                    <br />
                    <section>
                          <br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br /><br />
                        <p style="font-size: 20px; padding-left: 40px; padding-right: 40px; justify-content: center; text-align: justify; line-height: 40px; font-family: Poppins;">
                            I/We, Sri/smt./Kum <b><asp:Label ID="lblName" runat="server" ></asp:Label></b> S/o, W/o, D/o <b><asp:Label ID="lblRelation" runat="server" ></asp:Label></b> owner/owners/ over the land in Sy.No. <b><asp:Label ID="lblExtent" runat="server" ></asp:Label>, <asp:Label ID="lblVillage" runat="server" ></asp:Label></b> of Village <b><asp:Label ID="lblMandal" runat="server" ></asp:Label></b> Mandal <b><asp:Label ID="lblDistrict" runat="server" ></asp:Label> </b> District, hereby agree for the voluntary sale/ sale through consent of my/our land to the Collector for the purpose of <b><asp:Label ID="lblProject" runat="server" ></asp:Label> </b> 



                        </p>
                        <p style="font-size: 20px; justify-content: center; padding-left: 40px; padding-right: 40px; text-align: justify; line-height: 40px; font-family: Poppins;">
                           I/We solemnly affirm that I/We am/are the absolute owner/owners of the land mentioned above and the land is not encumbered. The sale consideration payable for this land may be paid to me/may be paid to<b> <asp:Label ID="lblAmount" runat="server" ></asp:Label></b>

                        </p>

                        <p style="font-size: 20px; justify-content: center; padding-left: 40px; padding-right: 40px; text-align: justify; line-height: 40px; font-family: Poppins;">
                          I/We am/are agreeable to the payment of all inclusive of sale consideration of land things attached to land including perceived livelihood loss/equivalent costs for Rehabilitation and Resettlement etc, agreed to in the District Level Negotiation Committee.


                        </p>

                        <p style="font-size: 20px; justify-content: center; padding-left: 40px; padding-right: 40px; text-align: justify; line-height: 40px; font-family: Poppins;">
                          I/We hereby declare that I/We will not claim for payment of higher consideration in any court of law or in any other forum /authority And I/We shall abide by the sale agreement finalized in the District Level Negotiation committee.


                        </p>
                    </section>

                    <br />
                    <br />
                    <br />

                    <section>
                        <div class="row">
                        <div class="col-md-8"></div>
                        <div class="col-md-4">
                        <p style="text-align: left; font-weight: bold; font-size: 20px; padding-right: 0px; font-family: Poppins;">
                           Signature and Name of the land owners                            
                            <br />
                            
                            Date:

                        </p>
                            </div>
                        </div>

                    </section>

                    <section>
                        <p style="text-align: left; font-weight: bold; font-size: 20px; padding-left: 40px; font-family: Poppins;">
                          Attestation of Collector /Authorized Representative
                           <br />Name and Designation:
                            <br />   Date:

                        </p>
                    </section>

                </div>
            </div>
        </div>
        <%-- first page ends --%>
    </form>
</body>
</html>