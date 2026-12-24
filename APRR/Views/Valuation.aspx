
<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Valuation.aspx.cs" Inherits="APRR.Views.Valuation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.6/css/bootstrap.min.css" type="text/css" rel="stylesheet" />
    <%--<link href="../Styles/bootstrap.min.css" rel="stylesheet" />--%>
    <link href="../Styles/bootstrap-table.css" rel="stylesheet" />
    <link href="../Styles/bootstrap-dialog.min.css" rel="stylesheet" />
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <style type="text/css">
        .fixed-table-footer {
            border-top: 0px solid #0f63ad !important;
        }

        .tblWaterSupplyCostEstimates {
            margin-top: -1px !important;
        }
    </style>
    <style type="text/css">
        .caret {
            display: none;
        }

        .glyphicon-collapse-down:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-refresh:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-list-alt:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-th:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-export:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        button {
            height: 35px;
        }
    </style>
    <style type="text/css">
        .fa-file-pdf {
            color: red;
            cursor: pointer;
        }

        .fa-file-excel {
            color: green;
            cursor: pointer;
        }

        .fixed-table-header {
            background: #0f63ad !important;
            display: none !important;
        }

        /*body {
            font-size: 12px;
            background: rgb(248,248,251);
        }*/
    </style>

    <style type="text/css">
        .media p, .media h4 {
            color: #fff !important;
        }

        @font-face {
            font-family: 'digital-7';
            src: url('/HNDM/assets/fonts/digital-7.ttf');
        }

        .digifont {
            font-family: 'digital-7';
            font-size: 35px;
            font-weight: bold;
        }
    </style>
    <style>
        .fixed-table-header {
            background: #556ee6 !important;
        }

        .columns .columns-right button {
            padding: 6px 12px !important;
        }

        .table-striped tbody tr.odd,
        .table-striped tbody tr.even {
            background-color: transparent !important;
        }


        .dataTable thead tr {
            background: #556ee6 !important;
            color: #fff !important;
        }

        .iheading {
            position: absolute;
            font-weight: bold;
            color: #0f63ad;
        }

        table#ContentPlaceHolder1_rdodate td input,
        table#ContentPlaceHolder1_rdodate td label {
            margin-right: 10px;
        }

        #ContentPlaceHolder1_lbldate {
            float: left;
            padding-right: 10px;
            font-weight: bold;
        }

        table#ContentPlaceHolder1_rdodate {
            float: left;
        }

        .backing input {
            margin-top: 2px;
        }
    </style>

    <style type="text/css">
        .fixed-table-container {
            height: auto !important;
        }

        .fixed-table-footer .dataTable {
            background: #0f63ad !important;
        }

        table.dataTable {
            margin-top: 0px !important;
        }


        .fixed-table-footer .table-striped > tbody > tr:nth-of-type(odd) {
            --bs-table-accent-bg: #50a5f1 !important;
            color: white;
        }
        
        .fs-16 {
            font-size: 16px !important;
            font-weight: 500 !important;
        }
        .logo h1 {
            margin: 0px !important;
        }
        .container {
            padding: 0px;
            width: 1200px !important;
        }
        .topbar span,
        .topbar b {
            font-size: 14px !important;        
            line-height: 22px;
        }
        .header-left > ul > li > a {
            color: #fff !important;
        }
        .headertoggle > ul > li > a {
            color: #fff !important;
        }
        .topbar-info-list > li i {
            font-size: 14px;
        }
        @media (min-width: 769px) {
            .logo {
                min-height: 90px !important;
            }
        }
        .formmainheading {
            font-size: 20px !important;
            font-weight: 600 !important;
            margin-top: 0px;
        }

       /*.menu-item-has-children a {
            color: #FFF;
        }*/
        body {
            font-size: 14px !important;
        }
        nav > div ul ul {
            min-width: 23rem;
        }
        nav > div ul ul li {
            font-size: 14px;
            
        }
            nav > div ul ul li:hover a:before {
                left: 1.5rem;
            }
            nav > div ul ul li a {
                padding:0.925rem 1.875em;
                line-height: 22px;
            }
                nav > div ul ul li a:before {
                    top:6px;
                }
        .table thead tr th {
            background-color: #003f6f !important;
        }
        .contact-box {
            padding: 24px 0px 60px 0px;
        }
        .search .form-control {
            margin-bottom: 0px !important;
        }
        .dataTable tbody tr td {
            font-family: inherit !important;
            font-weight: bold !important;
            font-size:15px;
        }
        .card-style1 {
            padding: 10px;
        }
        .form-control {
            margin-bottom: 10px;
        }
        nav > div > ul > li.menu-item-has-children > a {
            padding-right: 2.15rem;
        }
        .export a,
        .fixed-table-toolbar .columns-label {
            font-size: 14px !important;
        }
        .keep-open ul li label {
            font-size: 14px !important;
        }
        .columns-right {
            margin: 0px 5px;
        }
        .fixed-table-container thead th .th-inner {
            line-height: 20px;            
        }
        .fixed-table-container thead th {
            vertical-align: middle !important;
        }
        /*.fixed-table-container thead th {
            max-width: 100px;
        }*/
        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #fffffff2 !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:scriptmanager id="ScriptManager1" runat="server"></asp:scriptmanager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:hiddenfield id="hfuserid" runat="server" />
    <asp:hiddenfield id="hfrole" runat="server" />
    <asp:hiddenfield id="hfappno" runat="server" />
    <asp:hiddenfield id="hdnStatus" runat="server" />
    <asp:hiddenfield id="hdnIDK" runat="server" />
    <asp:hiddenfield id="hdnProjectID" runat="server" />




    <section class="contact-box" style="background: #e5e5e5;">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center;">Determination of Market Value</h5>
                

                <div class="row">
                    <div class="col-sm-3">
                        <label>District<span style="color: red"> * </span>:</label>
                        <asp:dropdownlist id="ddlDistrict" runat="server" cssclass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:dropdownlist id="ddlProjectName" runat="server" cssclass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:dropdownlist id="ddlReqNo" runat="server" cssclass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                    <div class="col-sm-3">
                        <label>PN ID<span style="color: red">*</span>:</label>
                        <asp:dropdownlist id="ddlPN" runat="server" cssclass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                    <div class="col-sm-3">
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:dropdownlist id="ddlDDID" runat="server" cssclass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                    <div class="col-sm-3">
                        <label>Survey No<span style="color: red"> * </span>:</label>
                        <asp:dropdownlist id="ddlSurveyNo" runat="server" cssclass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:dropdownlist>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-12">
                        
                                        <%--<asp:hiddenfield id="hdndistrictid" runat="server" />
                                        <asp:hiddenfield id="HiddenField1" runat="server" />
                                        <input type="hidden" id="hdndistrictname" />--%>
                                        <div class="table-responsive">
                                            <div runat="server" style="width: 100%">
                                                <table id="table"></table>
                                            </div>
                                        </div>
                                    
                    </div>
                </div>

                <%--<div class="mt-2" id="divgrid" runat="server">
                    <div style="width: 100%; overflow: scroll; background: #fff; box-shadow: 0px 0px 3px #a39f9f; border-top: 5px solid #384b8f; padding: 5px;">
                        <asp:GridView ID="grdFinalVal" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                            AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover text-white tbldatatable"
                            HorizontalAlign="Center">
                            <Columns>
                             
                                <asp:TemplateField HeaderText="S.No <br> (1)" HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                    </ItemTemplate>

                                </asp:TemplateField>



                                <asp:TemplateField HeaderText="RS&nbsp;No <br> (2)">
                                    <ItemTemplate>

                                        <asp:Label ID="lblRSNo" runat="server" Text='<%# Eval("RSNo") %>' />

                                    </ItemTemplate>

                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Name&nbsp;and&nbsp;Address of the Interested Persons <br> (3)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("Name_Address_IntrstedPersion") %>' />

                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Extent&nbsp;Under&nbsp;LA In Acres <br> (4)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Bind("Extent_Under_LA_Accress") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Market&nbsp;Value per Acres (DeterMined as Provided Under Section 26) <br>(in Rs.) <br> (5)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("Market_Value_Acre") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Total&nbsp;Market Value of the Property (Col 4x5)<br>(in Rs.) <br> (6)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("Total_Market_Value") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Factor&nbsp;Value&nbsp;As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014<br>(in Rs.) <br> (7)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("Factor_Value") %>' />

                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount&nbsp;Allowed for Trees, Houses or any other immovable things (Determined as Provided under Section 29)<br>(in Rs.) <br> (8)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Amount_Allowed_Trees") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount&nbsp;Allowed for Crops<br>(in Rs.) <br> (9)">

                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Amount_Allowed_Crops") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Compensation&nbsp;for the Property (7+8+9) <br>(in Rs.) <br> (10)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Compensition_Property") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Solatium&nbsp;U/s&nbsp;30(1) of LA RR Act 2013 (100% on Col.No.10)<br>(in Rs.) <br> (11)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Solatium") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="12%&nbsp;Additional&nbsp;Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013<br>(in Rs.) <br> (12)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Additional_Market_Values_12_Percentage") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total&nbsp;Compensation<br>(in Rs.) <br> 13(10+11+12)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Total_Compensition") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                               
                            </Columns>

                        </asp:GridView>
                    </div>
                </div>--%>
                <br />



            </div>

        </div>

    </section>

    <script src="../Styles/jQuery.min.js"></script>
    <script src="../Styles/bootstrap.min.js"></script>
    <script src="../assets/js/popper.min.js"></script>
    <script src="../Styles/bootstrap-table.js"></script>
    <script src="../Styles/bootstrap-dialog.min.js"></script>
    <script src="../Styles/tableExport.js"></script>
    <script src="../Styles/jspdf.min.js"></script>
    <script src="../Styles/jspdf.plugin.autotable.js"></script>
    <script src="../Styles/bootstrap-table-export.js"></script>
    <script src="../Styles/customValidationsjs.js"></script>
    <script src="../Styles/Ajaxfunctions.js"></script>
    
    <script src="CustomJS/Valuation.js"></script>

</asp:Content>
