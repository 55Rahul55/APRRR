<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormVIFinal.aspx.cs" Inherits="APRR.Views.FormVIFinal" %>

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
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <script src="../assets/js/jquery.3.6.0.min.js" type="text/javascript"></script>
    <script type="text/javascript">

        $(document).ready(function () {

            //var PId = "CRR00024";
            /* var post_data = JSON.stringify({ "PId": PId });
             $.ajax({
                 type: "POST",
                 url: "FormVI.aspx/GetData",
                 dataType: "json",
                 data: post_data,
                 contentType: "application/json",
                 success: function (res) {
                     var Data = JSON.parse(res.d);
                     if (Data.length > 0) {
                         var tr = document.createElement('tr');
                         var Index = 1;
                         for (var i = 0; i < Data.length > 0; i++) {
                             var data = "<tr style='font-size:11px;'><td>" + Index + "</td><td>" + Data[i]["MandalName"] + "</td><td>" + Data[i]["VillageName"] + "</td><td>" + Data[i]["SurveyNo"] + "</td><td>" + Data[i]["SubDivision"] + "</td><td>" + Data[i]["TotalExtent"] + "</td><td>" + Data[i]["Extent Under Acquisition"] + "</td><td>" + Data[i]["ClasificationLand"] + "</td><td>" + Data[i]["Catagory OF Land"] + "</td><td>" + Data[i]["NameOfPattadhar"] + "</td><td>" + Data[i]["East"] + "</td><td>" + Data[i]["West"] + "</td><td>" + Data[i]["North"] + "</td><td>" + Data[i]["South"] + "</td><td>" + Data[i]["Detailes of Trees,Structures etc If Any"] + "</td></tr>";
                             Index++;
                             $("#tblFormVIDetails").append(data);
                         }
                         if (Data.length > 0) {
 
                         }
                         else {
                             Index = 1;
                             return false;
                         }
                     }
                 }
             });*/
        });
    </script>


    <%--<style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
            text-align: center;
        }

        .table thead tr th {
            background: #074a86;
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
        }

        th {
            background-color: white;
            font-weight: normal;
        }
        /*First table*/


        #tblAGs thead tr th {
            background: #074a86;
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
        }

        #tblAGs tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblAGs tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        .table {
            margin-bottom: 0px;
        }



        .Increase {
            width: 50px;
        }
        /*second table*/
        #tblshow thead tr th {
            background: #074a86;
            color: white;
            text-align: center;
            vertical-align: middle;
        }

        #tblshow tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblshow tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        .auto-style8 {
            width: 386px;
        }

        .auto-style9 {
            position: relative;
            width: 100%;
            -ms-flex: 0 0 100%;
            flex: 0 0 100%;
            max-width: 100%;
            left: 0px;
            top: 0px;
            padding-left: 15px;
            padding-right: 15px;
        }

        .auto-style10 {
            height: 2017px;
        }
    </style>--%>
    <%-- <style>
        table * {
            /*font-size:11px !important;*/
            padding: 1px;
        }

        table thead th, table th {
            font-size: 11px !important;
        }

        table thead th {
            background: #074a86 !important;
            color: white !important;
        }
    </style>--%>
    <style>
        .gvRow td:first-child {
            display: none;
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
</head>
<body>
    <form id="form1" runat="server">

        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important; border: 2px solid black;">

                <div style="background-color: White; padding: 40px;">
                    <div id="divPrints">

                        <div class="row" runat="server" style="border: 1px">
                            <div class="col-md-12">
                                  <div class="mb-2 float-right">
                                    <asp:Image ID="imgqr" runat="server" Height="150px" Width="150px" />
                                </div>
                                <div class="mb-2">


                                    <h5 style="text-align: center; font-size: 30px;">Form No-VI (A)

                                    <br />

                                        <%-- <p style="text-align: center;">--%>
                                        [Under Section 11 (1) of the Act,
                                                 <br />

                                        30 of 2013 read with Sub Rule (1) of Rule 19]
                                   <%-- </p>--%>


                                        <br />

                                        <%--<h5 style="text-align: center; font-size: 25px;">--%>
                                        <u>PRELIMINARY NOTIFICATION</u>
                                    </h5>
                                    
                                </div>
                              
                            </div>
                        </div>
                        <br />
                        <section>
                        <div class="">
                            <div style="display:flex;justify-content:space-between;">
                                <div>
                                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal">
                                        <span style="float:left">
                                             RC.No.<strong>
                                        <%--Label3--%>
                                        <asp:Label ID="lblRcNo" runat="server">------------------</asp:Label> </strong>
                                        </span>
                                        <span style="float:right">
                                              Dt.<strong>
                                        <asp:Label ID="lblDate" runat="server">--------------</asp:Label>

                                    </strong>
                                        </span>
                                    </p>
                                </div>
                            <%--    <div>
<p style="font-size: 20px; font-family: Poppins; font-weight: normal">
                                   

                                   

                                </p>
                                </div>
                                <div>
                                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal">
                                  

                                </p>
                                </div>--%>
                            </div>
                          


                        </div>
                        </section>



                        <br />
                        <br />


                        <%-- <p style="text-align: center">****</p>--%>

                        <section>

                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal">
                                Whereas it appears to the District Collector 
                                 <strong>
                                     <asp:Label ID="lblAcquire" runat="server"></asp:Label>
                                 </strong>&nbsp;that the lands specified in the schedule below are needed for a public purpose, to wit, for <strong>
                                     <asp:Label ID="lblProjectName" runat="server"></asp:Label>
                                 </strong>&nbsp;notice to that effect is hereby given to all to whom it may concern in accordance with the provisions of Section-11(1) of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act, 2013 (Central Act No. 30 of 2013).
                            </p>

                        </section>
                        <section>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                Social Impact Assessment Study was carried out by the State Social Impact Assessment Unit and a report submitted. The summary of the Social Impact Assessment report is as follows
                                <asp:Label ID="lblsocialimpactreport" runat="server"></asp:Label>.

                            </p>

                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                A total number of <strong>
                                    <asp:Label ID="lblfamilycount" runat="server"></asp:Label></strong> families are likely to be displaced due to land acquisition.


                            </p>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                The Reasons necessitating such displacement are given below:



                            </p>
                            <br />
                            <strong>
                                <asp:Label ID="lbldisplacementreason" runat="server"></asp:Label></strong>
                            <br />

                        </section>
                        <section>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                The Joint Collector is appointed as Administrator vide Notification issued in G.O.Ms.No.<strong>
                                    <asp:Label ID="lblgono" runat="server"></asp:Label></strong> dt. <strong>
                                        <asp:Label ID="lblsec43date" runat="server"></asp:Label></strong> under Section-43(1) of the Act for the purpose of rehabilitation and resettlement of the affected families.

                            </p>
                        </section>
                        <section>
                            <ul>
                                <li>
                                    <%--&nbsp;&nbsp;&nbsp;--%>
                                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                        <b>[And whereas it has become necessary to acquire immediate possession of the land / lands specified in the Schedule below, the undersigned, hereby, directs that the land / lands be acquired under the provisions of Section 40 of the Act.] *</b>


                                    </p>
                                </li>
                            </ul>
                        </section>
                        <section>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                Now, therefore, in exercise of the powers conferred under Section-12 of the Act, the District Collector
                                <asp:Label ID="lblcol3" runat="server"></asp:Label>
                                hereby, designates the Sub-Collector / Revenue Divisional Officer/ Spl. Dy. Collector, his staff and workmen to exercise the powers conferred under the above said section.


                            </p>
                        </section>
                        <section>
                            <ul>
                                <li>
                                    <%--&nbsp;&nbsp;&nbsp;--%>
                                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                        <b>[Under Sub section (4) of Section 40 of the said Act, the District Collector
                                            <asp:Label ID="lblcol2" runat="server"></asp:Label>, Andhra Pradesh State hereby directs that the Social Impact Assessment Study under section 4 of the Act shall be exempted
                                            <asp:Label ID="lblsocialimpactsection4" runat="server"></asp:Label>].</b>


                                    </p>
                                </li>
                            </ul>
                        </section>
                        <section>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                Under section 11(4) of the Act, no person shall make any transaction or cause any transaction of land ie, sale / purchase etc. or create any encumbrances on such land from the date of this notification without the prior approval of the Collector.



                            </p>
                        </section>
                        <section>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                Objections to the acquisition, if any, may be filed by the person(s) interested within 60 (sixty) days from the date of publication of this Notification as provided under Section-15 of the Act before the Collector.




                            </p>

                        </section>
                        <section>
                            <b style="text-align: left; font-size: 20px; font-family: Poppins;">* Strike off when urgency clause is not going to be invoked u/s 40.</b>
                        </section>
                        <br />
                        <br />


                    </div>

                </div>
            </div>
        </div>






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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>' ></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
        </div>

        <br />

        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>




        <div id="divAG2" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 100% !important;">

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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
        </div>
        <br />





        <div id="AG2" runat="server" style="page-break-after: always !important;"></div>

        <div id="divAG3" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 100% !important;">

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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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

        </div>

        <br />





        <div id="AG3" runat="server" style="page-break-after: always;"></div>


        <div class="container" id="divAG4" runat="server" style="padding: 0px; height: 100% !important;">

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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
        </div>
        <br />


        <div id="AG4" runat="server" style="page-break-after: always;"></div>



        <div class="container" id="divAG5" runat="server" style="padding: 0px; height: 100% !important;">
            <br />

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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
        </div>
        <br />

        <div id="AG5" runat="server" style="page-break-after: always;"></div>




        <%--Non-AgricultureGrid--%>



        <div class="container" id="divNonAG1" runat="server" style="padding: 0px; height: 100% !important;">


            <center> <b style="margin-left:200px; font-size: 25px;"> Non-Agriculture</b></center>
            <br />
            <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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

                            <%--,D.MandalID,D.MandalName,E.VillageID,E.VillageName--%>

                            <td style="text-align: center">
                                <%#Container.DataItemIndex+1 %>
                            </td>
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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

        </div>
        <br />

        <div id="NAG1" runat="server" style="page-break-after: always;"></div>


        <div id="divNonAG2" runat="server" class="container" style="padding: 0px; height: 100% !important; margin-left: 0px;">

            <br />
            <asp:GridView ID="gvNonAgri2" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow" Width="125%" AutoGenerateColumns="false">
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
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
                             <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 20px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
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



        </div>










        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container" style="margin-top: 40px; padding: 55px; width: 115% !important; margin-left: 0px; height: 100% !important;">
                <section style="text-align: center;">
                    <%--<h5><b>SCHEDULE </b></h5>--%>
                </section>











                <%-- <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow">
                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>
                                <thead>
                                    <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal Name</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village Name</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">SubDivision</th>

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Classificationof Land</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Land Catagory</th>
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
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblMandalName" runat="server" Width="80px" Text='<%#Eval("MandalName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblVillageName" runat="server" Width="70px" Text='<%#Eval("VillageName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Width="50px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSubDivision" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="Label4" runat="server" Width="50px" Text='<%#Eval("ClasificationLand")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="Label8" runat="server" Width="50px" Text='<%#Eval("LandType")%>'></asp:Label>
                                </td>
                                <td style="width: 20%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Width="50px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Width="50px" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Width="50px" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Width="50px" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="width: 14%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Width="50px" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                               
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>

                <br />
                <asp:GridView ID="gvNonAgri" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow">
                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>
                                <thead>
                                    <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal Name</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village Name</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">SubDivision</th>

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Classificationof Land</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Land Catagory</th>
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
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblMandalName" runat="server" Width="80px" Text='<%#Eval("MandalName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblVillageName" runat="server" Width="70px" Text='<%#Eval("VillageName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Width="50px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSubDivision" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="Label4" runat="server" Width="50px" Text='<%#Eval("ClasificationLand")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="Label8" runat="server" Width="50px" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="width: 20%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Width="50px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Width="50px" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Width="50px" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="width: 12%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Width="50px" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="width: 14%; font-size: 10px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Width="50px" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                               
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>

                <br />--%>

                <div class="col-md-6">
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal">

                        <br />
                        Place : <strong>
                            <asp:Label ID="lblPlace" runat="server">------------------</asp:Label>
                            <br />
                        </strong>

                    </p>

                </div>
                <div class="col-md-6">
                    <p style="text-align: right; font-size: 20px; font-family: Poppins; font-weight: normal">

                        <br />
                        &nbsp;<b>District Collector</b>
                        <br />
                        <asp:Label ID="lbldistcol" runat="server"></asp:Label>
                    </p>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal">
                            Date : <strong>
                                <asp:Label ID="lblcdate" runat="server"></asp:Label>
                                <br />
                            </strong>

                        </p>

                    </div>
                    <div class="col-md-6">
                        <p style="text-align: right; font-size: 20px; font-family: Poppins; font-weight: normal">
                            <strong>District:  
                                <asp:Label ID="lblDistrictName" runat="server">------------------</asp:Label>
                            </strong>
                        </p>
                    </div>


                </div>

                <section>
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Tahsildar(s) concerned.----------------
                    </p>
                </section>
                <section>
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Sub Registrar(s), concerned. ------------ 
                    </p>
                </section>
                <%--</div>--%>
            </div>
        </div>


    </form>
</body>
</html>
