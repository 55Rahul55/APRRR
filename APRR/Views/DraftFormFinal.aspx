<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DraftFormFinal.aspx.cs" Inherits="APRR.Views.DraftFormFinal" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <%--, shrink-to-fit=no--%>
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="assets/images/favicon.png" sizes="35x35" type="image/png" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <script src="../assets/js/jquery.3.6.0.min.js" type="text/javascript"></script>

    <style>
        .gvRow td:first-child {
            display: none;
        }

        #gvNonAgri1 td {
            height: 50px !important;
            font-size: 20px !important;
        }



        .gvRow td, .gvRow th {
            font-size: 18px !important;
        }

        .gvAltRow td:first-child {
            display: none;
        }
        /*#gvAgri1 td, #gvAgri1 th {
            font-size: 14px !important;
            margin-left: -15px;
        }

        #gvNonAgri td, #gvNonAgri th {
            font-size: 14px !important;
            margin-left: -15px;
        }*/

        .auto-style2 {
            text-decoration: underline;
        }

        /*@media print {
            .container {
                max-width: 100% !important;
                width: 100% !important;
                margin: 0 auto;
            }
        }*/
        .total-border {
            border: 2px solid black;
            height: 1480px !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <%--first Doc--%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container total-border" style="margin-top: 15px; height: 1500px !important">


                <%--<div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black;">--%>


                <div style="background-color: White; padding: 30px;">


                    <div class="row" runat="server">
                        <div class="col-md-12" style="margin: auto">
                            <div class="mb-2 float-right">
                                    <asp:Image ID="imgqr" runat="server" Height="150px" Width="150px" />
                                </div>
                            <div class="mb-2">
                                <br />

                                <h5 style="text-align: center; font-size: 30px;">Form No-VII


                                    <br />

                                    <br />
                                    </h5>
                                  <h6  style="text-align: center; font-size: 25px;" class="auto-style2">  [Under Section-19 (1) of the Act read with sub Rule (1) of Rule 25]</h6>


                                        
                                    <br />
                                    <br />

                                    <%--<h5 style="text-align: center; font-size: 25px;">--%>
                                    <h5 style="text-align: center; font-size: 25px;" class="auto-style2"><strong>Declaration</strong></h5>
                            </div>
                        </div>
                    </div>
                    <br />
                    <br />
                        
                           <section>
                        <div class="">
                            <div style="display:flex;justify-content:space-between;">
                                <div>
                                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal">
                                        <span style="float:left">
                                             DD ID :<strong>
                                        <%--Label3--%>
                                        <asp:Label ID="lblddid" runat="server">------------------</asp:Label> </strong>
                                        </span>
                                
                                    </p>
                                </div>
         
                            </div>
                          


                        </div>
                        </section>
                        <br />

                    <%--date and RC No Design--%>
                    <div style="display: block; overflow: hidden">


                        <span style="float: left; font-size: 20px; font-family: Poppins; font-weight: normal">RC.No :<strong>

                            <asp:Label ID="lblRcNo" runat="server"></asp:Label>

                        </strong>

                        </span>




                        <span style="float: right; font-size: 20px; font-family: Poppins; font-weight: normal">Date :<strong>
                            <asp:Label ID="lblDate" runat="server"></asp:Label>
                        </strong>

                        </span>



                    </div>

                    <br />
                    <br />
                    <br />
                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">
                            &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; Whereas it appears to the District Collector-
                            <strong>
                                <asp:Label ID="lblDistrictCol1" runat="server"></asp:Label>
                                &nbsp;</strong>that a total extent of Acs.<strong><asp:Label ID="lblAcres" runat="server"></asp:Label>
                                    &nbsp;</strong>of land is required in the Village  
                            <strong>
                                <asp:Label ID="lblVillage" runat="server"></asp:Label>
                                &nbsp;</strong>Mandal 
                            <strong>
                                <asp:Label ID="lblMandal" runat="server"></asp:Label>&nbsp;</strong>District 
                            <strong>
                                <asp:Label ID="lblDistrict2" runat="server"></asp:Label>&nbsp;</strong>for a public purpose viz.<strong>
                                    <asp:Label ID="lblPurpose" runat="server"></asp:Label>
                                    &nbsp;</strong>the District Collector having been satisfied that the land / lands specified in the schedule below has / have to be acquired for public purpose, after having heard the objections of the persons interested and after due enquiry as provided U/s 15 of the Act 30 of 2013 and that the Requiring Body viz.<strong>
                                        <asp:Label ID="lblViz" runat="server"></asp:Label>
                                        &nbsp;</strong>has deposited the amount in full towards the cost of acquisition of the lands, the following Declaration is made under section 19 (1) of the Act 30 of 2013 (Central Act 30 of 2013).
                        </p>
                    </section>

                    <br />
                    <br />
                    <br />


                    <section>
                        <p style="text-align: center; font-size: 25px; font-family: Poppins; font-weight: normal; line-height: 25px;">
                            <span class="auto-style2"><strong>Declaration</strong></span>
                        </p>
                    </section>
                    <br />
                    <br />
                    <br />

                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">
                            &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; Under Section 19 (1) of the Act 30 of 2013 (Central Act 30 of 2013), the District Collector<strong>
                                <asp:Label ID="lblDistrictCol2" runat="server"></asp:Label>
                                &nbsp;</strong>district, hereby, declares that the land / lands specified in the Schedule below and measuring<strong>
                                    <asp:Label ID="lblAcres2" runat="server"></asp:Label>
                                    &nbsp;</strong>acres; be the same a little more or less, is / are needed for a public purpose, to with for<strong>
                                        <asp:Label ID="lblPurpose2" runat="server"></asp:Label>
                                    </strong>
                        </p>
                    </section>

                    <br />
                    <br />

                    <br />
                    <br />
                </div>

                <%--</div>--%>
            </div>
        </div>

          <center> <h3 style="font-weight:bold;margin-top:14px">Schedules</h3></center>
                <br />


                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Agriculture Lands : </b></center>
                <br />
        <div id="AG1div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divAG1" runat="server" style="padding: 10px; margin-top: 35px; height: 1480px !important; page-break-after: always !important;">
 
                <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                   
                                         </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>


        <div id="AG2div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divAG2" runat="server" style="padding: 10px; margin-top: 35px; height: 1480px !important; page-break-after: always !important;">
                <%-- <div class="container" id="div1" runat="server" style="padding:0px; height: 100% !important;">--%>
                <%--    <b style="font-size: 25px; text-align: center">Agriculture : </b>--%>

                <center> <h3 style="font-weight:bold;margin-top:14px">Schedules</h3></center>
                <br />


                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Agriculture Lands : </b></center>
                <br />


                <asp:GridView ID="gvAgri2" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                    </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>

        <div id="AG3div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divAG3" runat="server" style="padding: 10px; margin-top: 35px; height: 1480px !important; page-break-after: always !important;">
                <%-- <div class="container" id="div1" runat="server" style="padding:0px; height: 100% !important;">--%>
                <%--    <b style="font-size: 25px; text-align: center">Agriculture : </b>--%>

                <center> <h3 style="font-weight:bold;margin-top:14px">Schedules</h3></center>
                <br />


                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Agriculture Lands : </b></center>
                <br />


                <asp:GridView ID="gvAgri3" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                    </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>

        <div id="AG4div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divAG4" runat="server" style="padding: 10px; margin-top: 35px; height: 1480px !important; page-break-after: always !important;">
                <%-- <div class="container" id="div1" runat="server" style="padding:0px; height: 100% !important;">--%>
                <%--    <b style="font-size: 25px; text-align: center">Agriculture : </b>--%>

                <center> <h3 style="font-weight:bold;margin-top:14px">Schedules</h3></center>
                <br />


                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Agriculture Lands : </b></center>
                <br />


                <asp:GridView ID="gvAgri4" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                    </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>

        <%-- AG2div divAG2 AG3div divAG3 AG4div divAG4 AG5div divAG5--%>
        <div id="AG5div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divAG5" runat="server" style="padding: 10px; margin-top: 35px; height: 1480px !important; page-break-after: always !important;">
                <%-- <div class="container" id="div1" runat="server" style="padding:0px; height: 100% !important;">--%>
                <%--    <b style="font-size: 25px; text-align: center">Agriculture : </b>--%>

                <center> <h3 style="font-weight:bold;margin-top:14px">Schedules</h3></center>
                <br />


                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Agriculture Lands : </b></center>
                <br />


                <asp:GridView ID="gvAgri5" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                    </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>

        <%--Non-Agri grid--%>
        <div id="NAG1div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divNonAG1" runat="server" style="padding: 10px; page-break-after: always !important; margin-top: 35px">

                <%--  <center> <b style="font-size: 25px; text-align: left">Non-Agriculture : </b></center>--%>
                <%--<h3 style="text-align: left">Non-Agriculture Land :</h3>--%>
                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Non-Agriculture Lands : </b></center>
                <br />

                <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 10%;" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 15%;" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 25%;" colspan="4">Boundaries of the area to be acquired</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" colspan="2">Details of Trees , Structures </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%;">East</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">West</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">North</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">South</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Type</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Count</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>



        <div id="NAG2div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divNonAG2" runat="server" style="padding: 10px; page-break-after: always !important; margin-top: 35px">

                <%--  <center> <b style="font-size: 25px; text-align: left">Non-Agriculture : </b></center>--%>
                <%--<h3 style="text-align: left">Non-Agriculture Land :</h3>--%>
                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Non-Agriculture Lands : </b></center>
                <br />

                <asp:GridView ID="gvNonAgri2" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 10%;" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 15%;" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 25%;" colspan="4">Boundaries of the area to be acquired</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" colspan="2">Details of Trees , Structures </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%;">East</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">West</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">North</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">South</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Type</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Count</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>


        <div id="NAG3div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divNonAG3" runat="server" style="padding: 10px; page-break-after: always !important; margin-top: 35px">

                <%--  <center> <b style="font-size: 25px; text-align: left">Non-Agriculture : </b></center>--%>
                <%--<h3 style="text-align: left">Non-Agriculture Land :</h3>--%>
                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Non-Agriculture Lands : </b></center>
                <br />

                <asp:GridView ID="gvNonAgri3" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 10%;" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 15%;" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 25%;" colspan="4">Boundaries of the area to be acquired</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" colspan="2">Details of Trees , Structures </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%;">East</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">West</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">North</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">South</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Type</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Count</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>


        <div id="NAG4div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divNonAG4" runat="server" style="padding: 10px; page-break-after: always !important; margin-top: 35px">

                <%--  <center> <b style="font-size: 25px; text-align: left">Non-Agriculture : </b></center>--%>
                <%--<h3 style="text-align: left">Non-Agriculture Land :</h3>--%>
                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Non-Agriculture Lands : </b></center>
                <br />

                <asp:GridView ID="gvNonAgri4" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 10%;" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 15%;" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 25%;" colspan="4">Boundaries of the area to be acquired</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" colspan="2">Details of Trees , Structures </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%;">East</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">West</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">North</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">South</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Type</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Count</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>


        <div id="NAG5div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divNonAG5" runat="server" style="padding: 10px; page-break-after: always !important; margin-top: 35px">

                <%--  <center> <b style="font-size: 25px; text-align: left">Non-Agriculture : </b></center>--%>
                <%--<h3 style="text-align: left">Non-Agriculture Land :</h3>--%>
                &nbsp;&nbsp;<center class="text-left"> <b style="font-size: 23px;font-weight:400">Non-Agriculture Lands : </b></center>
                <br />

                <asp:GridView ID="gvNonAgri5" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 10%;" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 15%;" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 25%;" colspan="4">Boundaries of the area to be acquired</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" colspan="2">Details of Trees , Structures </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%;">East</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">West</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">North</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">South</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Type</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white; width: 8%">Structure Count</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="font-size: 20px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>

            </div>

        </div>


        <%--scheudle grid--%>
        <div id="Abstractdiv" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div class="container total-border" id="divgvAbstract" runat="server" style="height: 1480px !important">
                <section>
                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; margin-top: 30px; line-height: 35px">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; A plan of the land / lands is kept in the Office of the Collector<asp:Label ID="Label3" runat="server"></asp:Label>
                        and may be inspected on any working day during Office hours.
                    </p>
                </section>
                <br />
                <section>
                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 35px">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; The number of families likely to be rehabilitated and resettled due to land acquisition is<asp:Label ID="Label4" runat="server"></asp:Label>
                        for whom the Resettlement Area is identified. The details of the Resettlement Area are as follows
                    </p>
                </section>


                <br />
                <asp:GridView ID="gvAbstract" runat="server" HeaderStyle-CssClass="gvHeader" Style="padding: 0px; width: 100%" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; height: 50px !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; width: 5%; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name of the&nbsp;District</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%" rowspan="2">Name of the&nbsp;Mandal</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%" rowspan="2">Name of the&nbsp;Village</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Total Land Area</th>

                                    </tr>
                                    <tr style="width: 100% !important; height: 50px !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Agriculture<br />
                                            (In Acres)</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Non-Agriculture (In Sq.Yards)</th>
                                    </tr>

                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="width: 5%; height: 50px; font-size: 20px; text-align: center; font-family: Poppins;">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("DistName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("MandalName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("VillageName")%>'></asp:Label>
                                </td>

                                <%--   AreaUnderRequisition_Agri	AreaUnderRequisition_NonAgri--%>
                                <td style="width: 20%; text-align: right; height: 50px; font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="Label1" runat="server" Width="150px" Text='<%#Eval("AreaUnderRequisition_Agri")%>'></asp:Label>
                                </td>
                                <td style="width: 20%; text-align: right; height: 50px; font-size: 20px; font-family: Poppins;">
                                    <asp:Label ID="Label2" runat="server" Width="150px" Text='<%#Eval("AreaUnderRequisition_NonAgri")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                            <ItemStyle Height="70px" />
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>
                <br />
                <br />
                <div>
                    <section>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal; margin-top: 15px;">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; A summary of the Rehabilitation and Resettlement Scheme is appended.

                        </p>
                    </section>
                    <br />
                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Mines of coal, iron-stone, slate or other minerals lying under the said land or any particular portion of the said land, except such parts of the mines and minerals which may be required to be dug or removed or used during the construction phase of the project for the purpose of which the land is being acquired are not needed.


                        </p>
                    </section>

                </div>

                <div style="overflow: hidden; margin-top: 45%;">
                    <div style="overflow: hidden">
                        <span style="float: left; font-size: 20px; font-family: Poppins; width: 50%; height: 25px;">
                            <label><b>Place :</b></label>
                            <strong>
                                <asp:Label ID="lblPlace" runat="server"></asp:Label>
                            </strong>
                        </span>

                        <span style="float: right; font-size: 20px; width: 50%; text-align: right; font-family: Poppins;">
                            <label>
                                <b>District Collector
                                </b>
                            </label>

                        </span>
                    </div>

                    <div>
                        <span style="float: left; font-size: 20px; font-family: Poppins;">
                            <label><b>Date :</b></label>
                            <strong>
                                <asp:Label ID="lblDate2" runat="server"></asp:Label>
                            </strong>
                        </span>

                        <span style="float: right; font-size: 20px; font-family: Poppins;">
                            <label>

                                <strong>

                                    <asp:Label ID="lblDistrictColname" runat="server"></asp:Label>
                                </strong>
                                <b>District
                            </label>
                        </span>
                    </div>
                </div>
            </div>
            <br />
        </div>

    </form>
</body>
</html>
