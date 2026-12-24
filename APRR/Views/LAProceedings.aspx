<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LAProceedings.aspx.cs" Inherits="APRR.Views.LAProceedings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

  
     <link href="../assets/css/Datepicker.css" rel="stylesheet" />


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
    <style>
        .newtable1 {
            text-align: justify;
        }
        .newtable1 tr td:first-child {
            width: 3%;
        }
        .newtable1 tr td:nth-child(2) {
            width: 70%;
        }
        .newtable1 tr td:nth-child(3) {
            width: 2%;
            font-weight: bold;
        }
        .newtable1 tr td:nth-child(4) {
            width: 25%;
        }
        .form-control {
            margin-bottom: 15px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
        }
          .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
            
        }
        /*.formmainheading {
            background: #ff6a00;
            color: #fff;
            padding: 5px;
        }*/
         .gvRow td:first-child {
            display: none;
        }

        /**/ /* ===== Scrollbar CSS ===== */
        /* Firefox */
        * {
            scrollbar-width: thin;
            scrollbar-color: green;
            scrollbar-color: #d5ac68 #f1db9d;
            /*scrollbar-width: thin;*/
            -ms-overflow-style: none;
        }

            /* Chrome, Edge, and Safari */
            *::-webkit-scrollbar {
                max-width: 100vw;
                overflow-x: scroll;
                position: relative;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }


            *::-webkit-scrollbar-track {
                background: #ffffff;
            }

            *::-webkit-scrollbar-thumb {
                background-color: #808080;
                border-radius: 10px;
                border: 6px solid #ffffff;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }

        .outer-wrapper {
            overflow-x: auto;
        }


        tr#trAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trAG:hover td label {
                color: white !important;
            }

        tr#trNonAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trNonAG:hover td label {
                color: white !important;
            }

        #ContentPlaceHolder1_gvAGData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        /*#ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

       #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }*/

        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }
        }

        #ContentPlaceHolder1_gvAGFinal th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }
    </style>
    <style>
        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }
        .table {
            margin-bottom: 0px !important;
        }

        .tabbed.round ul li.app1a,
        .tabbed.round ul li.app1a:before,
        .tabbed.round ul li.app1a:after {
            background: #ed9841 !important;
        }

        .alert-info table {
            width: 100% !important;
        }

        .table tbody,
        .table tbody tr,
        .table tbody tr td {
            background: #fff !important;
        }
        /*.table thead *,
        .table tbody *,
        .table tbody tr *,
        .table tbody tr td * {
            vertical-align: middle !important;
            padding: 5px;
        }*/

        /*.table tbody tr td {
                display: flex;
                justify-content: center;
                align-items: center;
            }*/
        #ContentPlaceHolder1_gvAGData tbody tr:last-child td {
            background-color: #2c587e !important;
            color: #fff !important;
        }

            #ContentPlaceHolder1_gvAGData tbody tr td .form-control,
            #ContentPlaceHolder1_gvAGData tbody tr:last-child td .form-control {
                margin-bottom: 0px !important;
            }

        .modal {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
            z-index: 99;
            opacity: 0.8;
            filter: alpha(opacity=80);
            -moz-opacity: 0.8;
            min-height: 100%;
            width: 100%;
        }

        .loading {
            font-family: Arial;
            font-size: 10pt;
            border: 5px solid #67CFF5;
            width: 200px;
            height: 100px;
            display: none;
            position: fixed;
            background-color: White;
            z-index: 999;
        }

        .placeholder{
            background-color: White !important;
        }
        .select-all
        {
            height:-1px !important;
        }

        .cnew {
            width: 1120px !important;
        }
    </style>  

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
      <asp:HiddenField ID="hdndistid" runat="server" />
      <section class="contact-box">
          <div class="container-fluid">
              <div class="card-style1">
                  <div class="container cnew">
                  <div class="row">

                        <div class="clearfix">

                            <div class="col-md-16">
                                <div class="mb-2">
                                    <h5 class="formmainheading">Proceedings of the Special Deputy Collector (L.A)</h5>
                                </div>
                            </div>
                        </div>

                    </div>

                  <asp:UpdatePanel ID="up1" runat="server">
                      <ContentTemplate>
                          <div class="row">
                 
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                          
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                        
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>PN ID<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                            
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                           
                        </asp:DropDownList>
                    </div>
             
                </div>
                          <div class="row">
                              <div class="col-sm-3">
                        <label>Award No <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlawardno" runat="server" CssClass="form-control" >
                          
                        </asp:DropDownList>
                    </div>
                          
                     <div class="col-sm-3">
                        <label>Rc. No <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcno" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcdate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                    </div>
              </div>
                          <div class="row">
                              <div class="col-sm-12">
                                   <label><b>Subject</b> <span style="color: red">*</span>:</label>
                                  <asp:TextBox ID="txtsub" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine"   ></asp:TextBox>
                              </div>
                          
                              <div class="col-sm-12">
                                   <label><b>Reference</b> <span style="color: red">*</span>:</label>
                                  <asp:TextBox ID="txtref" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine"  ></asp:TextBox>
                              </div>
                          
                              <div class="col-sm-12">
                                   <label><b>Order</b> <span style="color: red">*</span>:</label>
                                  <asp:TextBox ID="txtorder" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine"   ></asp:TextBox>
                              </div>
                          </div>
                          <div class="mt-2"></div>
                          <h5 class="formmainheading">Preliminary Notification U/s 11(1) of the RFCTLAR&R Act 2013</h5>
                          <div class="row">
                              <div class="col-sm-12">
                                  <div class="table-responsive">
                                  <asp:GridView ID="gvAgri1" runat="server" 
                AutoGenerateColumns="false"  CssClass="gvHeader gvRow table table-bordered"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>
                            <thead>
                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Mandal</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Village</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Survey No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px" colspan="4">Boundaries of the area to be accquired</th>
                                </tr>
                                <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="text-align: center; font-size: 12px; font-family: Poppins;">
                                <%# Container.DataItemIndex+1 %>
                            </td>
                            <td style="width: 10%; font-size: 12px; font-family: Poppins; word-wrap:break-word">

                                <asp:Label ID="lblMandalName" runat="server" Width="100px" Text='<%#Eval("MandalName")%>' ></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 12px; font-family: Poppins; word-wrap:break-word">
                                <asp:Label ID="lblVillageName" runat="server" Width="100px" Text='<%#Eval("VillageName")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                            </td>
                            <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                            </td>
                            <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("West")%>'></asp:Label>
                            </td>

                            <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("North")%>'></asp:Label>
                            </td>
                            <td style="width: 14%; font-size: 12px; font-family: Poppins;">
                                <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("South")%>'></asp:Label>
                            </td>



                        </ItemTemplate>
                       
                    </asp:TemplateField>
                </Columns>

             
            </asp:GridView>
                                      </div>
                              </div>                              
                          </div>
                          <div class="mt-4"></div>
                          <h5 class="formmainheading">Declaration</h5>
                          <div class="row">                              
                              <div class="col-sm-12">
                                  <div class="table-responsive">
                                  <asp:GridView ID="grdDD" runat="server"
                    AutoGenerateColumns="false" CssClass="gvHeader gvRow table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%" rowspan="2">Survey No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Total Extent A.Cs</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent Under Acquisition A.Cs</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of the Address Interested</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 30%" colspan="4">Boundaries of the area to be accquired</th>
                                    </tr>
                                    <tr style="vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 12px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SurveyNo")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_TotalExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>
                                  </div>
                              </div>                              
                          </div>         
                                <div class="mt-2"></div>           
                          <h5 class="formmainheading">Preliminary Valuation</h5>                          
                          <div class="row">
                     <div class="col-sm-3">
                        <label>Date of LAO Inspection <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtdateoflao" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date of Joint Collector Inspection <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtdateofjcInspection" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                    </div>
              </div>
                          <div class="row">
                              <div class="col-sm-12">
                                   <label>Description <span style="color: red">*</span>:</label>
                                  <asp:TextBox ID="txtDescription" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                              </div>
                          </div>
                          <div class="row">
                                <div class="col-sm-12">
                                   <label>Basis of calculation:</label>
                                
                              </div>
                          </div>
                          <div class="row">
                              <div class="col-sm-12">
                                  <div class="table-responsive">
                                  <asp:GridView ID="Grdcalc" runat="server" 
                    AutoGenerateColumns="false" CssClass="gvRow gvHeader table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;" ShowFooter="true">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                          <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" >Sl.No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;" >R.S No</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" >Type of land</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent in Acres</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold;" rowspan="2">Reg.Date (pn- 3 Years)</th>
                                          <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Doc.No/Year</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Doc.Type (Sale/agreement)</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale Extent in Acres</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale Value</th>
                                         <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale value per Acre</th>
                                    </tr>
                                 
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 12px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblrsno" runat="server" Text='<%#Eval("SurveyNo_WebLand") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                   <asp:Label ID="lblLandType" runat="server" Text='<%#Eval("LandType") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblExtentAccres" runat="server" Text='<%#Eval("ExtentAccres") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblRegdate" runat="server" Text='<%#Eval("RegDate") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblDocNo_Year" runat="server" Text='<%#Eval("DocNo_Year") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblDOC_Type" runat="server" Text='<%#Eval("DOC_Type") %>'></asp:Label>
                                </td>

                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%#Eval("Sale_Extent_Accres") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                     <asp:Label ID="lblSale_Value" runat="server" Text='<%#Eval("Sale_Value") %>'></asp:Label>
                                </td>
                                   <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                     <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%#Eval("Sale_Value_Per_Acre") %>'></asp:Label>
                                </td>
                                

                            </ItemTemplate>
                            <FooterTemplate>
                             <footer>
                                     <td></td>
                                    <td></td>
                                    <td>Total</td>
                                   <td><asp:Label ID="lbltotalext" runat="server"></asp:Label></td>
                             </footer>
                              
                             
                       </FooterTemplate>
                        </asp:TemplateField>
               
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>
                                  </div>
                              </div>
                          </div>
                          <div class="mt-2"></div>
                              <div class="row">
                                <div class="col-sm-12">
                                   <label>One-half of the total number of sale deeds or the agreements to sell in which the highest sale price
