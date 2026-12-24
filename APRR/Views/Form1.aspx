<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="Form1.aspx.cs" Inherits="APRR.Views.Form1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <meta charset="utf-8" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />


   
    <%--<style type="text/css">
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
        }


        .table thead tr th {
        }

        th {
            background-color: white;
            font-weight: normal;
        }
        /*First table*/


        /*#tblAGs thead tr th {
            background: #074a86;
            
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
            font-size: 14px;
        }*/

        /*#tblAGs tbody tr td {
            font-size: 12px;
        }*/


        #tblAGs tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblAGs tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        
       
        /*second table*/
        /*#tblshow thead tr th {
            background: #074a86;
            color: white;
            text-align: center;
            vertical-align: middle;
            font-size: 12px;
        }*/

        /*#tblshow tbody tr td {
            font-size: 12px;
        }*/

        #tblshow tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblshow tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        /*#tbl3 thead tr th {
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
        }*/

        #tbl3 tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tbl3 tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }


        .gvHeader table thead th:first-child {
            display: none;
        }

        .gvHeader table thead th:first-child {
            display: none;
        }

        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }
    </style>--%>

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
    </style>

</head>
<%--<body style="font-family: 'Times New Roman', Times, serif">--%>
<body>
    <form id="form1" runat="server">

        <%--test--%>

        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black;">



                <div id="divPrints">

                    <div class="row" runat="server" style="border: 1px">
                        <div class="col-md-12">
                            <div class="mb-2">


                                <h5 style="text-align: center; font-size: 30px; font-family: Poppins;">FORM-I
                                       <br />
                                    [See rule-3]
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
                                    Name :<strong>
                                        <asp:Label ID="lblName" runat="server"></asp:Label>
                                        <%--<asp:Label ID="lblName" runat="server"  >నవీన్</asp:Label>--%>
                                        <br />
                                    </strong>
                                    <%--Designation--%>
                                    and/or   <strong>
                                        <asp:Label ID="lblDesignationName" runat="server"></asp:Label>
                                    </strong>of the Requiring Body 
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
                                    1. The District Collector
                                    <br />
                                    District :&nbsp; <strong>
                                        <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                                    </strong>
                                    <br />
                                    2.Commissioner,<br />
                                    Rehabilitation &amp; Resettlement, Andhra Pradesh State.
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
                                 </strong>&nbsp;project/purpose and the details are furnished in Appendix I,II &amp; III along with three Combined Sketch showing the lands to be acquired.
                        </p>

                    </section>
                    <section>

                        <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                            Requisite cost of acquisition including cost of social impact assessment study  (SIA) is available and will be deposited in your office, as and all further necessary information and assistance will be provided on the date/time appointed/stipulated by you.
                        </p>



                        <br />
                        <br />
                    </section>



                    <div style="min-height: 240px;">
                    </div>
                    <p style="text-align: right; margin-left: 100px; margin-right: 110px; font-size: 20px; font-family: Poppins;">
                        <br />
                        <br />
                        <strong>Yours faithfully</strong>
                        <br />
                        <strong style="color: black">Requiring body</strong>
                    </p>
                    <div style="min-height: 550px;">
                    </div>

                    <%--new code--%>
                    <div class="row">
                        <div class="col-md-2"></div>
                        <div class="col-sm-3">
                            <div style="float: left; font-size: 20px; font-family: Poppins;">
                                <label><b>Project Id :</b></label>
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



        <%--<div style="background-color: White; page-break-after: always!important;">--%>
        <%--<div style="background-color: White;  padding:30px; width: 110% !important; page-break-after: always!important;">--%>
        <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black; page-break-after: always !important;">
            <br />

            <h5 class="text-center" style="font-size: 30px; font-family: Poppins;">Appendix-I</h5>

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

                        <tr>
                            <td>6
                            </td>
                            <td>Area of the agricultural and irrigated multi-cropped land</td>
                            <td>
                                <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label></td>
                        </tr>

                        <tr>
                            <td>7
                            </td>
                            <td>Reasons for inclusion of agricultural and irrigated multi-cropped land</td>
                            <td>
                                <asp:Label ID="lblReason" runat="server" Text=""></asp:Label></td>
                        </tr>
                        <tr id="trNonAG1" runat="server">
                            <td>8</td>
                            <td colspan="2">Annexures attached below (Non-Agriculture)  </td>

                        </tr>
                        <tr id="trNonAG2" runat="server">
                            <td>9
                            </td>
                            <th>Reasons for the inclusion of religious building, grave yard or tomb etc. for acquisition, if any.</th>
                            <th>
                                <asp:Label ID="lblReason2" runat="server" Text=""></asp:Label></th>
                        </tr>

                    </table>
                </div>
            </div>


            <div style="min-height: 340px;">
            </div>

            <p style="text-align: right; margin-left: 100px; margin-right: 110px; font-size: 20px; font-family: Poppins;">


                <strong style="color: black">Requiring body</strong>
            </p>


            <%--new code--%>
            <div style="min-height: 750px;">
            </div>
            <div class="row" style="padding: 20px; font-size: 20px; font-family: Poppins;">
                <div class="col-md-2"></div>
                <div class="col-sm-3">
                    <div style="float: left">
                        <label><b>Project Id :</b></label>
                        <asp:Label ID="lblAProjectId" runat="server"></asp:Label>
                    </div>
                </div>
                <div class="col-md-1"></div>
                <div class="col-sm-5">
                    <div style="float: right; margin-right: 150px;">
                        <label><b>Project Name :</b></label>
                        <asp:Label ID="lblAProjectName" runat="server"></asp:Label>
                    </div>
                </div>
                <div class="col-md-1"></div>
            </div>


        </div>


        <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black; page-break-after: always !important;">

            <h5 style="text-align: center; font-size: 30px;">Appendix-II
            </h5>

            <br />

            <div class="row" runat="server" style="font-size: 20px; font-family: Poppins; margin: 0px">
                <div class="col-md-12" style="margin: 0px; padding: 0px !important;">

                    <center>
                          <table id="tbl3" style="font-size: 20px; font-family:Poppins;" class="table table-bordered"> <%--style="width:100%; line-height:40px;"--%>
                              <thead> <tr>
                                 <td style="background-color:#074a86 !important;color:whitesmoke" ></td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"  >Name of the Project </td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"> <asp:Label ID="lblNameOfProject" runat="server"></asp:Label></td>
                            </tr></thead>
                            <tbody>
                               
                                <tr>
                                 <td>1</td>
                                <td>Name of the Department or Government or Company,Local Authority,Institution : </td>
                                <td> <asp:Label ID="lblDepartment" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>2</td>
                               <td>Official Designation of the representative of the requiring body authorised to sign the requisition : </td>
                              <td> <asp:Label ID="lblDesignation" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>3</td>
                                <td>Purpose of Acquisition (in detail) : </td>
                                <td> <asp:Label ID="lblPurpose" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>Whether the requisition is Filed u/s 2(1) of the
                                     Act by the Government or Department for its own use hold and control : </td>
                               <td> <asp:Label ID="lblReq1" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                 <td>5</td>
                                <td>Whether the requisition is Filed u/s 2(1)(a) to 2(1)(f) of the Act :</td>
                                <td><asp:Label ID="lblReq2" runat="server"></asp:Label></td>
                                </tr>
                               <tr>
                                 <td>6</td>
                                <td>Whether the requisition is Filed u/s 2(2)(a) or (b) of the Act : </td>
                               <td> <asp:Label ID="lblReq3" runat="server"></asp:Label></td>
                            </tr>
                               <tr>
                                 <td>7</td>
                                <td>How many families are affected as described u/s 3(c)(i) to (vi) of the Act :</td>
                                <td>  <asp:Label ID="lblFamilies" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                <td>8</td>
                               <td> Whether the requisition is Filed u/s 40 of the Act :</td>
                              <td> <asp:Label ID="lblReq4" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>9</td>
                                <td>if so, on what ground ?</td>
                             <td>  <asp:Label ID="lblGround" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>10</td>
                                <td>Has the land to be acquired already been taken over form the owners by private negotiation :</td>
                                <td><asp:Label ID="lblLandacquired" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>11</td>
                               <td>If so, on what date and on what terms(please state the terms of negotiation in short and attach the copy of it)</td>
                               <td> <asp:Label ID="lblDate" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>12</td>
                                <td>Date of issue of administrative approval for the project (copy to be attached)</td>
                               <td><asp:Label ID="lblDateofissue" runat="server"></asp:Label> </td>
                            </tr>
                              <tr>
                                 <td>13</td>
                                <td>Reason for delay in filing requisition is filed after 6 weeks from the date of administrative of the project.</td>
                                <td><asp:Label ID="lblDelayReason" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>14</td>
                                <td>By what time possession of the land is required</td>
                                <td><asp:Label ID="lblpossession" runat="server"></asp:Label> </td>
                            </tr>
                             
                        </tbody></table>
                            </center>
                </div>
            </div>
            <div style="min-height: 200px;">
            </div>
            <p style="text-align: right; margin-left: 82%; font-size: 20px; font-family: Poppins;">
                <br />
                <br />
                <strong style="color: black; font-weight: bold">Requiring body</strong>
            </p>
            <div style="min-height: 300px;">
            </div>

            <%--new code--%>
            <div class="row">
                <div class="col-md-2"></div>
                <div class="col-sm-3">
                    <div style="float: left; font-size: 20px; font-family: Poppins;">
                        <label><b>Project Id :</b></label>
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

            <br />
            <br />
            <%-- </div>--%>
        </div>



        <%-- <div style="background-color: White; border: 1px; border-color: black; page-break-after: always!important;">--%>
        <%--<div style="background-color: White; padding: 15px; page-break-after: always!important;">--%>
        <%--<div class="container" style="background-color: White; padding: 55px; width: 115% !important; height: 100% !important; page-break-after: always !important; border: 2px solid black;">
            <div class="container" style="margin: 20px auto; margin-left: 0px; border: 2px solid black;">--%>
        <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black; page-break-after: always !important;">
            <div id="divtoprint">
                <div class="row" runat="server" style="border: 1px">
                    <div class="col-md-12">
                        <div class="mb-2">
                            <br />

                            <h5 style="text-align: center; font-size: 30px;">Appendix-III
                                       
                            </h5>

                        </div>
                    </div>
                </div>
                <br />
                <center><span style="text-align: center; font-weight:bold; font-size: 20px">Certificate to be furnished along with the requisition for acquisition of land by the requiring authorities</span></center>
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
                        Certified that : -
                                   
                    </p>




                    <%-- <section style="width: 100%">--%>

                    <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                        1) The project for which the land is sought to be acquired has been
                                    administratively approved vide Department letter No <strong>&nbsp;<asp:Label ID="lblDeparmentLetter" runat="server"></asp:Label>
                                    </strong>, Dated <strong>
                                        <asp:Label ID="lblDeptDate" runat="server"></asp:Label>


                                    </strong>


                    </p>



                    <br />
                    <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                        2) The estimated cost of the project is of Rs.<strong>
                            <asp:Label ID="lblEstimateCost" runat="server"></asp:Label>&nbsp;</strong>and necessary budget
                                    was sanctioned and funds are available towards the cost of acquisition. The funds
                                        
                                         
                                    will be deposited as and when required.
                                        

                    </p>
                    <br />



                    <p style="text-align: left; font-size: 20px; font-family: Poppins;">
                        3)      The Department undertakes to pay the full amount, in case of decree by the Land
                                    Acquisition, Rehabilitation and Resettlement Authority / High Court / Supreme Court
                                        
                                      
                                    as and when asked to do so by the Collector/District Collector.
                                        

                    </p>
                    <br />
                    <%-- </section>--%>

                    <div style="min-height: 400px;">
                    </div>
                    <p style="text-align: right; margin-right: 15%; font-size: 20px; font-family: Poppins;">
                        <strong>Requiring body

                        </strong>

                    </p>

                    <div style="min-height: 600px;">
                    </div>

                    <%--new code--%>
                </div>


                <p>
                    <span style="float: left; font-size: 20px; font-family: Poppins;">
                        <label><b>Project Id :</b></label>
                        <asp:Label ID="lblA3ProjectId" runat="server"></asp:Label>
                    </span>

                    <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                        <label><b>Project Name :</b></label>
                        <asp:Label ID="lblA3ProjectName" runat="server"></asp:Label>
                    </span>
                </p>




            </div>
            <%--</div>--%>
        </div>




        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>

        <%--AgricultureGrid--%>

        <center> <b style="text-align: center; font-size: 25px; margin-left:250px;"> Agriculture</b></center>
        <br />
        <div id="divAG1" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 100% !important;">
            <asp:GridView ID="gvAgri1" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>



                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
            </asp:GridView>
            <br />
            <br />
            <%--<div style="min-height: 780px;">
            </div>--%>
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG1" runat="server"></asp:Label>
                </span>
                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG1" runat="server"></asp:Label>
                </span>
            </p>
            <br />
        </div>

        <br />
        <%-- </div>--%>
        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>


        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>


        <div id="divAG2" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 100% !important;">
            <%--<h5 style="text-align: center; font-size: 30px;">Agriculture</h5>
            <br />--%>
            <br />
            <asp:GridView ID="gvAgri2" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>



                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
            </asp:GridView>

            <%-- <div style="min-height: 550px;">
            </div>--%>
            <br />
            <br />

            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG2" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG2" runat="server"></asp:Label>
                </span>
            </p>
            <br />
        </div>
        <br />




        <%--</div>--%>
        <div id="AG2" runat="server" style="page-break-after: always !important;"></div>

        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>


        <%--<div class="container" id="divAG3" runat="server" style="background-color: White; padding:30px; width: 116% !important; 
                                    height: 100% !important; margin-left: 0px; ">--%>
        <div id="divAG3" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 100% !important;">
            <%--<h5 style="text-align: center; font-size: 30px;">Agriculture</h5>
            <br /> --%>
            <br />
            <asp:GridView ID="gvAgri3" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG3" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG3" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>

        <br />




        <%-- </div>--%>
        <div id="AG3" runat="server" style="page-break-after: always;"></div>


        <%-- <div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>

        <div class="container" id="divAG4" runat="server" style="padding: 0px; height: 100% !important;">
            <%--<h5 style="text-align: center; font-size: 30px;">Agriculture</h5>
            <br />--%>
            <br />
            <asp:GridView ID="gvAgri4" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG4" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG4" runat="server"></asp:Label>
                </span>
            </p>
            <br />
        </div>
        <br />

        <%--</div>--%>
        <div id="AG4" runat="server" style="page-break-after: always;"></div>


        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>


        <div class="container" id="divAG5" runat="server" style="padding: 0px; height: 100% !important;">
            <br />
            <%--<h5 style="text-align: center; font-size: 30px;">Agriculture</h5>
            <br />--%>
            <asp:GridView ID="gvAgri5" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG5" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG5" runat="server"></asp:Label>
                </span>
            </p>
            <br />
        </div>
        <br />
        <%--</div>--%>
        <div id="AG5" runat="server" style="page-break-after: always;"></div>


        <div class="container" id="divAG6" runat="server" style="padding: 0px; height: 100% !important;">
            <br />

            <asp:GridView ID="gvAgri6" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG6" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG6" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>
        <br />

        <div id="AG6" runat="server" style="page-break-after: always;"></div>

        <div class="container" id="divAG7" runat="server" style="padding: 0px; height: 100% !important;">
            <br />

            <asp:GridView ID="gvAgri7" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG7" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG7" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>
        <br />

        <div id="AG7" runat="server" style="page-break-after: always;"></div>

        <div class="container" id="divAG8" runat="server" style="padding: 0px; height: 100% !important;">
            <br />

            <asp:GridView ID="gvAgri8" runat="server" Width="125%" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>

                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">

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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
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
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDAG8" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameAG8" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>
        <br />

        <div id="AG8" runat="server" style="page-break-after: always;"></div>



        <%--Non-AgricultureGrid--%>

        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>
        <center> <b style="margin-left:200px; font-size: 25px;"> Non-Agriculture</b></center>
        <br />
        <div class="container" id="divNonAG1" runat="server" style="padding: 0px; height: 100% !important;">

            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>

            <br />
            <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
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
                    <label><b>Project Id :</b></label>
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
        <%--</div>--%>
        <div id="NAG1" runat="server" style="page-break-after: always;"></div>

        <%--<div class="container" style="margin-top: 40px; width: 116% !important; height: 100% !important; margin-left: 0px; border: 2px solid black;">--%>
        <div id="divNonAG2" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>
            <br />--%>
            <br />
            <asp:GridView ID="gvNonAgri2" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG2" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG2" runat="server"></asp:Label>
                </span>
            </p>
            <br />


        </div>
        <br />

        <div id="NAG2" runat="server" style="page-break-after: always;"></div>


        <div id="divNonAG3" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri3" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG3" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG3" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>
        <br />
        <div id="NAG3" runat="server" style="page-break-after: always;"></div>

        <div id="divNonAG4" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%-- <h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri4" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG4" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG4" runat="server"></asp:Label>
                </span>
            </p>
            <br />

        </div>
        <br />
        <div id="NAG4" runat="server" style="page-break-after: always;"></div>

        <div id="divNonAG5" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri5" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG5" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG5" runat="server"></asp:Label>
                </span>
            </p>
            <br>
        </div>

        <br />
        <div id="NAG5" runat="server" style="page-break-after: always;"></div>


        <div id="divNonAG6" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri6" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG6" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG6" runat="server"></asp:Label>
                </span>
            </p>
            <br />


        </div>

        <br />
        <div id="NAG6" runat="server" style="page-break-after: always;"></div>

        <div id="divNonAG7" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri7" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG7" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG7" runat="server"></asp:Label>
                </span>
            </p>
            <br>
        </div>

        <br />
        <div id="NAG7" runat="server" style="page-break-after: always;"></div>


        <div id="divNonAG8" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">
            <%--<h5 style="text-align: center; font-size: 30px;">Non-Agriculture</h5>--%>
            <br />
            <asp:GridView ID="gvNonAgri8" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">Name Of the Address Person Interested</th>
                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px" colspan="4">Boundaries of the area to be acquired</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">Details of Trees , Structures </th>

                                </tr>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Type</th>
                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Structure Count</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                            </td>




                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <br />
            <br />
            <p>
                <span style="float: left; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Id :</b></label>
                    <asp:Label ID="lblProjectIDNAG8" runat="server"></asp:Label>
                </span>

                <span style="float: right; margin-right: 150px; font-size: 20px; font-family: Poppins;">
                    <label><b>Project Name :</b></label>
                    <asp:Label ID="lblProjecNameNAG8" runat="server"></asp:Label>
                </span>
            </p>
            <br>
        </div>

        <%-- <br />
        <div id="NAG8" runat="server" style="page-break-after: always;"></div>--%>
    </form>
</body>
</html>



