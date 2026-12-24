<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormVIFinaldynamic18ACTConsent.aspx.cs" Inherits="APRR.Views.FormVIFinaldynamic18ACTConsent" %>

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
       tbody> tr:last-child {
           background-color: #074a86 !important; 
           color: white; 
           font-weight: bold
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
<body >
    <form id="form1" runat="server">
      
        <%-- new code starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border" style="min-height: 1440px !important;">
                    <div id="divPrints" style="width: 100% !important;display: flex !important;float:none !important;">
                        
                      
                       
                         <br />
                         <br />
                        <br />
                        <div class="container" runat="server">
                            <div class="row">
                                <div style="width: 95%;display: block; margin: 0 auto;">
                                <div style="width: 10%; float: left;">
                                      <asp:Image ID="Image1" runat="server" ImageUrl="../assets/assets/images/logo-l.png" Height="130px" Width="130px" />
                                   
                                </div>
                                <div style="width: 80%; float: left;">
                                    <div class="mb-2">
                                    <h5 style="text-align: center; font-size: 20px;">
                                        GOVERNMENT OF ANDHRA PRADESH,<br />
                                        <asp:Label ID="lblprojectname" runat="server"></asp:Label> <br />
                                        COLLECTOR & DISTRICT MAGISTRATE<br />
                                         <asp:Label ID="lbldistrict" runat="server"></asp:Label> DISTRICT
                                    </h5>
                                    
                                </div>                              
                                </div>
                                <div style="width: 10%; float: left;">
                                    <asp:Image ID="imgqr" runat="server" Height="130px" Width="130px" />
                                </div>
                            </div>
                            </div>
                            
                            <br />
                            <br />
                        </div> 
                        <br />                                         
                        <div style="margin-top: 100px;margin-bottom: 50px;">                         
                            <p style="font-size: 20px; font-family: Poppins; font-weight: normal;margin-top: 40px;">
                                <span style="float: left;">FORM C ID :<b><asp:Label ID="lblpnid" runat="server">------------------</asp:Label></b></span>                             
                                <span style="float:right">Dt.<b><asp:Label ID="lblDate" runat="server">--------------</asp:Label></b></span>
                            </p>                                
                        </div>
                        <br />
                        <br />
                        <div>
                            <h5 style="text-align: center; font-size: 20px; margin-top: 20px;">
                                    <b>FORM- C</b> <br />
                                 
                                    <b><u>Public Notice by way of Notification</u></b><br />
                                <i>(See rule 6/12)</i>
                                </h5>
                        </div>
                        <div>
                            <br />
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                                Whereas it appears to the District Collector / Special Collector <asp:Label ID="lblprojectnamehead" runat="server"></asp:Label> that a total of  
                                 <strong>
                                     <asp:Label ID="lblAcquire" runat="server">_____</asp:Label>
                                 </strong> acres of land is required for the public purpose, namely, <strong>
                                     <asp:Label ID="lblpurpose" runat="server">_____</asp:Label>
                                 </strong> in <asp:Label ID="lblvillage" runat="server"></asp:Label> Village <asp:Label ID="lblmandal" runat="server"></asp:Label> Mandal <asp:Label ID="lbldistrict1" runat="server"></asp:Label> District.
                            </p>

                        </div>
                        <div>
                           
                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                A plan of the land may be inspected in the office of the District Collector/Special Collector on any working day during the working hours.
                                The District Collector/Special Collector is pleased to authorised the Spl. Deputy Collector and his staff to enter upon and survey land, take levels of any land, dig or bore into the Sub-soil & do all other acts required for the proper execution of their work.

                            </p>
                             <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                No person shall make any transaction or cause any transaction of land i.e., sale/purchase, etc or create any encumbrances on such land from the date of publication of this notification without prior approval of the District Collector.
                            </p>
                              <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                Objections to the acquisition if any, and claims from all the persons interested/affected for settlement by negotiation of the Compensation, may be filed by the person interested in the land within 15 (Fifteen days) from the date of publication of this notification. 


                            </p>
                           <p style="text-align: center; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <label>** <b>Schedules Attached Below</b>** </label> 
                           </p>
                           
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                          
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                         
                         
                            <br />

                        </div>
                         
                    
                 
             
            
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                       
                        </div>
                    
             <div class="container">
                    
                <div class="row">
                   
                       <p><span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal">Place : <b><asp:Label ID="lblPlace" runat="server">------------------</asp:Label></b></span>                        </p>
                   
                         <p> <span style="float: right;font-size: 20px; font-family: Poppins; font-weight: normal; margin-right:60px;"><b>District Collector</b><asp:Label ID="lbldistcol" runat="server"></asp:Label></span></p>
                    
                    
                </div>
                    <br />
                <div class="row">
                        <p>
                            <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal">Date : <b><asp:Label ID="lblcdate" runat="server"></asp:Label></b></span>         </p>                
                          <p>   <span style="float: right;font-size: 20px; font-family: Poppins; font-weight: normal">District :  <b><asp:Label ID="lblDistrictName" runat="server">------------------</asp:Label></b></span>
                        </p>
                </div>
                <br />
                    <div style="clear: both !important;"></div>
                  
                  
                    <br />
                <div class="row">
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Tahsildar(s) <asp:Label ID="lblmandal1cons" runat="server"></asp:Label>.
                    </p>
                </div>
                    <div style="clear: both !important;"></div>
                    <br />
                <div class="row">
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Sub Registrar(s), <asp:Label ID="lblmandal2cons" runat="server"></asp:Label>.
                    </p>
                </div>
                     <div style="clear: both !important;"></div>
                    <br />
                <div class="row">
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Gram Panchayat(s), <asp:Label ID="lblvillage1cons" runat="server"></asp:Label>. 
                    </p>
                </div>
          </div>
                        </div>
                    
                    </div>
            </div>
     
        <div style="clear: both"></div>
    <div class="container">
        <br />
        <br />
      
        <br />
           <div class="mb-2 text-center">
                        
                       <h4 style="text-align: center; font-size: 20px;display: inline-block;margin: 0 auto;"> <b>SCHEDULE</b></h4>  
                                                      
                    </div>
         <div id="divagri" runat="server" visible="false">
        <div style="background-color: White; font-family: Poppins !important;">
              <div class="col-md-12">
                    <div class="mb-2 text-center">
                        
                     
                     
                       
                        <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;margin: 0 auto;">Agriculture Lands</h5>                                
                                             
                    </div>
                </div>
            <p>
                    <span style="float: left;margin-right: 20px;">
                        <label><b>Mandal:</b></label>
                        <asp:Label ID="lblmandalag" runat="server"></asp:Label>
                    </span>
                    <span style="float: right;">
                        <label><b>Village:</b></label>
                        <asp:Label ID="lblvillageag" runat="server"></asp:Label>
                    </span>
                </p>
              
                                  
                            <p style="font-size: 20px; font-family: Poppins; font-weight: normal;margin-top: 40px;">
                                <span style="float: left;">FORM C ID :<b><asp:Label ID="lblFORMCIDschedule" runat="server">------------------</asp:Label></b></span>                             
                                <span style="float:right">Dt.<b><asp:Label ID="lbldateschdule" runat="server">--------------</asp:Label></b></span>
                            </p>                                
                      
                  
          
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

                            <br />
                        </div>
                              <br />
                          </div>
                        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>
                    </ItemTemplate>
               </asp:ListView>
         
        </div>
             </div>
     
         <div id="divnonagri" runat="server" visible="false">

            <div style="background-color: White; font-family: Poppins !important;">
                <div class="container">
                    <br />
                    <br />
                      <div class="col-md-12">
                    <div class="mb-2 text-center">
                       
                        <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;">Non Agriculture</h5>                                
                    </div>
                </div>
                <p>                   
                        <span style="float: left;margin-right: 20px;">
                            <label><b>Mandal:</b></label>
                            <asp:Label ID="lblmandalnonag" runat="server"></asp:Label>
                        </span>
                            <span style="float: right;">
                                <label><b>Village:</b></label>
                                    <asp:Label ID="lblvillagenonag" runat="server"></asp:Label>
                        </span>
                    </p>
                      <p style="font-size: 20px; font-family: Poppins; font-weight: normal;margin-top: 40px;">
                                <span style="float: left;">FORM C ID :<b><asp:Label ID="lblFORMCIDschedulenonagri" runat="server">------------------</asp:Label></b></span>                             
                                <span style="float:right">Dt.<b><asp:Label ID="lbldateschdulenonagri" runat="server">--------------</asp:Label></b></span>
                            </p>      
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
                                            <th style="background-color:#074a86 !important; color: white; font-weight: bold !important; padding: 5px;width: 20%;" rowspan="2">Name of the Person Interested</th>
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
                    <br />
                </div>
                <br />

                <div id="NAG1" runat="server" style="page-break-after: always;"></div>
                        </ItemTemplate>
                     </asp:ListView>    
                </div>
                      
            </div>
        </div>
    </div>
    
     
        <%-- new code ends --%>       
    </form>
</body>
</html>