has been mentioned shall be taken into account</label>
                                
                              </div>
                          </div>
                          <div class="row">
                              <div class="col-sm-12">
                                  <asp:GridView ID="GrdVal" runat="server" 
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                          <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" >Sl.No</th>
                                      
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" >Type of land</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Extent in Acres</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold;" rowspan="2">Reg.Date (pn- 3 Years)</th>
                                          <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Doc.No/Year</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Doc.Type (Sale/agreement)</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale Extent in Acres</th>
                                           <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale Value</th>
                                         <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Sale value per Acre</th>
                                    </tr>
                                 
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="text-align: center; font-size: 12px; font-family: Poppins;">
                                    <%# Container.DataItemIndex+1 %>
                                </td>
                               
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                   <asp:Label ID="lblLandType" runat="server" Text='<%#Eval("LandType") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblExtentAccres" runat="server" Text='<%#Eval("ExtentAccres") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblRegdate" runat="server" Text='<%#Eval("RegDate") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblDocNo_Year" runat="server" Text='<%#Eval("DocNo_Year") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblDOC_Type" runat="server" Text='<%#Eval("DOC_Type") %>'></asp:Label>
                                </td>

                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                  <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%#Eval("Sale_Extent_Accres") %>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                     <asp:Label ID="lblSale_Value" runat="server" Text='<%#Eval("Sale_Value") %>'></asp:Label>
                                </td>
                                   <td style="font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                     <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%#Eval("Sale_Value_Per_Acre") %>'></asp:Label>
                                </td>


                            </ItemTemplate>
                        </asp:TemplateField>
                   
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>
                              </div>
                          </div>
                          <div class="mt-4"></div>
                          <div class="row">
                                <div class="col-sm-12">
                                    <table class="newtable1">
                                        <tr>
                                            <td>1.</td>
                                            <td>Average = Sum of Sale value per Acre/No of Transactions</td>
                                            <td>&nbsp;:</td>
                                            <td><asp:Label ID="lblsalevalue" runat="server"><b>938881.90</b></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td>2.</td>
                                            <td>Market Value specified in the indian stamp act 1899 for the registration of sale deeds/sale agreements in the area where the land is situated for Survey No __(in
Rs.)</td>
                                            <td>&nbsp;:</td>
                                            <td><asp:Label ID="lblmv" runat="server"><b>70000.00</b></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td>3.</td>
                                            <td>Consented amount of compensation as agreed upon under sub-section (2) of section 2 in case of
