<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormFDoc.aspx.cs" Inherits="APRR.Views.FormFDoc" %>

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

        /*tbody > tr:last-child {
            background-color: #074a86 !important;
            color: white;
            font-weight: bold;
        }*/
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
          table thead tr th,
        table thead th,
        table th,
        table tbody tr td,
        table tbody td,
        table td {
            font-size: 12px !important;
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
                                    <b>FORM-F</b> <br />
                                 
                                    <b><u> Notification by the District Collector</u></b><br />
                                      <b>(See rule 7 (c))</b><br />
                                </h5>
                        </div>
                                                                  
                        
                        <br />
                        <br />
       
                    
                            
                        <div>

                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal">
                       &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Where a notification was issued vide letter No <b><asp:Label ID="lblLetterNo" runat="server"></asp:Label></b> dated <b> <asp:Label ID="lblDate1" runat="server"></asp:Label></b> and published in the  <b><asp:Label ID="lblPublished" runat="server"></asp:Label></b> for acquisition of the land for the project for the public purpose.
                                   </p>

                        </div>
                         <br />
                        <div>
                            <%--&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal;">
                               In response to the said notification, the following affected Persons (land owners and others) have come forward to settle their claims through negotiation. The details of the willing affected persons are as follows.

                            </p>
                           
                            
                        
                     
                        
                        </div>
                     
                        <br />
                        <br />
                         <b style="text-align: left; font-size: 17px;">(i) Land Owners
                        </b>
                      <br />
            <br />
          <p style="text-align: center; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <label>** <b>Schedules Attached Below</b>** </label> 
                           </p>
                        <br />
                         <b style="text-align: left; font-size: 17px;">(ii) Other than the land Owners
                        </b>
                        <br />
                          <br />
                        <p style="text-align: center; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <label>** <b>Schedules Attached Below</b>** </label> 
                           </p>
                          
                        <br />
                        
                        <div>
                          
                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal;">
                               It is hereby notified for calling claims and objections in any, to be filed before the District Collector/Collector within the seven days of publication of this notification.
                            </p>
                          
                        </div>
            <br />
                            <br />
                            <br />
                             <br />
                        <div style="float:right !important" >
                            
                          
                               <table>
                                   <tr>
                                       <td >
                                            <p style="text-align: left; font-weight: bold; font-size: 18px; font-family: Poppins;">
                             Signature of District Collector/collector</p>
                                       </td>
                                   </tr>
                                   <tr>
                                      
                                      <td><p style="text-align: left;font-weight: bold; font-size: 18px; font-family: Poppins;">
                                           Date:<asp:Label ID="lblSignDate" runat="server"></asp:Label> 
                                          </p> </td>
                                      
                                   </tr>
                               </table>
                      
                      
                   
                        </div>
            

                    </div>
            </div>
        </div>
            <div style="clear: both"></div>
          <div class="mb-2 text-left">
                           <br />
        <br />
      
        <br />
                       <h4 style="text-align: left; font-size: 20px;display: inline-block;margin: 0 auto;"> <b>Land Owners:</b></h4>  
                                                      
                    </div>  
      
        <br />   
                      <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                           <asp:GridView ID="gvAgri5rec" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>
                                            <thead>
                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 17px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Name and address of the Land Owner</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Survey No.</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Extent</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Remarks</th>

                                                </tr>

                                            </thead>
                                        </HeaderTemplate>
                            <ItemTemplate>

                                            <td style="width: 1%; text-align: center; font-size: 20px; font-family: Poppins;">
                                              <asp:Label ID="Label1" runat="server" Width="90px" Text='<%#Eval("SNO")%>'></asp:Label>
                                            </td>
                                            <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 20px; font-family: Poppins;">
                                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 20px; font-family: Poppins;">
                                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                            </td>
                                            <td style="width: 30%; font-size: 20px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Width="150px"><%#Eval("Acceptance_remarks")%></asp:Label>
                                            </td>
                                        </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>  
                            </div>
                        <div id="divagrihead" runat="server" visible="false">
     
          
         <asp:ListView ID="lstargri" runat="server">
            <ItemTemplate>
        <div id="AG1div" runat="server">
            <div id="divAG1" runat="server">
    <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
           <br />
                            <br />
           <br />
                            <br />
                <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>
                                            <thead>
                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 17px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Name and address of the Land Owner</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Survey No.</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Extent</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Remarks</th>

                                                </tr>

                                            </thead>
                                        </HeaderTemplate>
                            <ItemTemplate>

                                            <td style="width: 10%; text-align: center; font-size: 20px; font-family: Poppins;">
                                                   <asp:Label ID="Label1" runat="server" Width="90px" Text='<%#Eval("SNO")%>'></asp:Label>
                                                
                                               
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text=""></asp:Label>
                                            </td>
                                        </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>

           </div> 
            </div>

        </div>
         <%--   <br />

        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>--%>
                </ItemTemplate>
             </asp:ListView>
            </div>

     <br />
          
        <div id="divinterst" runat="server" class="container-fluid" >
       <div class="mb-2 text-left">
                         <br />
            <br />
           <br />
                       <h4 style="text-align: left; font-size: 20px;display: inline-block;margin: 0 auto;"> <b>Other than the land Owners:</b></h4>  
                                                      
                    </div>   
             <br />
      
           
    <div style="background-color: White; font-family: Poppins !important;">
        <table class="table table-bordered">
            <thead class="gvHeader">
                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 17px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Name and Address of the Person</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Survey No.</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Extent</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Nature of interest</th>

                                                </tr>
            </thead>
            <tbody>
                <tr>
                    <td colspan="5"><div style="text-align:center"><b>--Nill--</b> </div>  </td>
                </tr>
            </tbody>
        </table>
                

           </div> 
            <br />
      
      
            </div>
                       
         
        <br />
        
        <%-- first page starts --%>
        
        <%-- first page ends --%>
    </form>
</body>
</html>
