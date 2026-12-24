<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="AppendixIReport.aspx.cs" Inherits="APRR.Views.AppendixIReport" %>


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
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />

    <style type="text/css">
        .auto-style3 {
            text-decoration: underline;
        }

        /*body {
            bs-font-sans-serif: system-ui,-apple-system,"Segoe UI",Roboto,"Helvetica Neue","Noto Sans","Liberation Sans",Arial,sans-serif,"Apple Color Emoji","Segoe UI Emoji","Segoe UI Symbol","Noto Color Emoji";
            bs-font-monospace: SFMono-Regular,Menlo,Monaco,Consolas,"Liberation Mono","Courier New",monospace;
            bs-gradient: linear-gradient(180deg, rgba(255, 255, 255, 0.15), rgba(255, 255, 255, 0));
            bs-body-font-family: var(--bs-font-sans-serif);
        }*/
    </style>
    <style>
        table, th, td {
     
            border: 1px solid black;
            border-collapse: collapse;
        }

        th {
            background-color: white;
            font-weight: normal;
        }

        .table table-bordered {
            width: 500%;
        }

        .Increase {
            width: 50px;
        }

        .auto-style8 {
            width: 386px;
        }

        .gvHeader th {
            padding: 3px;
            background-color: #DDEECC;
            color: maroon;
            border: 1px solid #bbb;
        }

        .gvRow td {
            padding: 3px;
            background-color: #ffffff;
            border: 1px solid #bbb;
        }

        .gvAltRow td {
            padding: 3px;
            background-color: #f1f1f1;
            border: 1px solid #bbb;
        }

        .gvHeader th:first-child {
            display: none;
        }

        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="script1" runat="server"></asp:ScriptManager>
        <div>
            <br />

            <%--<asp:Panel ID="printpdf" runat="server">--%>

            <asp:UpdatePanel ID="upanel" runat="server">
                <ContentTemplate>
                    <%--<div class="container" id="maindivs" style="margin: 20px auto; margin-left: 250px; height: 950px; margin-top: 80px; max-width: 1100px; border: 2px solid black;">--%>
                    <div>
                        <div id="divpdfprint" style="background-color: White; border: 1px; border-color: black; height: 5px">

                            <%-- <div class="card">--%>

                            <div id="divtoprint">
                                <%--class="card-body"--%>
                                <div class="row" runat="server">

                                    <div class="clearfix" runat="server">

                                        <div class="col-md-12">
                                            <div class="mb-2">


                                                <h5 style="text-align: center; margin-left: 580px; font-size: 25px" class="auto-style3">Appendix-I
                                                </h5>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <br />
                                <br />

                                <div class="row" id="maindiv" style="margin: 20px auto; margin-left: 150px; width: -25px; line-height: 25px; font-weight: normal; font-family: 'Times New Roman'">
                                    <center>
                                <table style="width:100%; background-color:white;line-height:65px" >
                            <tr>
                               
                                <th style="width:50px"><center></center></th>
                                <th style="width:300px">Name of the Project </th>
                                <th style="width:300px"> <asp:Label ID="lblProject" runat="server" Text=""></asp:Label></th>
                            </tr>
                           
                           
                             
                       <%--   <table style="width:100%;line-height:45px">--%>
                            <tr>
                                 <th style="width:50px"><center>1</center></th>
                                <th style="width:300px">Name of the District </th>
                                <th style="width:300px"> <asp:Label ID="lblDistricName" runat="server" Text=""></asp:Label></th>
                            </tr>
                            
                             <tr>
                                 <th style="width:50px"><center>2</center></th>
                                <th class="auto-style8">Name of the Mandal / Municipality  </th>
                                <th style="width:300px"> <asp:Label ID="lblMandalName" runat="server" Text=""></asp:Label></th>
                            </tr>
                            <tr>
                                 <th style="width:50px"><center>3</center></th>
                                <th class="auto-style8">Name of the Village </th>
                                <th style="width:300px"> <asp:Label ID="lblVillageName" runat="server" Text=""></asp:Label></th>
                            </tr>
                              </table>   
                                <%-- <table style="line-height:25px;width:500px; margin-left:60px">--%>
                                <%--table code--%>
                                        
                                    <asp:GridView ID="gvshow"   runat="server" Height="200px"
                                          AutoGenerateColumns="false">
                                        <%--HeaderStyle-CssClass="gvshowHeader" CssClass="gvshowRow" AlternatingRowStyle-CssClass="gvshowAltRow"--%>

                                       
                                      
                        <%--<Columns>--%>
                                        <Columns>
                                            <asp:TemplateField>
                        <HeaderTemplate>
                            <table id="tblAGs"  width="1200px">
                                <thead>
                                    <%--<tr class="gvshowHeader">--%>
                                    <tr>
                                         <th style="width:-55px; height:25px"></th>

                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Survey&nbsp;No</th>
                                        <th rowspan="2">Total Extent A.Cs</th>
                                        <th rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th rowspan="2">Name Of the Address Person Interested</th>
                                       
                                        <th colspan="4">Boundaries of the area to be acquired</th>
                                    </tr>
                                      <tr>
                                         <th style="width:-55px;"></th>
                                        <th>East</th>
                                        <th>West</th>
                                        <th>North</th>
                                        <th>South</th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                         <%-- ROW_NUMBER()over(order by [RSR_SurveyNo])SNO,[RSR_SurveyNo],[RSR_TotalExtent],[RSR_SubDivision],[RSR_SubDivisionExtent],[ClasificationLand]  
   ,B.[Description],[KhataNo],[AadharNo],[NameOfPattadhar],[Father_HusbandName],[PattadharExtent],[ExtentSelection],[AreaUnderRequisition]  
   ,[East],[West],[North],[South],[Mobile_Number]  --%>
                                <%--<td>
                               <asp:Label ID="lblsno" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>--%>
                               <td>
                               <asp:Label ID="lblsno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td>
                                   <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td>
                                   <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td>
                                   <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                           
                                <td>
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td>
                                   <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td>
                                  <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>
                                <td>
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                              
                         

                        </ItemTemplate>
                      </asp:TemplateField>
                                        </Columns>
                    </asp:GridView>
                                     <%--table End--%>
                                             
                                            <%--      </table>--%>
                                  <table style="width:100%;line-height:50px">
                              <tr>
                                 <th style="width:50px"><center>4</center></th>
                                <th class="auto-style8">  Area of the agricultural and irrigated multi-cropped land</th>
                                <th style="width:300px"> <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label></th>
                            </tr>
                               </table>
                                    <table style="width:100%;line-height:50px">
                              <tr>
                                 <th style="width:50px"><center>5</center></th>
                                <th class="auto-style8">  Reasons for inclusion of agricultural and irrigated multi-cropped land</th>
                                <th style="width:300px"> <asp:Label ID="lblReason" runat="server" Text=""></asp:Label></th>
                            </tr>
                                            </table>
                                     <%-- <table style="width:100%;line-height:25px">--%>
                                <%--table second code--%>
                                     <asp:GridView ID="showgrid" runat="server" Height="250px" AutoGenerateColumns="false">
                                       
                                      
                        <%--<Columns>--%>
                                        <Columns>
                                            <asp:TemplateField>
                        <HeaderTemplate>
                            <table id="tblAG" border="1px"  width="1200px">
                                <thead >
                                    <tr>
                                         <th style="width:2px;"></th>
                                        <th style="width:200px; text-align:center" rowspan="2">S.No</th>
                                        <th style="width:200px; text-align:center" colspan="2">Details of Trees,Structures </th>
                                        
                                    </tr>
                                    <tr>
                                         <th style="width:-55px;text-align:center""></th>
                                       <th style="width:100px; text-align:center">Structure&nbsp;Type</th>
                                        <th style="width:100px; text-align:center">Structure&nbsp;Count</th>
                                    </tr>
                                </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                         <%-- ROW_NUMBER()over(order by [RSR_SurveyNo])SNO,[RSR_SurveyNo],[RSR_TotalExtent],[RSR_SubDivision],[RSR_SubDivisionExtent],[ClasificationLand]  
   ,B.[Description],[KhataNo],[AadharNo],[NameOfPattadhar],[Father_HusbandName],[PattadharExtent],[ExtentSelection],[AreaUnderRequisition]  
   ,[East],[West],[North],[South],[Mobile_Number]  --%>
                                <%--<td>
                               <asp:Label ID="lblsno" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>--%>
                               <td style="text-align:center">
                               <asp:Label ID="lblSno2" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                </td>
                                <td style="text-align:left">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="text-align:right">
                                   <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>
                               
                              
                         

                        </ItemTemplate>
                      </asp:TemplateField>
                                        </Columns>
                    </asp:GridView>
                                     <%--table End--%>
                                           <%--   </table>--%>
                                        <table style="width:100%;line-height:35px">
                              <tr>
                                 <th style="width:50px"><center>6</center></th>
                                <th class="auto-style8">  Reasons for the inclusion of religious building, graveyard or tomb etc. for acquisition, if any.</th>
                                <th style="width:300px"> <asp:Label ID="lblReason2" runat="server" Text=""></asp:Label></th>
                            </tr>
                        </table>
                                                 
                            </center>
                                    <br />

                                    <p style="text-align: right; margin-left: 75%; margin-right: 5px">

                                        <br />
                                        <strong style="color: black; font-weight: bold">Requiring body</strong>
                                    </p>
                                </div>
                                <div>
                                </div>

                            </div>

                        </div>
                    </div>
                </ContentTemplate>
                <%--<Triggers>
                    <asp:PostBackTrigger ControlID="gvshow" />
                </Triggers>--%>
            </asp:UpdatePanel>

            <%-- </asp:Panel>--%>

            <br />
            <br />

        </div>
    </form>
</body>
</html>