acquisition of lands for private companies or for public private partnership projects</td>
                                            <td>&nbsp;:</td>
                                            <td><asp:Label ID="lblconsent" runat="server"><b>0.00</b></asp:Label></td>
                                        </tr>
                                        <tr>
                                            <td>4.</td>
                                            <td>FINAL MARKET VALUE</td>
                                            <td>&nbsp;:</td>
                                            <td><asp:Label ID="lblfinal" runat="server"><b>906587.25</b></asp:Label></td>
                                        </tr>
                                    </table>
                                    </div>
                          </div>
                          <div class="mt-2"></div>
                           <h5 class="formmainheading">APPORTIONMENT</h5>
                           
<div class="row">
                     <div class="col-sm-3">
                        <label>Sy.No <span style="color: red">*</span>:</label>
                    <asp:DropDownList ID="ddlsyno" runat="server" CssClass="form-control" >
                          
                        </asp:DropDownList>
                    </div>
                    
              </div>
                          <div class="row">
                              <div class="col-sm-3">
                                  <label>R.S.No</label>   
                                  <asp:DropDownList ID="ddlrsno" runat="server" CssClass="form-control"><asp:ListItem>Select</asp:ListItem></asp:DropDownList>
                              </div>
                              <div class="col-sm-3">
                                  <label>Extent</label>
                                  <asp:DropDownList ID="ddlextent" runat="server"  CssClass="form-control"><asp:ListItem>Select</asp:ListItem></asp:DropDownList>
                              </div>
                              <div class="col-sm-3">
                                  <label>For</label>
                                  <asp:DropDownList ID="ddlfor" runat="server"  CssClass="form-control"><asp:ListItem>Select</asp:ListItem></asp:DropDownList>
                              </div>
                              
                              </div>
                          <div class="row">
                              <div class="col-sm-12">
                                  <label class="mt-2"></label>
                                  <asp:TextBox ID="txtfor" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                              </div>
                              
                          </div>
                             
                      </ContentTemplate>
                  </asp:UpdatePanel>
                 </div>
              </div>
          </div>
      </section>
</asp:Content>