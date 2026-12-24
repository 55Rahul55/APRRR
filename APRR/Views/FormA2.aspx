<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormA2.aspx.cs" Inherits="APRR.Views.FormA2" %>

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
</head>
<body>
    <form id="form1" runat="server">
        <%-- first page starts --%>
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="container-fluid">
                <div id="divPrints">
                    <div class="row" runat="server">
                        <div class="col-md-12">
                            <div class="mb-2">
                                <h5 style="text-align: center; font-size: 30px; font-family: Poppins;">Form-A(2)
                                       <br />
                                    (see Section 10A and Rule 4)

                                                 <br />

                                    <br />
                                    <h5 style="text-align: center; font-size: 30px; font-family: Poppins;">Notification for exemption of Chapter II and III
                                    </h5>


                                </h5>

                            </div>
                        </div>
                    </div>
                     <br />
                    <section>

                        <p style="font-size: 20px; justify-content: center; line-height: 40px; font-family: Poppins;">
                            On the requisition filed by the Requisition Department in the Form A(1), in accordance with the provisions contained in Sec 10(A) of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act, 2013 in its application to the state of Andhra Pradesh the Government here by, in the public interest exempt
                           (<strong><asp:Label ID="lblProjectName" runat="server"></asp:Label></strong>)
                            from the application of provisions of the Chapter-II and Chapter- III of the Act. It is also certified that the all efforts have been made in finalizing the minimum extent of land required for the said project. 
                        </p>
                    </section>

                    <br />
                    <br />
                    <br />
                    <section>
                        <p style="text-align: center; font-weight: bold; font-size: 20px; font-family: Poppins;">
                            Special Chief Secretary to Government (Revenue) / District Collector
                        </p>
                    </section>

                </div>
            </div>
        </div>
        <%-- first page ends --%>
    </form>
</body>
</html>
