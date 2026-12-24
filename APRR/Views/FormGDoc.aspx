<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormGDoc.aspx.cs" Inherits="APRR.Views.FormGDoc" %>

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
      .tbl> tbody> tr:last-child {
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
<body>
    <form id="form1" runat="server">
        <%-- new code starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border" style="min-height: 1440px !important;">
                <div id="divPrints" style="width: 100% !important; display: flex !important; float: none !important;">
                    <div class="container" runat="server">

                        <div style="width: 80%; display: block; margin: 0 auto;">
                            <div style="width: 10%; float: left;">
                                <img src="../assets/assets/images/logo-l.png" style="width: 100%;" />
                            </div>
                            <div style="width: 80%; float: left;">
                                <div class="mb-2">
                                    <h5 style="text-align: center; font-size: 20px;">GOVERNMENT OF ANDHRA PRADESH,<br />
                                        <asp:Label ID="lblprojectname" runat="server"></asp:Label>
                                        <br />
                                        COLLECTOR & DISTRICT MAGISTRATE<br />
                                        <asp:Label ID="lbldistrict" runat="server"></asp:Label>
                                        DISTRICT
                                    </h5>

                                </div>
                            </div>
                            <div style="width: 10%; float: left;">
                                <asp:Image ID="imgqr" runat="server" Height="100px" Width="100px" />
                            </div>
                        </div>
                        <br />
                        <br />
                    </div>

                    <br />
                    <br />
                    <div>
                        <h5 style="text-align: center; font-size: 20px; margin-top: 20px;">
                            <b>FORM -G-I</b>
                            <br />
                            <b>(See Rule 9)</b><br />
                            <b><u>Agreement</u></b><br />
                            <i>(with land owners)</i><br />
                            <i>(Under section 23 A and 31 A)</i><br />
                        </h5>
                    </div>
                    <div>
                        <br />
                        <div>

                             <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               An agreement made this between <asp:Label ID="lblday" runat="server"></asp:Label> &nbsp;day of  <asp:Label ID="lblmonth" runat="server"></asp:Label>&nbsp; <asp:Label ID="lblyear" runat="server"></asp:Label> between <asp:Label ID="lblownername" runat="server"></asp:Label>  hereinafter called the "Owner" (Which expression shall unless repugnant to the context or meaning there of include his heirs, executors and administrators) and the Requisitioning Agency represented by  <asp:Label ID="lblagency" runat="server"></asp:Label>  hereinafter called the "Requisitioning Agency" on the other part and recommended by Negotiation Committee.

                            </p>

                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                AND WHEREAS the night, title and interest of the owner/ owners in the following land/ lands hereinafter called the said land / lands is / are as specified below:
                            </p>



                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>

                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                        </div>
                        <div>
                            <table>
              
                <tr>
                    <td >
                      
                        <label><b>District:</b></label>
                      
                 
                    </td>
                    <td style="width:30%">
                         <label> <asp:Label ID="lbldistrictag" runat="server"></asp:Label></label>
                    </td>
                    <td></td>
                    <td>
                      
                        <label><b>Mandal:</b></label>
                      
                 
                    </td>
                    <td style="width:30%">
                        <label>  <asp:Label ID="lblmandalag" runat="server"></asp:Label></label>
                    </td>
                         <td></td>
                    <td>
                      
                        <label><b>Village:</b></label>
                      
                 
                    
                    </td>
                     <td style="width:30%">
                             <label>  <asp:Label ID="lblvillageag" runat="server"></asp:Label></label>
                        </td>
               
              
                 
                  
             
                
                </tr>
            </table>
                        </div>

                        <div>
                           <asp:GridView ID="gvAgri5rec" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>

                                            <thead>

                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 3%;">S.No</th>                                   
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 10%;" >Survey No/ Sub Division	Extent in Acres</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 5%;" >Patta/ Document No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 7%;">Enjoyment Type</th>
                                                 
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">East</th>
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">West</th>
                                                       <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">North</th>
                                                   <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">South</th>
           

                                                </tr>
                                                
                              
                                            </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                        
                                            <td style="width: 3%; text-align: center; font-size: 12px; font-family: Poppins;">
                                                 <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                            </td>
                          
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>/ <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <%--<asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>--%>
                                            </td>
                                            <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                               
                                            </td>
                                     
                                          
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                            </td>
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                            </td>
                                              <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                            </td>
                                            
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                            </td>
                                            
                                        </ItemTemplate>
                                      
                                        
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                      
                                    </asp:TemplateField>
                             
                                </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>  
                            </div>



                        <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                    </div>

                </div>
                <br />
                <br />
            </div>
        </div>
    
        <div style="clear: both"></div>
        <br />
  
         <div id="divagri" runat="server" visible="false" >
        <div style="background-color: White; font-family: Poppins !important;">
              
            
           
                  
            <br />
            <div style="clear: both"></div>              
                <asp:ListView ID="lstargri" runat="server">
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

                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 3%;">S.No</th>                                   
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 10%;" >Survey No/ Sub Division	Extent in Acres</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 5%;" >Patta/ Document No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 7%;">Enjoyment Type</th>
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">North</th>
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">East</th>
                                                    <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">West</th>
                                                   <th style="background-color: #074a86 !important; color: white; text-align: center; width: 10%;">South</th>
           

                                                </tr>
                                                
                              
                                            </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                        
                                            <td style="width: 3%; text-align: center; font-size: 12px; font-family: Poppins;">
                                                 <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                            </td>
                          
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>/ <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <%--<asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>--%>
                                            </td>
                                            <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                               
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
        <br />
         <div class="container-fluid total-border" style="min-height: 1340px !important;">
          <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               Persons being the absolute owner/owners of the property or having an interest therein capable of leading ownership ultimately hereinafter mentioned and hereby conveyed in the following shares, that is to say:
                            </p>

                        </div>
         <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               (1)  ...................................... S/o ................................  Share ................................
                            </p>
                   <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               (2)  ...................................... S/o ................................  Share ................................
                            </p>
                   <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               (3)  ...................................... S/o ................................  Share ................................
                            </p>

                        </div>
        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                               AND WHEREAS the said land/ lands have been notified under Sec 11 of the Right to Fair Compensation Transparency in Land Acquisition Rehabilitation and Resettlement Act 2013, (Central Act 30 of 2013) as amended by the Right to Fair Compensation Transparency in Land Acquisition Rehabilitation and Resettlement (Andhra Pradesh Amendment) Act, 2018 (Act 22 of 2018) under Notification No. <b> <asp:Label ID="lblgono" runat="server"></asp:Label></b> Dated <b><asp:Label ID="lblpubdate" runat="server"></asp:Label></b> , Published in the newspaper on <b> <asp:Label ID="lblpubnews" runat="server"></asp:Label></b>  under of the said Act and whereas the persons affected have given their willingness in writing.


                                                     </p>

                        </div>
        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                      AND WHEREAS the owner and the Requisitioning Agency agreed for payment of compensation at  <b>Rs. <asp:Label ID="lblagreedamt" runat="server"></asp:Label></b> as a <b>Rs. <asp:Label ID="lbltotalamtext" runat="server"></asp:Label></b>  Lump-sum deal for an extent covering Acrs<b> <asp:Label ID="lblextent" runat="server"></asp:Label></b> in <b><asp:Label ID="lblvillage" runat="server"></asp:Label></b> (vig) <b> <asp:Label ID="lblmandal" runat="server"></asp:Label></b> (Mandal)  <b><asp:Label ID="lbldistrict1" runat="server"></asp:Label></b> (District). The Lump sum deal represents the Market value of the land including structural value and tree value, solatium etc and Rehabilitation & Resettlement as per Schedule under these Rules and also apportion the same among themselves as herein after provided.


                                  </p>

                        </div>
        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                      AND WHEREAS the owner have no intention to raise any dispute with regard to the contents and manner of this Agreement and the owner have no intention of making a reference to any court or authority, as far as the compensation, contents and manner of this Agreement are concerned.
                                         </p>

                        </div>
          
             
              
             
                <div style="float: right;" >
                  
                    
                         <table>
                        <tr >
                            <td  >  <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal"><b>Signatures of the land owners</b></span></td>
                            <td></td>
                        </tr>
                        <tr>
                            <td>
                                    <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal"><b>1.</b></span>
                            </td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                        </tr>
                          <tr>
                            <td>
                                    <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal"><b>2.</b></span>
                            </td>
                                 <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                        </tr>
                          <tr>
                            <td>
                                    <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal"><b>3.</b></span>
                            </td>
                                 <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                             <td></td>
                        </tr>
                    </table>
                 
                    
                     
                </div>
                    <br />
               <br />
               <br />
               <br />
               <br />
               <br />
                <div >
                        <p>
                            <span style="float: left;font-size: 20px; font-family: Poppins; font-weight: normal">Signature of Requisitioning Agency</span>                        
                          
                                               </p>
                </div>
              <br />
              <br />
              <br />
                    <div >
                        <p>
                            <span style="text-align:right;font-size: 20px; font-family: Poppins; font-weight: normal">Attested by Convener of Negotiation Committee</span>                        
                          
                                               </p>
                </div>
       
        
          
      
             </div>
        
        <%-- new code ends --%>       
    </form>
</body>
</html>
