<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form1Dynamic18ACT.aspx.cs" Inherits="APRR.Views.Form1Dynamic18ACT" %>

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
</head>
<%--<body style="font-family: 'Times New Roman', Times, serif">--%>
<body>
    <form id="form1" runat="server">

        <%-- New code starts --%>

        <%-- first page starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border">
                <div id="divPrints">
                    <div class="row" runat="server" style="border: 1px">
                        <div class="col-md-12">
                            <div class="mb-2">
                                <h5 style="text-align: center; font-size: 30px; font-family: Poppins;">FORM-B
                                       <br />
                                    [See rule-4/11]
                                                 <br />
                                    <br />
                                    Requisition for Land Acquisition
                                                 <br />
                                </h5>

                            </div>
                        </div>
                    </div>
                    <br />
                    <br />
                    <br />
                    <br />
                    <div class="row">
                        <div class="col-md-12">
                            <div class="">
                                <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                                    <b style="color: black">From : </b>
                                    <br />
                                    <%--Name :--%>
                                    <strong>
                                        <asp:Label ID="lblDesignationName" runat="server"></asp:Label>
                                        , &nbsp;&nbsp;
                                        <asp:Label ID="lblName" runat="server"></asp:Label>
                                    </strong>
                                    <strong>
                                        <%--<asp:Label ID="lblName" runat="server"  ></asp:Label>--%>
                                        <%--<asp:Label ID="lblName" runat="server"  >నవీన్</asp:Label>--%>
                                        
                                    </strong>
                                    <%--Designation--%>
                                    <%--and/or   <strong>  <asp:Label ID="lblDesignationName" runat="server"></asp:Label> </strong>of the Requiring Body --%>
                                </p>

                            </div>

                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="">
                                <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                                    <b style="color: black">To : </b>
                                    <br />
                                    1. The District Collector , &nbsp;&nbsp;
                                    <%--<br />
                                    District :&nbsp;--%>
                                    <strong>
                                        <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                                    </strong>
                                    <br />
                                    2. Commissioner,  Rehabilitation &amp; Resettlement, Andhra Pradesh State.
                                </p>

                            </div>

                        </div>

                    </div>
                    <br />
                    <br />
                    <%-- <p style="text-align: center">****</p>--%>
                    <section>

                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            It is requested to acquire
                                 <strong>
                                     <asp:Label ID="lblAcquire" runat="server"></asp:Label>
                                 </strong>&nbsp;acre(s) of land for <strong>
                                     <asp:Label ID="lblProjectName" runat="server"></asp:Label>
                                 </strong>&nbsp;
                            project/purpose and the details are furnished in Appendix enclosed along with three copies of Combined Sketch showing the lands to be acquired. It is certified that the land to be acquired was demarcated on field and all further necessary information and assistance will be provided on the date/time appointed /stipulated by you.
                        </p>



                    </section>
                    <section>

                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            It is requested to acquire land as per provisions of Sections 23 and 30 A of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act, 2013 (Central Act No. 30 of 2013) as amended by the Right to Fair Compensation and Transparency in Land Acquisition Rehabilitation and Resettlement (Andhra Pradesh Amendment) Act, 22/2018 (Act No.22 of 2018). 
                        </p>

                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            Form - A is enclosed exempting the project from the provisions of Chapter-ll and Chapter lll of the Act. 
                        </p>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            Requisite cost of acquisition including R&R will be deposited in your office as and when required. 
                        </p>

                        <br />
                        <br />
                    </section>
                    <div style="min-height: 40px;"></div>
                    <p style="text-align: right; margin-left: 100px; margin-right: 110px; font-size: 20px; font-family: Poppins;">
                        <br />
                        <br />
                        <strong>Yours faithfully</strong>
                        <br />
                        <%-- <strong style="color: black">Requiring body</strong>--%>
                        <strong style="color: black">Requisitioning Agency</strong>
                    </p>
                    <div style="min-height: 100px;"></div>
                    <div class="row" style="padding: 20px; min-height: 150px; font-size: 20px; font-family: Poppins;">

                        <div class="col-sm-7">
                            <div style="float: left">
                                <label><b>Copy to Commissioner, LA and R&R, Vijayawada</b></label>
                            </div>
                        </div>

                        <%--  <div class="col-sm-4">
                        </div>
                        <div class="col-md-1"></div>--%>
                    </div>
                    <%--new code--%>
                    <div class="row">
                        <div class="col-md-2"></div>
                        <div class="col-sm-3">
                            <div style="float: left; font-size: 20px; font-family: Poppins;">
                                <label><b>Requisition No. :</b></label>
                                <asp:Label ID="lblFProjectId" runat="server"></asp:Label>
                            </div>
                        </div>
                        <div class="col-md-1"></div>
                        <div class="col-sm-5">
                            <div style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                                <label><b>Project Name :</b></label>
                                <asp:Label ID="lblFProjectName" runat="server"></asp:Label>
                            </div>
                        </div>
                        <div class="col-md-1"></div>
                    </div>
                </div>
            </div>
        </div>
        <%-- first page ends --%>

        <%-- second page starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border">
                <h5 class="text-center" style="font-size: 20px; font-family: Poppins;">Appendix to Form-B(1)</h5>
                <br />
                <div class="row" style="margin: 0px">
                    <div class="col-md-12" style="margin: 0px; padding: 0px !important;">
                        <table class="table table-bordered" style="vertical-align: middle; width: 100%; line-height: 20px; font-size: 20px; font-family: Poppins;">


                            <tr>
                                <td>1</td>
                                <td>Name of the Village </td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblappendix1village" runat="server" Text=""></asp:Label></b></td>
                            </tr>

                            <tr>
                                <td>2</td>
                                <td>Name of the Mandal </td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblappendix1mandal" runat="server" Text=""></asp:Label></b></td>
                            </tr>
                            <tr>
                                <td style="border-bottom: 0">3</td>
                                <td style="border-bottom: 0">Name of the District </td>
                                <td style="border-bottom: 0">
                                    <b>
                                        <asp:Label ID="lblappendix1district" runat="server" Text=""></asp:Label></b></td>
                            </tr>
                            <tr>
                                <td style="border-bottom: 0">4</td>
                                <td style="border-bottom: 0">Name of the Project </td>
                                <td style="border-bottom: 0">
                                    <b>
                                        <asp:Label ID="lblMainProject" runat="server" Text=""></asp:Label></b>

                                </td>
                            </tr>
                            <tr>
                                <td style="border-bottom: 0">5(a)</td>

                                <td style="border-bottom: 0">Details of Land Proposed for Acquisition(Agriculture Lands)</td>
                                <td style="border-bottom: 0">
                                    <b>Annexures attached below</b>
                                </td>
                            </tr>
                            <tr>
                                <td style="border-bottom: 0">5(b)</td>

                                <td style="border-bottom: 0">Details of Land Proposed for Acquisition(Non-Agriculture Lands)</td>
                                <td style="border-bottom: 0">
                                    <b>Annexures attached below</b>
                                </td>
                            </tr>

                            <tr>

                                <td style="border-bottom: 0">6(a)</td>
                                <td style="border-bottom: 0">Total area under requisition (in acres) (Agriculture Lands):</td>
                                <td style="border-bottom: 0">
                                    <b>
                                        <asp:Label ID="lbltotalareaunderrequisitionagri" runat="server"></asp:Label></b>
                                </td>
                            </tr>
                            <tr>

                                <td style="border-bottom: 0">6(b)</td>
                                <td style="border-bottom: 0">Total area under requisition (in Sq.Yards) (Non-Agriculture Lands)
                                    :

                                </td>
                                <td style="border-bottom: 0">
                                    <b>
                                        <asp:Label ID="lbltotalareaunderrequisitionnonagri" runat="server"></asp:Label></b>
                                </td>
                            </tr>
                        </table>

                        <asp:Panel ID="pnlappendix1agri" runat="server" Visible="false">
                            <div style="float: left">
                                <label>
                                    <b>7a. Classification of the lands proposed for acquisition (Agriculture Lands):</b></label>

                            </div>
                            <asp:Repeater ID="repappendix1agri" runat="server">
                                <HeaderTemplate>
                                    <table class="table table-bordered  pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                        <tr>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Acres
                                            </th>
                                        </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td align="center">
                                            <label><%# Container.ItemIndex+1 %></label>
                                        </td>
                                        <td>
                                            <label><%# Eval("Agri_ClasificationLand") %> </label>
                                        </td>
                                        <td align="center">
                                            <label><%# Eval("Agri_Total") %> </label>
                                        </td>
                                    </tr>

                                </ItemTemplate>
                                <FooterTemplate>
                                    <tr>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center"></td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Total:</td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">
                                            <asp:Label ID="lblagritotal" runat="server"></asp:Label></td>
                                    </tr>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>




                        <asp:Panel ID="pnlappendix1nonagri" runat="server" Visible="false">
                            <div style="float: left">
                                <label>
                                    <b>7b. Classification of the lands proposed for acquisition (Non-Agriculture Lands):</b></label>

                            </div>
                            <br />
                            <asp:Repeater ID="repappendix1nonagri" runat="server">
                                <HeaderTemplate>
                                    <table class="table table-bordered pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                        <tr>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Sq. Yards
                                            </th>
                                        </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td align="center">
                                            <label><%# Container.ItemIndex+1 %></label>
                                        </td>
                                        <td>
                                            <label><%# Eval("Non_Agri_ClasificationLand") %> </label>
                                        </td>
                                        <td align="center">
                                            <label><%# Eval("Non_Agri_Total") %> </label>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <tr>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center"></td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Total:</td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">
                                            <asp:Label ID="lblnonagritotal" runat="server"></asp:Label></td>
                                    </tr>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>

                        <table class="table table-bordered" style="vertical-align: middle; width: 100%; line-height: 20px; font-size: 20px; font-family: Poppins;">

                            <tr>
                                <td>8(a)</td>
                                <td>Are any religious structures, grave yard or tomb etc proposed for acquisition : </td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblYesNo" runat="server"></asp:Label></b></td>
                            </tr>
                            <tr>
                                <td>8(b)</td>
                                <td>If yes, reasons for inclusion : </td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblYesReason" runat="server"></asp:Label></b></td>
                            </tr>


                        </table>
                        <%--Old Code Start--%>
                        <%-- <asp:Panel ID="pnlappendix1agri" runat="server" Visible="false">
                            <div style="float: left">
                                <label>
                                    <b>7a. Classification of the lands proposed for acquisition (Agriculture Lands) :</b>

                                </label>

                            </div>
                            <asp:Repeater ID="repappendix1agri" runat="server">
                                <HeaderTemplate>
                                    <table class="table table-bordered  pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                        <tr>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Acres
                                            </th>
                                        </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td align="center">
                                            <label><%# Container.ItemIndex+1 %></label>
                                        </td>
                                        <td>
                                            <label><%# Eval("Agri_ClasificationLand") %> </label>
                                        </td>
                                        <td align="center">
                                            <label><%# Eval("Agri_Total") %> </label>
                                        </td>
                                    </tr>

                                </ItemTemplate>
                                <FooterTemplate>
                                    <tr>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center"></td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Total:</td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">
                                            <asp:Label ID="lblagritotal" runat="server"></asp:Label></td>
                                    </tr>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>




                        <asp:Panel ID="pnlappendix1nonagri" runat="server" Visible="false">
                            <div style="float: left">
                                <label>
                                    <b>7b. Classification of the lands proposed for acquisition (Non-Agriculture Lands):</b></label>

                            </div>
                            <br />
                            <asp:Repeater ID="repappendix1nonagri" runat="server">
                                <HeaderTemplate>
                                    <table class="table table-bordered pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                        <tr>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                            </th>
                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Sq. Yards
                                            </th>
                                        </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr>
                                        <td align="center">
                                            <label><%# Container.ItemIndex+1 %></label>
                                        </td>
                                        <td>
                                            <label><%# Eval("Non_Agri_ClasificationLand") %> </label>
                                        </td>
                                        <td align="center">
                                            <label><%# Eval("Non_Agri_Total") %> </label>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                                <FooterTemplate>
                                    <tr>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center"></td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Total:</td>
                                        <td style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">
                                            <asp:Label ID="lblnonagritotal" runat="server"></asp:Label></td>
                                    </tr>
                                    </table>
                                </FooterTemplate>
                            </asp:Repeater>
                        </asp:Panel>

                        <table class="table table-bordered" style="vertical-align: middle; width: 100%; line-height: 20px; font-size: 20px; font-family: Poppins;">
                            <tr>
                                <td>8</td>
                                <td>Boundaries of the area to be acquired (East, West, North, South) </td>
                                <td>
                                    <b>Annexures attached below</b>
                                </td>
                            </tr>
                            <tr>
                                <td>9
                                </td>
                                <td>Area of the agricultural and irrigated multi-cropped land</td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label>
                                    </b></td>
                            </tr>
                            <tr>
                                <td>10
                                </td>
                                <td>Reasons for inclusion of agricultural and irrigated multi-cropped land</td>
                                <td>
                                    <b>
                                        <asp:Label ID="lblReason" runat="server" Text=""></asp:Label>
                                    </b></td>
                            </tr>
                            <tr>
                                <td>11
                                </td>
                                <td>Details of buildings and other structures, tanks, wells, trees, etc.,: </td>
                                <td>
                                    <b>Annexures attached below</b>
                                </td>
                            </tr>
                            <tr id="trNonAG2">
                                <td>12
                                </td>
                                <th>Reasons for the inclusion of religious building, grave yard or tomb etc. for acquisition, if any.</th>
                                <th>
                                    <b>
                                        <asp:Label ID="lblReason2" runat="server"></asp:Label>
                                    </b></th>
                            </tr>
                        </table>--%>
                        <%--Old Code End--%>
                    </div>
                </div>
                <div style="min-height: 40px;"></div>
                <p style="text-align: right; margin-left: 100px; margin-right: 110px; font-size: 20px; font-family: Poppins;">
                    <%--<strong style="color: black">Requiring body</strong>--%>
                    <strong style="color: black">Requisitioning Agency</strong>
                </p>
                <%--new code--%>
                <%--<div style="min-height: 350px;"></div>--%>


                <div class="row" style="padding: 20px; font-size: 20px; font-family: Poppins;">
                    <%--<div class="col-md-2"></div>--%>
                    <div class="col-sm-3">
                        <div style="float: left">
                            <label><b>Requisition No. :</b></label>
                            <asp:Label ID="lblAProjectId" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-2"></div>
                    <div class="col-sm-7">
                        <div style="float: right; margin-right: 150px;">
                            <label><b>Project Name :</b></label>
                            <asp:Label ID="lblAProjectName" runat="server"></asp:Label>
                        </div>
                    </div>
                    <%-- <div class="col-md-1"></div>--%>
                </div>
            </div>
        </div>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important; display: none">
            <div class="container-fluid total-border">
                <h5 class="text-center" style="font-size: 20px; font-family: Poppins;">Appendix-I</h5>
                <br />
                <div class="row" style="margin: 0px">
                    <div class="col-md-12" style="margin: 0px; padding: 0px !important;">
                        <table class="table table-bordered" style="font-weight: bold; vertical-align: middle; width: 100%; line-height: 20px; font-size: 20px; font-family: Poppins;">
                            <tr style="width: 100%; background-color: #074a86 !important; color: whitesmoke">
                                <td style="background-color: #074a86 !important; color: whitesmoke">1</td>
                                <td style="background-color: #074a86 !important; color: whitesmoke">Name of the Project </td>
                                <td style="background-color: #074a86 !important; color: whitesmoke">
                                    <asp:Label ID="lblProject" runat="server" Text=""></asp:Label></td>
                            </tr>

                            <tr>
                                <td>2</td>
                                <td>Name of the District </td>
                                <td>
                                    <asp:Label ID="lblDistricName" runat="server" Text=""></asp:Label></td>
                            </tr>

                            <tr>
                                <td>3</td>
                                <td>Name of the Mandal / Municipality  </td>
                                <td>
                                    <asp:Label ID="lblMandalName" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <td style="border-bottom: 0">4</td>
                                <td style="border-bottom: 0">Name of the Village </td>
                                <td style="border-bottom: 0">
                                    <asp:Label ID="lblVillageName" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <td>5</td>
                                <td colspan="2">Annexures attached below (Agriculture)  </td>

                            </tr>




                            <tr id="trNonAG1" runat="server">
                                <td>8</td>
                                <td colspan="2">Annexures attached below (Non-Agriculture)  </td>

                            </tr>


                        </table>
                    </div>
                </div>
                <div style="min-height: 40px;"></div>
                <p style="text-align: right; margin-left: 100px; margin-right: 110px; font-size: 20px; font-family: Poppins;">
                    <strong style="color: black">Requiring body</strong>
                </p>
                <%--new code--%>
                <div style="min-height: 760px;"></div>

            </div>
        </div>
        <%-- second page ends --%>

        <%-- third page starts --%>
        <%--<div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border">
                <h5 style="text-align: center; font-size: 20px;">Appendix-II</h5>
                <br />
                <div class="row" runat="server" style="font-size: 20px; font-family: Poppins; margin: 0px">
                    <div class="col-md-12" style="margin: 0px; padding: 0px !important;">
                        <center>
                          <table id="tbl3" style="font-size: 20px; font-family:Poppins;" class="table table-bordered"> 
                              <thead> <tr>
                                 <td style="background-color:#074a86 !important;color:whitesmoke" ></td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"  >Name of the Project </td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"> <asp:Label ID="lblNameOfProject" runat="server"></asp:Label></td>
                            </tr></thead>
                            <tbody>
                               
                                <tr>
                                 <td>1</td> 
                                <td>Total area under Requisition (in acres/Sq.yards) : </td>
                                <td> <asp:Label ID="lblTotalArea" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>2</td>
                               <td>Are any religious structures, grave yard or tomb etc proposed for acquisition : </td>
                              <td> <asp:Label ID="lblYesNo" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>3</td>
                                <td>If yes, reasons for inclusion : </td>
                                <td> <asp:Label ID="lblYesReason" runat="server"></asp:Label></td>
                            </tr>
                            
                             
                        </tbody></table>
                            </center>
                    </div>
                </div>
                <div style="min-height: 20px;"></div>
                <p style="text-align: right; margin-left: 82%; font-size: 20px; font-family: Poppins;">
                    <br />
                    <br />
                    <strong style="color: black; font-weight: bold">Requiring body</strong>
                </p>
                <div style="min-height: 110px;"></div>
               
                <div class="row">
                    <div class="col-md-2"></div>
                    <div class="col-sm-3">
                        <div style="float: left; font-size: 20px; font-family: Poppins;">
                            <label><b>Requisition No. :</b></label>
                            <asp:Label ID="lblA2ProjectId" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-1"></div>
                    <div class="col-sm-5">
                        <div style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                            <label><b>Project Name :</b></label>
                            <asp:Label ID="lblA2ProjectName" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-1"></div>

                </div>
            </div>
        </div>--%>
        <%-- third page ends --%>

        <%-- fourth page starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border">
                <div id="divtoprint">
                    <div class="row" runat="server" style="border: 1px">
                        <div class="col-md-12">
                            <div class="mb-2">
                                <h5 style="text-align: center; font-size: 20px;">Appendix to Form-B(2)</h5>
                                <br />
                            </div>
                        </div>
                    </div>
                    <br />
                    <%--<center><span style="text-align: center; font-weight:bold; font-size: 20px">Certificate to be furnished along with the requisition for acquisition of land by the requiring authorities</span></center>--%>
                    <center><span style="text-align: center; font-weight:bold; font-size: 20px">Certificate to be furnished along with the requisition</span></center>

                    <div class="row" style="margin-left: 5px; margin-right: 5px;">
                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">


                            <br />
                            <br />
                            <br />
                            <br />
                            Name of the Project :
                                  <strong>
                                      <asp:Label ID="lblNameproject" runat="server"></asp:Label>
                                  </strong>
                            <br />
                            <br />
                            <%--    Certified that : ---%>
                        </p>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            1) Certified that the project for which the land is sought to be acquired has been accorded
                                    administratively approved vide Department letter No <strong>&nbsp;<asp:Label ID="lblDeparmentLetter" runat="server"></asp:Label>
                                    </strong>, Dated <strong>
                                        <asp:Label ID="lblDeptDate" runat="server"></asp:Label>


                                    </strong>
                            for acquisition under the Act.
                           
                        </p>
                        <br />
                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            2) The estimated cost of the project is of Rs.<strong>
                                <asp:Label ID="lblEstimateCost" runat="server"></asp:Label>&nbsp;</strong>and necessary budget
                                    was sanctioned and funds are available towards the cost of acquisition and R&R
                            <%--. The funds  will be deposited as and when required.--%>
                        </p>
                        <br />
                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            3)      The Department undertakes to pay the full amount, in case of decree/award by the Land
                                    Acquisition, Rehabilitation and Resettlement Authority / High Court / Supreme Court
                                        
                                      
                                    as and when asked to do so by the Collector/District Collector.
                        </p>
                        <br />
                        <%-- </section>--%>
                        <div style="min-height: 200px;">
                        </div>
                        <p style="text-align: right; margin-right: 15%; font-size: 20px; font-family: Poppins;">
                            <%--<strong>Requiring body

                            </strong>--%>
                            <strong style="color: black">Requisitioning Agency</strong>
                        </p>

                        <div style="min-height: 460px;">
                        </div>

                        <%--new code--%>
                    </div>


                    <p>
                        <span style="float: left; font-size: 20px; font-family: Poppins;">
                            <label><b>Requisition No. :</b></label>
                            <asp:Label ID="lblA3ProjectId" runat="server"></asp:Label>
                        </span>

                        <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                            <label><b>Project Name :</b></label>
                            <asp:Label ID="lblA3ProjectName" runat="server"></asp:Label>
                        </span>
                    </p>

                </div>
            </div>
        </div>
        <%-- fourth page ends --%>

        <%-- fifth page starts --%>
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="">
                <div>
                    <div class="row" runat="server">
                        <div class="col-md-12">
                            <div class="mb-2 text-center">
                                <br />
                                <h5 style="text-align: center; font-size: 20px; border-bottom: 1px solid #111; display: inline-block;">Agriculture</h5>

                            </div>
                        </div>
                    </div>
                    <asp:ListView ID="lstargri" runat="server">
                        <ItemTemplate>
                            <div class="container-fluid" style="min-height: 1420px; width: 100% !important; display: block; padding: 0px !important;">
                                <div id="divAG1" runat="server">
                                    <br />
                                    <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered appentable"
                                        AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader " CssClass="gvRow appentable"
                                        AlternatingRowStyle-CssClass="gvAltRow">

                                        <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                        <Columns>
                                            <asp:TemplateField>
                                                <HeaderTemplate>

                                                    <thead>

                                                        <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Survey No</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Classification</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 20%;" rowspan="2">Name and Address of the Interested person</th>
                                                            <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 50%;" colspan="4">Boundaries of the area to be accquired</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%" rowspan="2" colspan="1">No.of Trees</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%" rowspan="2" colspan="1">No.of Structures </th>

                                                        </tr>
                                                        <tr style="width: 100%; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>

                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                                        </tr>
                                                    </thead>
                                                </HeaderTemplate>
                                                <ItemTemplate>

                                                    <td style="width: 3%; text-align: center; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblClasificationLand" runat="server" Text='<%#Eval("ClasificationLand")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                    </td>
                                                    <td style="font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                                    </td>
                                                    <td style="font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                                    </td>
                                                    <td style="font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                                    </td>


                                                    <td style="font-size: 12px; font-family: Poppins;">
                                                        <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 3%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                        <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                    </td>
                                                    <td style="width: 7%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                        <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                    </td>



                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>

                                        <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                                    </asp:GridView>
                                    <br />
                                    <br />
                                    <p>
                                        <span style="float: left; font-size: 20px; font-family: Poppins;">
                                            <label><b>Requisition No. :</b></label>
                                            <asp:Label ID="lblProjectIDAG1" runat="server"></asp:Label>
                                        </span>
                                        <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                                            <label><b>Project Name :</b></label>
                                            <asp:Label ID="lblProjecNameAG1" runat="server"></asp:Label>
                                        </span>
                                    </p>
                                </div>
                                <br />
                            </div>
                            <div id="AG1" runat="server" style="page-break-after: always !important;"></div>
                        </ItemTemplate>
                    </asp:ListView>
                </div>
            </div>
        </div>
        <%-- fifth page starts --%>

        <%-- sixth page starts --%>
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="">
                <div id="divnonagri" runat="server">
                    <div class="col-md-12">
                        <div class="mb-2 text-center">
                            <br />
                            <h5 style="text-align: center; font-size: 20px; border-bottom: 1px solid #111; display: inline-block;">Non Agriculture</h5>
                        </div>
                    </div>
                    <asp:ListView ID="lstnonagri" runat="server">
                        <ItemTemplate>
                            <div id="divNonAG1" runat="server" class="container-fluid" style="min-height: 1380px;">
                                <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow appentable" class="table table-bordered"
                                    AlternatingRowStyle-CssClass="gvAltRow" Width="100%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                                    <Columns>
                                        <asp:TemplateField>
                                            <HeaderTemplate>

                                                <thead>
                                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; font-size: 12px !important; margin-bottom: 1rem !important;">

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Survey No</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Classification</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name and Address of the Interested person</th>
                                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 50%;" colspan="4">Boundaries of the area to be acquired</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2" colspan="1">No. of Trees</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2" colspan="1">No. of Structures </th>

                                                    </tr>
                                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">
                                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>

                                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>

                                                    </tr>
                                                </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>

                                                <td style="width: 3%; text-align: center">
                                                    <asp:Label ID="lblnonagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                                </td>
                                                <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                </td>
                                                <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                </td>
                                                <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                </td>
                                                <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblClasificationLand" runat="server" Text='<%#Eval("Description")%>'></asp:Label>
                                                </td>
                                                <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                </td>
                                                <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                                </td>
                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                                </td>
                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                                </td>


                                                <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                                </td>
                                                <td style="width: 3%; font-size: 12px; text-align: right; font-family: Poppins;">
                                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                </td>
                                                <td style="width: 7%; font-size: 12px; text-align: right; font-family: Poppins;">
                                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                </td>



                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                                </asp:GridView>
                                <br />
                                <br />
                                <p>
                                    <span style="float: left; font-size: 20px; font-family: Poppins;">
                                        <label><b>Requisition No. :</b></label>
                                        <asp:Label ID="lblProjectIDNAG1" runat="server"></asp:Label>
                                    </span>

                                    <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                                        <label><b>Project Name :</b></label>
                                        <asp:Label ID="lblProjecNameNAG1" runat="server"></asp:Label>
                                    </span>
                                </p>
                                <br />
                            </div>
                            <br />

                            <div id="NAG1" runat="server" style="page-break-after: always;"></div>
                        </ItemTemplate>
                    </asp:ListView>
                </div>
            </div>
        </div>
        <%-- sixth page ends --%>

        <%-- New code ends --%>


        <%--test--%>
        <div style="display: none;">
            <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                <div class="container" style="margin-top: 40px; padding: 55px; width: 100% !important; margin-left: 0px; height: 100% !important; border: 2px solid black;">
                </div>
            </div>
        </div>
    </form>
</body>
</html>
