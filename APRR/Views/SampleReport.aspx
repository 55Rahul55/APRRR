<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SampleReport.aspx.cs" Inherits="APRR.Views.SampleReport" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <%--, shrink-to-fit=no--%>
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="assets/images/favicon.png" sizes="35x35" type="image/png" />
   <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>

    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />

    <style type="text/css">
        .auto-style3 {
            text-decoration: underline;
        }

        .hide {
            display: none;
        }
    </style>
    <style type="text/css">
       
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="script1" runat="server"></asp:ScriptManager>
        <div>
            <br />

            <%--<div class="container" id="maindivs" style="margin: 20px auto; margin-left: 250px; height: 950px; margin-top: 80px; max-width: 1100px; border: 2px solid black;">--%>
            <div>

                <div id="divtoprint">

                    <div class="row" runat="server">

                        <div class="col-md-12">



                            <h5 style="text-align: center; margin-left: 60px; font-size: 25px" class="auto-style3">Appendix-I
                            </h5>
                        </div>


                    </div>
                    <br />
                    <br />

                    <div class="row" id="maindiv" style="margin: 20px auto; margin-left: 200px; width: -25px; line-height: 25px; font-weight: normal; font-family: 'Times New Roman'">
                        <center>
                                <table style="width:100%; border-bottom-style:hidden; border-bottom-color:white; background-color:white;line-height:55px" >
                            <tr>
                               
                                <th style="width:50px"><center></center></th>
                                <th style="width:300px">Name of the Project </th>
                                <th style="width:300px"> <asp:Label ID="lblProject" runat="server" Text=""></asp:Label></th>
                            </tr>
                           
                           
                      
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
                                <th style="width:300px;"> <asp:Label ID="lblVillageName" runat="server" Text=""></asp:Label></th>
                            </tr>
                              </table>  
                             <table   border="0" style="width:500px; margin-left:60px;border-top-style:hidden;">
                                <%--table code--%>
                                        
                                    <asp:GridView ID="gvshow"   runat="server" Height="100px"
                                          AutoGenerateColumns="false">
                                       
                      
                                        <Columns>

 <asp:TemplateField HeaderText="S.No">
      <ItemTemplate>
            <asp:Label ID="lblsno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>

      </ItemTemplate>

 </asp:TemplateField>

          <asp:TemplateField HeaderText="Survey No">
      <ItemTemplate>
            <asp:Label ID="lblsno" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>

      </ItemTemplate>

 </asp:TemplateField>


                                              <asp:TemplateField HeaderText="Total Extent A.Cs">
      <ItemTemplate>
            <asp:Label ID="lblsno" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>

      </ItemTemplate>

 </asp:TemplateField>


                                              <asp:TemplateField HeaderText="ExtentUnderAcquisitionA.Cs">
      <ItemTemplate>
            <asp:Label ID="lblsno" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>

      </ItemTemplate>

 </asp:TemplateField>



                                              <asp:TemplateField HeaderText="NameOftheAddressPersonInterested">
      <ItemTemplate>
            <asp:Label ID="lblsno" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>

      </ItemTemplate>

 </asp:TemplateField>

                                            
                                              <asp:TemplateField  HeaderText="Boundaries">
                                                 
                                                         <%-- <th style="width:-55px;"></th>--%>
                                                       <%--   <tr>
                                                          <th colspan="4">Boundaries of the area to be acquired</th>
                                    </tr>--%>
                                   
                                <%--    <th colspan="4">Boundaries of the area to be acquired</th>
                                             <tr>
                                     
                                        <td>East</td>
                                        <td>West</td>
                                        <td>North</td>
                                        <td>South</td>
                                    </tr>
                                                  </th>--%>
                                             
      <ItemTemplate>

          <asp:Label ID="lblsno" runat="server" Text='<%#Eval("North")%>'></asp:Label>

<%--<tr>
          <td>
 
          </td>
           <td>
   <asp:Label ID="Label1" runat="server" Text='<%#Eval("South")%>'></asp:Label>
          </td>
           <td>
                 <asp:Label ID="Label2" runat="server" Text='<%#Eval("West")%>'></asp:Label>
          
          </td>
             <td>
                 <asp:Label ID="Label3" runat="server" Text='<%#Eval("East")%>'></asp:Label>
          </td>
           
         </tr> --%>
           
             

      </ItemTemplate>

 </asp:TemplateField>

                  
                                        </Columns>
                    </asp:GridView>
                                     <%--table End--%>
                                             
                                                  </table>
                             <table style="width:100%; border-bottom-style:hidden;  border-bottom-color:white; background-color:white;line-height:55px" >
                                 
                            
                            <tr>
                               
                               <th style="width:50px"><center>4</center></th>
                                <th class="auto-style8">  Area of the agricultural and irrigated multi-cropped land</th>
                                <th style="width:300px"> <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label></th>
                            </tr>
                           
                           
                      
                            <tr>
                                  <th style="width:50px"><center>5</center></th>
                                <th class="auto-style8">  Reasons for inclusion of agricultural and irrigated multi-cropped land</th>
                                <th style="width:300px"> <asp:Label ID="lblReason" runat="server" Text=""></asp:Label></th>
                            </tr>
                            
                             
                              </table>
                                <table style="width:100%;">  
      
                <asp:GridView ID="showgrid" HeaderStyle-BackColor="#9AD6ED" HeaderStyle-ForeColor="#636363"
    runat="server" AutoGenerateColumns="false" OnDataBound="showgrid_DataBound">
    <Columns>
        <asp:BoundField DataField="SNO" HeaderText="S.No" ItemStyle-Width="150" />
        <asp:BoundField DataField="Structure_Type" HeaderText="Structure Type" ItemStyle-Width="150" />
        <asp:BoundField DataField="Structure_Count" HeaderText="Structure Count" ItemStyle-Width="150" />
        
    </Columns>
</asp:GridView>
  
           
    </table>   
                              <table style="width:100%;  border-bottom-color:white; background-color:white;line-height:55px" >
                                 
                            
                            
                            <tr>
                                  <th style="width:50px"><center>6</center></th>
                                <th class="auto-style8"> Reasons for the inclusion of religious building, graveyard or tomb etc. for acquisition, if any.</th>
                                <th style="width:300px"> <asp:Label ID="lblReason2"  runat="server" Text=""></asp:Label></th>
                            </tr>
                            
                             
                              </table>  
                                </center>
                        <br />

                        <p style="text-align: right; margin-left: 75%; margin-right: 5px">

                            <br />
                            <strong style="color: black; font-weight: bold">Requiring body</strong>
                        </p>
                    </div>
                </div>
            </div>
        </div>



        <br />
        <br />


    </form>
</body>
</html>
