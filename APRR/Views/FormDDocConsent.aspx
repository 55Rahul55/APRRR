<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormDDocConsent.aspx.cs" Inherits="APRR.Views.FormDDocConsent" %>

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
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border" style="min-height: 1440px !important;">
                    <div id="divPrints" style="width: 100% !important;display: flex !important;float:none !important;">
                           <br />
                         <br />
                        <br />
                        <div class="container" runat="server">
                            
                            <div style="width: 90%;display: block; margin: 0 auto;">
                                <div style="width: 10%; float: left;">
                                    <asp:Image ID="Image1" runat="server" ImageUrl="../assets/assets/images/logo-l.png" Height="130px" Width="130px" />
                                </div>
                                <div style="width: 80%; float: left;">
                                    <div class="mb-2">
                                    <h5 style="text-align: center; font-size: 20px;">
                                        GOVERNMENT OF ANDHRA PRADESH,<br />
                                         SPECIAL DEPUTY  COLLECTOR<br />
                                        <asp:Label ID="lblprojectname" runat="server"></asp:Label> PROJECT <br />
                                     
                                         <asp:Label ID="lblvillagehead" runat="server"></asp:Label> VILLAGE
                                    </h5>
                                    
                                </div>                              
                                </div>
                                <div style="width: 10%; float: left;">
                                    <asp:Image ID="imgqr" runat="server" Height="130px" Width="130px" />
                                </div>
                            </div>
                            <br />
                            <br />
                        </div>
                          <br />
                        <br />
                        <div>
                            <h5 style="text-align: center; font-size: 20px; margin-top: 20px;">
                                    <b>Form-D</b> <br />
                                 
                                    <b><u>Notice calling for claims settlement through Negotiation Commitee</u></b><br />
                              
                                </h5>
                        </div>
                                                                  
                        
                        <br />
                        <br />
     
                        <div>
                            
                        <div>

                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal">
                       &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; It is hereby informed that the land specified under voluntary / consent acquisition at Survey Nos Measuring <b><asp:Label ID="lblpnextent" runat="server"></asp:Label></b> Acs  in the village of  <b><asp:Label ID="lblvillageag" runat="server"></asp:Label></b> in the Mandal of <b><asp:Label ID="lblmandalag" runat="server"></asp:Label></b> in the district of in <b><asp:Label ID="lbldist" runat="server"></asp:Label> </b> in the State of Andhra Pradesh is needed for a public purpose for <b><asp:Label ID="lblpurpose" runat="server"></asp:Label></b> <asp:Label ID="lblprojectnamebody" runat="server"></asp:Label>  in accordance with the notification under Sec 11 of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act, 2013, (Central Act 30 of 2013) as amended by the Right to Compensation and Transparency in land Acquisition, Rehabilitation and Resettlement Andhra Pradesh Amendment) Act, 2018 (Act No.22 of 2018) published at page <b> <asp:Label ID="lblGazettePageNo" runat="server"></asp:Label></b> Gazette, dated <b><asp:Label ID="lblgodate" runat="server"></asp:Label></b> .

                                   </p>

                        </div>
                        <div>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal;">
                                All persons interested in the land are requested to appear personally or by person authorized by them before the Negotiation Committee on by person authorized by them before the Negotiation Committee on <b><asp:Label ID="lblCommitteedate" runat="server"  ></asp:Label></b> at <b><asp:Label ID="lblcommitteeplace" runat="server"></asp:Label></b>  at <b><asp:Label ID="lbltime" runat="server"></asp:Label> </b> (time) and to state their willingness to settle their claims through the Negotiation Committee.

                            </p>
                           
                        </div>
                             <br />
                  
                        </div>
                     
                    </div>
                 <p style="text-align: center; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <label>** <b>Schedules Attached Below</b>** </label> 
                           </p>
                           <br />
                 <br />
                  <br />
                 <br />
                <section>
                        <p style="text-align: right; font-weight: bold; font-size: 18px; padding-right: 40px; font-family: Poppins;">
                            District Collector/ CONVENER NEGOTIATION COMMITTEE

                        </p>
                    </section>
            </div>
        </div>
             <div style="clear: both"></div>
        <br />
        <div class="mb-2 text-center">
                        <br />
                       <h4 style="text-align: center; font-size: 20px;"> <b>SCHEDULE</b></h4>  
                                                      
                    </div>
         <div id="divagri" runat="server" visible="false">
        <div style="background-color: White; font-family: Poppins !important;">
          
                     
                        <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />
                        <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;margin-right:5px  auto;">Agriculture Lands</h5>                                
                    </div>
                </div>                              
                  
              
            
                
                  
            <br />
            <div style="clear: both"></div>              
                <asp:ListView ID="lstagri" runat="server">
                    <ItemTemplate>
                          <div class="" style="min-height: 1280px;">
                              <br />
                              <div id="divAG1" runat="server">
                            <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                                AlternatingRowStyle-CssClass="gvAltRow">

                                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                <FooterStyle  CssClass="gvfooter"/>
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>

                                            <thead>

                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 3%;" rowspan="2">S.No</th>                                   
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 5%;" rowspan="2">Survey No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 20%;" rowspan="2">Name of the Person Interested</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 10%;" rowspan="2">Classification of Land</th>
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px;width: 40%;" colspan="4">Boundaries of the area to be accquired</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 3%;" rowspan="2" colspan="1">No. of Trees</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 7%;" rowspan="2" colspan="1">No. of Structures </th>

                                                </tr>
                                                <tr style="width: 100%;vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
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
                                            <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                            </td>
                                             <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblClasificationLand" runat="server" Text='<%#Eval("ClasificationLand")%>'></asp:Label>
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
                                                <asp:Label ID="Label1" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                            </td>
                                              <td style="width: 7%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                <asp:Label ID="Label2" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                            </td>

                                        </ItemTemplate>
                                      
                                        
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                      
                                    </asp:TemplateField>
                             
                                </Columns>
                                
                                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                            </asp:GridView>

                          
                        </div>
                            
                          </div>
                        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>
                    </ItemTemplate>
               </asp:ListView>
         
        </div>
             </div>
        <br />
         <div id="divnonagri" runat="server" visible="false">
            <div style="background-color: White; font-family: Poppins !important;">
                <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />
                        <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;">Non Agriculture</h5>                                
                    </div>
                </div>
                
                <br />
                <asp:ListView ID="lstnonagri" runat="server">
                    <ItemTemplate>
                <div class="" id="divNonAG1" runat="server">
                   <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                        AlternatingRowStyle-CssClass="gvAltRow" Width="100%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                        <Columns>
                            <asp:TemplateField>
                                <HeaderTemplate>

                                    <thead>
                                        <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 3%;" rowspan="2">S.No</th>                                
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 5%;" rowspan="2">Survey No</th>
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 20%;" rowspan="2">Name Of the Person Interested</th>
                                            <th style="background-color:#074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px;width: 50%;" colspan="4">Boundaries of the area to be acquired</th>
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 3%;" rowspan="2" colspan="1">No. of Trees</th>
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 7%;" rowspan="2" colspan="1">No. of Structures </th>
                                            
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

                                    <%--,D.MandalID,D.MandalName,E.VillageID,E.VillageName--%>

                                    <td style="width: 3%;text-align: center">
                                            <asp:Label ID="lblnonagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                    </td>
                         
                                    <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                    </td>
                                    <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblTotalExtent" runat="server"  Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                    </td>
                                    <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                    </td>
                                    <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                    </td>
                                    <td style="font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                    </td>
                                    <td style="font-size: 12px; font-family: Poppins;">
                                        <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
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
                   
                </div>
                <br />

                <div id="NAG1" runat="server" style="page-break-after: always;"></div>
                        </ItemTemplate>
                     </asp:ListView>            
            </div>
        </div>
       
        <%-- first page starts --%>
        
        <%-- first page ends --%>
    </form>
</body>
</html>
