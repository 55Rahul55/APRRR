<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormIXCOL.aspx.cs" Inherits="APRR.Views.FormIXCOL" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

  
     <link href="../assets/css/Datepicker.css" rel="stylesheet" />


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
    <style>
        @media(max-width:420px){
            .d-flex{
                display:block !important;
            }
           
        }
         .mb-grid .table th{
                white-space:nowrap;
            }
        .mb-pd{
            width:80%;
            text-align:center;
        }
        .mb-pd label{
            margin-left:5px;
        }
           #ContentPlaceHolder1_txtremarks {
            height: 355px;
            box-shadow: 0px 0px 10px #918c8c;
        }
           #ContentPlaceHolder1_gvMV tfoot tr{
               font-size:12px;
               font-weight:100;
           }
          .txtpros {
            /*height: 150px;*/
            height: 36px;
            width:200px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
            
        }
        .form-control {
            /*margin-bottom: 20px;*/
            margin-bottom: 0px;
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
        /*.formmainheading {
            background: #ff6a00;
            color: #fff;
            padding: 5px;
        }*/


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
        #ContentPlaceHolder1_GrdAppro textarea {
            margin: 0px !important;
        }
        table#ContentPlaceHolder1_GrdAppro {
            border-color: #a7a3a3 !important;
        }
        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }

        .tabbed.round ul li.app1a,
        .tabbed.round ul li.app1a:before,
        .tabbed.round ul li.app1a:after {
            background: #ed9841 !important;
        }

        .alert-info table {
            width: 100% !important;
        }

        /*.table tbody,
        .table tbody tr,
        .table tbody tr td {
            background: #fff !important;
        }*/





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

    </style>

    <style>

        #ContentPlaceHolder1_gvAGData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }


        /*#ContentPlaceHolder1_gvMVFinalData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvMVFinalData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvMVFinalData tr:first-child {
            display: none;
        }*/

        #ContentPlaceHolder1_gvMVFinalData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvMVFinalData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvMVFinalData thead tr:first-child {
            display: none;
        }


        span.select2-selection {
            height: 36px !important;
        }
        #ContentPlaceHolder1_GrdAppro tbody tr:first-child th:nth-child(3) {
         min-width:70px;
        }

          #ContentPlaceHolder1_GrdAppro tbody tr:first-child th:last-child {
         min-width:122px;
        }

    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
      <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
      <asp:HiddenField ID="hdndistid" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 10px;">
              <div>
                                <div class="mb-1">
                                    <h5 class="formmainheading">Land Acquisition Award (APPORTIONMENT)</h5>
                                </div>
                    </div>
          <asp:UpdatePanel ID="up1" runat="server">
              <ContentTemplate>
                       <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-4">
                        <div class="alert alert-info p-2 mx-auto mb-pd">
                            <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" RepeatDirection="Horizontal">
                                <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>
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
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged" >
                           
                        </asp:DropDownList>
                    </div>
             
                </div>
              <div class="row">
                       <div class="col-sm-3">
                           <label>Award No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlaward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlaward_SelectedIndexChanged" >
                           
                        </asp:DropDownList>
                       </div>
                           <div class="col-sm-3">
                           <label>Survey No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlsurveyno" runat="server" CssClass="form-control select2" AutoPostBack="true" OnSelectedIndexChanged="ddlsurveyno_SelectedIndexChanged" >
                           
                        </asp:DropDownList>
                       </div>
                    
              </div>

                  <%--M V Grids Data Start--%>
                   <asp:Panel ID="pnlform" runat="server" Visible="false" CssClass="">
                  <div class="" id="divgrid" runat="server" style="margin-top:12px">

                      <%--tbldatatable--%>
                      
                    <div id="divMV1" runat="server">
                        <h5 class="formmainheading" style="text-align: center">Determination of Market Value </h5>
                        <asp:GridView ID="grdSale" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                            AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover"
                            HorizontalAlign="Center" OnPreRender="grdSale_PreRender" OnRowDataBound="grdSale_RowDataBound">
                            <Columns>
                                <%--DistrictID	DistName	Land_Parcel	Land_Parcel_SurveyNo	SurveyNo	LandType	ExtentAccres	RegDate	DocNo_Year	DOC_Type	
                                            Sale_Extent_Accres	Sale_Value	Sale_Value_Per_Acre	Status SurveyNo_WebLand,RSR_SubDivisionExtent
                                --%>
                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                    </ItemTemplate>

                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="R.S&nbsp;No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSurveyNo" runat="server" Text='<%# Eval("SurveyNo_WebLand") %>' />
                                        <asp:Label ID="lblStatus" Visible="false" runat="server" Text='<%# Eval("Status") %>' />
                                        <asp:Label ID="lblIDK" Visible="false" runat="server" Text='<%# Eval("IDK") %>' />
                                        <asp:Label ID="lblProjectID" Visible="false" runat="server" Text='<%# Eval("ProjectID") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Type&nbsp;Of&nbsp;Land">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("LandType") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Extent (in Acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Eval("RSR_SubDivisionExtent") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Reg&nbsp;Date">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("RegDate") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.No / Year">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("DocNo_Year") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.Type (sale/agreement)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("DOC_Type") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Sale&nbsp;Extent (in Acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Sale_Extent_Accres") %>' />
                                    </ItemTemplate>
                                   <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Sale&nbsp;Value (in Rs.)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Sale_Value") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sale&nbsp;Value Per Acre (in Rs.)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Sale_Value_Per_Acre") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Accepted / Discarded">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAccept_Discount_Status" runat="server" Text='<%# Eval("Accept_Discount_Status") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>
                                <%--   SalevalueperAcre  Accept_Discount_Status--%>
                            </Columns>
                        </asp:GridView>
                    </div>
                      
                      
                    <div class="row">
                        <div id="divMV2" runat="server">

                            <div id="divMV2MV" runat="server">

                            <div class="text-center">
                                <h6 class="gradient-subheading">One half of the transactions which are having high values</h6>
                            </div>
                            <br />
                            <asp:GridView ID="gvMV" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover"
                                 FooterStyle-BorderStyle="Solid" FooterStyle-BackColor="#003f6f" 
                                FooterStyle-HorizontalAlign="Center" FooterStyle-ForeColor="White" ShowFooter="true"
                                HorizontalAlign="Center" OnPreRender="gvMV_PreRender" OnRowDataBound="gvMV_RowDataBound">
                                <Columns>
                                    <%--DistrictID	DistName	Land_Parcel	Land_Parcel_SurveyNo	SurveyNo	LandType	ExtentAccres	RegDate	DocNo_Year	DOC_Type	
                                            Sale_Extent_Accres	Sale_Value	Sale_Value_Per_Acre	Status
                                    --%>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center"
                                        ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="R.S&nbsp;No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSurveyNo" runat="server" Text='<%# Eval("SurveyNo_WebLand") %>' />
                                            <%--<asp:Label ID="lblStatus" Visible="false" runat="server" Text='<%# Eval("Status") %>' />--%>
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Type&nbsp;Of&nbsp;Land">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("LandType") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Extent (in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Eval("ExtentAccres") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>


                                    <asp:TemplateField HeaderText="Reg&nbsp;Date">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("RegDate") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Doc.No / Year">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("DocNo_Year") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Doc.Type (sale/agreement)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("DOC_Type") %>' />
                                             
                                        </ItemTemplate>
                                         <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        <FooterTemplate>
                                            <strong style="text-align: center;">Total : </strong>
                                        </FooterTemplate>
                                       
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Sale&nbsp;Extent (in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Sale_Extent_Accres") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Extent_Accres" runat="server" style="text-align: Left;"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Sale&nbsp;Value (in Rs.)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Sale_Value") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Value" runat="server" style="text-align: Left;"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sale&nbsp;Value Per Acre (in Rs.)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Sale_Value_Per_Acre") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Value_Per_Acre" runat="server" style="text-align: Left;"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>
                                    <%--   SalevalueperAcre--%>
                                </Columns>
                            </asp:GridView>

                             <br />

                    <div class="text-center alert alert-info p-1" style="border-left: 5px solid #4f4fe9;">
                        <strong style="font-weight: bold; font-size: 20px;">Average Sale Price = (Sum of Sale Value per Acre/No of Transcations)<br />
                            Average (in Rs.) =
                            <asp:Label ID="lblAverage" runat="server" Font-Bold="true"></asp:Label>
                        </strong>
                    </div>
                            
                        <div class="row">
                        <div class="col-md-9">
                            <label>
                                
                                
                                Enter Market Value specified in the indian stamp act 1899 for the registration of sale deeds/sale agreements in the 
                                area where the land is situated for 
                                Survey No:
                                <asp:Label ID="lblSurveyNo" runat="server" Font-Bold="true"></asp:Label>
                                (in Rs.) 
                                
                                : 


                            </label>
                        </div>
                        <div class="col-md-3">
                            <%--onblur="return CalculateDeterminedMV(event);"--%>
                            <asp:Label ID="lblEnterMV" runat="server" CssClass="btn btn-primary" style="cursor: default;"></asp:Label>
                           
                            <br />
                        </div>
                    </div>


                    <div class="row">
                        <div class="col-md-9">
                            <label>consented amount of compensation as agreed upon under sub-section (2) of section 2 in case of acquisition of lands for private companies or for public private partnership projects <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-3">
                            <asp:Label ID="lblAmount"  runat="server" CssClass="btn btn-primary" style="cursor: default;"></asp:Label>

                        </div>

                        </div>


                                </div>

                            <div class="d-flex justify-content-center align-items-center">
                        <div class="text-center alert alert-danger p-2" style="border-left: 5px solid #e90202;margin-bottom:5px !important">
                            <strong style="font-weight: bold; font-size: 22px;">Determined Market value is (in Rs.) :
                                <asp:Label ID="lblDeterminedMV" runat="server"></asp:Label>

                                <%--<asp:HiddenField ID="hdnDeterminedMV" runat="server"></asp:HiddenField>--%>
                            </strong>
                        </div>
                    </div>

                        </div>

                    </div>
                  
                     
                            <div class="outer-wrapper" id="divMV3" runat="server">
                                 <h5 class="formmainheading" style="text-align: center;">Determination of Market Value</h5>
                            <asp:GridView ID="gvMVFinalData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" 
                                class="table table-bordered table-hover" OnPreRender="gvMVFinalData_PreRender"
                                Width="100%" EmptyDataText="No Records Found"  >

                                <Columns>
                                    <asp:TemplateField>

                                        <HeaderTemplate>
                                            <tr>
                                                <th >S.No</th>
                                                <th >RSNo</th>
                                                <th >Name Address Intrested Persons </th>
                                                <th >Extent Under LA In Acres</th>
                                                <th >Market Value per Acres  (DeterMined as Provided Under Section 26) (in Rs.)</th>
                                                <th >Total Market Value of the  Property (in Rs.) (Col 4x5) </th>
                                                <th >Factor Value As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014 (in Rs.) </th>
                                                <th >Amount Allowed for Trees, Houses or any  other immovable things (Determined as Provided  under Section 29) (in Rs.) </th>
                                                <th >Amount Allowed for Structure (in Rs.) </th>
                                                <th >Amount Allowed for Crops  (in Rs.) </th>
                                                <th >Amount Allowed for Damages (in Rs.) </th>
                                                <th >Amount Allowed for Tenant (in Rs.) </th>
                                                <th >Compensation for the Property (in Rs.) (7+8+9+10+11+12) </th>
                                                <th >Solatium U/s 30(1) of LA RR Act 2013 (100% on Col.No.10) (in Rs.) </th>
                                                <th >12% Additional Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013 (in Rs.) </th>
                                                <th >Total Compensition (in Rs.) (13+14+15) </th>
                                                
                                            </tr>
                                            <tr>
                                                <th>1</th>
                                                <th>2</th>
                                                <th>3</th>
                                                <th>4</th>
                                                <th>5</th>
                                                <th>6</th>
                                                <th>7</th>
                                                <th>8</th>
                                                <th>9</th>
                                                <th>10</th>
                                                <th>11</th>
                                                <th>12</th>
                                                <th>13  (7+8+9+10+11+12)</th>
                                                <th>14</th>
                                                <th>15</th>
                                                <th>16(13+14+15)</th>
                                               
                                            </tr>
                                        </HeaderTemplate>

                                        <ItemTemplate>

                                            <td>
                                                <span>
                                                    <%# Container.DataItemIndex+1 %>
                                                </span>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblRSNo" runat="server"  Text='<%#Eval("RSNo") %>'></asp:Label>
                                            </td>
                                           <td>
                                                <asp:Label ID="lblName_Address_IntrstedPersion" Width="150" runat="server"  Text='<%#Eval("Name_Address_IntrstedPersion") %>'></asp:Label>
                                            </td>
                                            <td> 
                                                <asp:Label ID="lblExtent_Under_LA_Accress" runat="server" Width="150" Text='<%#Eval("Extent_Under_LA_Accress") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblMarket_Value_Acre" runat="server" Width="200"  Text='<%#Eval("Market_Value_Acre") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblTotal_Market_Value" runat="server" Width="150"  Text='<%#Eval("Total_Market_Value") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblFactor_Value" runat="server" Width="350"  Text='<%#Eval("Factor_Value") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAmount_Allowed_Trees" runat="server" Width="300"  Text='<%#Eval("Amount_Allowed_Trees") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAmount_Allowed_Structure" runat="server" Width="170"  Text='<%#Eval("Amount_Allowed_Structure") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAmount_Allowed_Crops" runat="server"  Width="170" Text='<%#Eval("Amount_Allowed_Crops") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAmount_Damages" runat="server"  Width="170" Text='<%#Eval("Amount_Damages") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAmount_Tenant" runat="server" Width="170" Text='<%#Eval("Amount_Tenant") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblCompensition_Property" runat="server" Width="200" Text='<%#Eval("Compensition_Property") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblSolatium" runat="server" Width="200" Text='<%#Eval("Solatium") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblAdditional_Market_Values_12_Percentage" Width="250" runat="server"  Text='<%#Eval("Additional_Market_Values_12_Percentage") %>'></asp:Label>
                                            </td>
                                            <td>
                                                <asp:Label ID="lblTotal_Compensition" runat="server" Width="170" Text='<%#Eval("Total_Compensition") %>'></asp:Label>
                                            </td>

                                         


                                           
                                        </ItemTemplate>

                                        

                                    </asp:TemplateField>

                                </Columns>
                            </asp:GridView>
                        </div>
                       
                </div>
                        

                  <%--M V Grids Data End--%>
                        
                    <div class="m-0 mt-2">
                         
                               <h5 class="formmainheading">List of Land Owner's Interested</h5>
                            
                    </div>
                  <div class="row">
                      <div class="col-sm-12">
                         <%-- <div class="mb-grid outer-wrapper">--%>
                               <div class="outer-wrapper">
                          <asp:GridView ID="GrdAppro" runat="server" CssClass="table table-bordered" AutoGenerateColumns="false" OnPreRender="GrdAppro_PreRender" OnRowDataBound="GrdAppro_RowDataBound">
                              <Columns>
                                  <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                      <ItemTemplate>
                                        <%# Container.DataItemIndex+1 %>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="200px">
                                      <ItemTemplate>
                                      <asp:Label ID="lblname" runat="server" Width="80px" Text='<%# Eval("Name_Address_IntrstedPersion") %>' ></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                  <asp:BoundField DataField="Land_Parcel_SurveyNo" HeaderText="RS No." ItemStyle-HorizontalAlign="Left" ItemStyle-Width="200px" />
                                    <asp:BoundField DataField="Extent"  HeaderText="Extent" ItemStyle-HorizontalAlign="Right"  />
                                  <asp:BoundField DataField="Finel_Market_Value"  HeaderText="Market Value" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150px" />
                                       <asp:TemplateField HeaderText="Extent of Land to Land Provided (Acrs)" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtextentltol" runat="server" Width="150"  CssClass="form-control decimal" 
                                                 AutoComplete="off" MaxLength="20" Text='<%# Eval("Land_Land_Provided_Extent") %>' ></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Extent of Developed Land Offered (Acrs)" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtextentdeveloped" runat="server" Width="150"  CssClass="form-control decimal" 
                                                 AutoComplete="off"  MaxLength="20" Text='<%# Eval("Developed_Land_Offered_Extent") %>'></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Net Area for which Compensation to be paid (Acrs)" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtnetarea" runat="server" Width="200px" CssClass="form-control decimal" 
                                                 AutoComplete="off" MaxLength="20"  Text='<%# Eval("NetArea_Compensation_To_Be_Paid") %>' ></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Total Amount Payable (Rs.)" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtamountpayable" runat="server" Width="140" CssClass="form-control decimal" 
                                                 AutoComplete="off" MaxLength="20"  Text='<%# Eval("Total_Amount_Payable") %>'></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtaadhar" runat="server" Width="140"  CssClass="form-control decimal" 
                                                 AutoComplete="off" MaxLength="15" Text='<%# Eval("Aadhar_No") %>'></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Bank Account No" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtbankacc" runat="server" Width="180" CssClass="form-control decimal" 
                                                 AutoComplete="off" MaxLength="20" Text='<%# Eval("Bank_Account_No") %>' ></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField HeaderText="IFSC Code" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtifsccode" runat="server" Width="120"  CssClass="form-control" 
                                                 AutoComplete="off"  MaxLength="20" Text='<%# Eval("IFSC_Code") %>'></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the Bank" ItemStyle-Width="600px">
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnbank" runat="server" Value='<%# Eval("BankName") %>' />
                                          <asp:DropDownList ID="ddlbank" runat="server" Width="170px" CssClass="form-control" ></asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Branch" ItemStyle-Width="400px">
                                    <ItemTemplate>
                                           <asp:TextBox ID="txtbranch" runat="server" Width="120px"  CssClass="form-control" 
                                                 AutoComplete="off" MaxLength="50" Text='<%# Eval("Branch") %>' ></asp:TextBox>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Nature of Interest" ItemStyle-Width="400px">
                                      <ItemTemplate>
                                          <asp:HiddenField ID="hdnDistrictID" runat="server" Value='<%# Eval("DistrictID") %>' />
                                            <asp:HiddenField ID="hdnProjectID" runat="server" Value='<%# Eval("ProjectID") %>' />
                                            <asp:HiddenField ID="hdnRequisitionNo" runat="server" Value='<%# Eval("RequisitionNo") %>' />
                                            <asp:HiddenField ID="hdnPIN" runat="server" Value='<%# Eval("PIN") %>' />
                                            <asp:HiddenField ID="hdnDD_Id" runat="server" Value='<%# Eval("DD_Id") %>' />
                                  
                                            <asp:HiddenField ID="hdnFinel_Market_Value" runat="server" Value='<%# Eval("Finel_Market_Value") %>' />
                                           <asp:HiddenField ID="hdnExtent" runat="server" Value='<%# Eval("Extent") %>' />
                                             <asp:HiddenField ID="hdnAward_No" runat="server" Value='<%# Eval("Award_No") %>' />
                                           <asp:HiddenField ID="hdnLand_Parcel" runat="server" Value='<%# Eval("Land_Parcel") %>' />
                                            <asp:HiddenField ID="hdnLand_Parcel_SurveyNo" runat="server" Value='<%# Eval("Land_Parcel_SurveyNo") %>' />
                                              <asp:TextBox ID="txtref" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine" ReadOnly="true" Text='<%# Eval("Description") %>'></asp:TextBox>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                              </Columns>
                          </asp:GridView>
                              </div>
                      </div>
                      
                  </div>
                       <div class="row">
                           <div class="col-sm-12">
                                      <asp:HiddenField ID="hdnAPPORTIONMENT" runat="server" />
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100% !important">
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                        <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                    <asp:LinkButton ID="lnkviewapp" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewapp_Click">View APPORTIONMENT <i class="fa fa-book"></i></asp:LinkButton>
                                  
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;height:347px">

                                         
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                           <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px;max-height: 365px;overflow: auto; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;height:417px;" >
                                <br />
                       
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden"  seamless="seamless"></iframe>--%>
                                         
                                              

                                        </div>
                                            
                                        
                            </div>
                                    <div class="row">
                                              
                                   
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                             <div class="col-md-12 text-right">
                                               <div class="float-end" style="margin-top: 15px;margin-left:10px">
                                               
                                               
                                       
                                           </div>
                                       
                                            </div>
                                            <br />
                                        
                                </div>
                        </div>
                       </div>
                       
                    <div class="row" style="margin-top:10px">
                          <div class="d-flex justify-content-end mb-btns">
                               <input id="btnforward" type="button" class="btn btn-success" value="Approve" style="display:none;margin-right:5px;float:right"/>
                         
                                <asp:Button ID="btnapprove" runat="server" class="btn btn-primary" Text="Approve"  OnClick="btnapprove_Click"  style="margin-right:5px;display:none"/>
                                <asp:Button ID="btnclear" runat="server" class="btn btn-danger" Text="Clear"  OnClick="btnclear_Click" />                             
                                <%--<asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                        </div>
                    </div>
                    
                </asp:Panel>
              </ContentTemplate>
              <Triggers>
                  <asp:PostBackTrigger ControlID="ddlProjectName" />
                   <asp:PostBackTrigger ControlID="lnkaddnotes" />
                    <asp:PostBackTrigger ControlID="lnkviewpdf" />
                    <asp:PostBackTrigger ControlID="lnkviewapp" />
                  <asp:PostBackTrigger ControlID="ddlReqNo" />
                     <asp:PostBackTrigger ControlID="ddlPN" />
                     <asp:PostBackTrigger ControlID="ddlDDID" />
                    <asp:PostBackTrigger ControlID="btnapprove" />
                   <asp:PostBackTrigger ControlID="btnclear" />
                   <asp:PostBackTrigger ControlID="ddlaward" />
                    <asp:PostBackTrigger ControlID="ddlsurveyno" />
                  <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
              </Triggers>
          </asp:UpdatePanel>

           
            </div>
        </div>

    </section>
    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        $('.decimal').keypress(function (event) {
            var $this = $(this);
            if ((event.which != 46 || $this.val().indexOf('.') != -1) &&
    ((event.which < 48 || event.which > 57) &&
    (event.which != 0 && event.which != 8))) {
                event.preventDefault();
            }

            var text = $(this).val();
            if ((event.which == 46) && (text.indexOf('.') == -1)) {
                setTimeout(function () {
                    if ($this.val().substring($this.val().indexOf('.')).length > 3) {
                        $this.val($this.val().substring(0, $this.val().indexOf('.') + 3));
                    }
                }, 1);
            }

            if ((text.indexOf('.') != -1) &&
    (text.substring(text.indexOf('.')).length > 2) &&
    (event.which != 0 && event.which != 8) &&
    ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });
        var date = new Date();
        var currentDate = date.getDate();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            format: "dd/mm/yyyy",
            autoclose: true
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
    </script>
    


    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
       <script type="text/javascript">
        function OnlyNumber(e) {
            var regex = new RegExp("^[0-9]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        function OnlyAlphabets(e) {
            var regex = new RegExp("^[ a-zA-Z]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }

        function validateAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }

        function validateAlphabetsforName() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z.]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }

        function AllowSpace(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == " ") {
                // alert('First Letter should not start with Space and Special Characters');
                document.getElementById('' + txtbx + '').value = null;
                return false;
            }
            var result = true;
            var inputs = document.getElementsByTagName('input');
            var select = document.getElementsByTagName('select');
            for (i = 0; i < inputs.length; i++) {
                if (inputs[i].type == 'text') {
                    if (inputs[i].value != "") {
                        result = false;
                    }
                }
            }
        }

        function onlyNum() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[0-9 ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }

        }

        function Allowzero(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == 0) {
                document.getElementById('' + txtbx + '').value = null;
                return false;
            }
            var result = true;
            var inputs = document.getElementsByTagName('input');
            var select = document.getElementsByTagName('select');
            for (i = 0; i < inputs.length; i++) {
                if (inputs[i].type == 'text') {
                    if (inputs[i].value != "") {
                        result = false;
                    }
                }
            }
        }
        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
              !(code > 64 && code < 91) && // upper alpha (A-Z)
              !(code > 96 && code < 123) && !(code == 32) && (code >= 32 && code <= 32)) { // lower alpha (a-z)
                e.preventDefault();
            }
            //((code>=32 && code<=32)||)
        }
    </script>
      <script>
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
            $(function () {
           $("#btnforward").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
               <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want to Approve',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                     
                       $("[id*=btnapprove]").click();
                     
                   }
               })
              
           });
                  $("#btnclarify").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
                 }
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want to Approve',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                     
                       $("[id*=btnreject]").click();
                     
                   }
               })
              
                  });
        
            });

        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
               
            }
            else {
               
                $("#btnforward").css("display", "none");
            }
        }
        function hidereturnbutton(status) {
            if (status == "show") {
                $("#btnclarify").css("display", "block");

            }
            else {

                $("#btnclarify").css("display", "none");
                if(document.getElementById('<%= hdnstatus.ClientID %>').value==='16'){
                    $("#btnlao").css("display", "block");
                    $("#btnlao").prop("disabled", true);
                }
              
              
            }
        }
        function hidelaobutton(status) {
            $("#btnlao").css("display", "block");
            if (status == "show") {
              
                $("#btnlao").prop("disabled", false);
            

            }
            else {
             
                $("#btnlao").prop("disabled", true);
            }
        }
    </script>
    <style>
        /*data table css starts*/
        .table thead th,
        .table tfoot th,
        .table tbody td {
            font-weight: 100 !important;
            font-size: 12px !important;
        }
/*data table css ends*/

        #ContentPlaceHolder1_GrdAppro tbody tr:first-child {
            background-color:#245076 !important;
            color: #fff!important;
            font-size: 12px !important;
        }
        #ContentPlaceHolder1_GrdAppro tbody tr:first-child th {
            vertical-align:middle;
        }
    </style>
</asp:Content>
