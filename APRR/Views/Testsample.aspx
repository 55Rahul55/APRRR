<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Testsample.aspx.cs" Inherits="APRR.Views.Testsample" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.6/css/bootstrap.min.css" type="text/css" rel="stylesheet" />
    <link href="../assets/css/style.css" rel="stylesheet" />

    <%--<link href="../Styles/bootstrap.min(datatableonly).css" rel="stylesheet" />--%>
    
    
    <link href="../Styles/bootstrap-table.css" rel="stylesheet" />

    <link href="../Styles/bootstrap-dialog.min.css" rel="stylesheet" />

    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>


<%--     <link href="//maxcdn.bootstrapcdn.com/bootstrap/3.3.6/css/bootstrap.min.css" type="text/css" rel="stylesheet" />

   <link href="../Styles/bootstrap-table.css" rel="stylesheet" />
    <link href="../Styles/bootstrap-dialog.min.css" rel="stylesheet" />
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>--%>






    <style type="text/css">
        .form-control {
            margin-bottom: 0px !important;
        }

        .header-left .menu-item-has-children ul li a {
            font-size: 14px !important;
        }

            .header-left .menu-item-has-children ul li a:before {
                top: 16px !important;
                left: 10px !important;
            }

        .header-left .menu-item-has-children ul {
            margin-top: 6px;
        }

        .datagrid tbody {
            background-color: transparent !important;
        }

        .fixed-table-footer {
            border-top: 0px solid #0f63ad !important;
        }

        .header-left nav > div ul ul li a:before {
            content: "\f178";
            font-family: "FontAwesome";
            background-color: transparent;
            font-weight: 900;
            right: auto;
            left: 10px !important;
            top: 6px;
            position: absolute;
            opacity: 0;
        }

        .tblWaterSupplyCostEstimates {
            margin-top: -1px !important;
        }
    </style>
    <style type="text/css">
        .caret {
            display: none;
        }

        /*.glyphicon-collapse-down:before { 
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-refresh:before { 
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-list-alt:before { 
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-th:before { 
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-export:before {
            font-family: 'Glyphicons Halflings';
        }

        .fa fa-chevron-down:before {
            font-family: 'Glyphicons Halflings';
        }

        .fa fa-refresh:before {
            font-family: 'Glyphicons Halflings';
        }

        .fa fa-list-alt:before {
            font-family: 'Glyphicons Halflings';
        }

        .fa fa-th:before {
            font-family: 'Glyphicons Halflings';
        }

        .fa fa-export:before {
            font-family: 'Glyphicons Halflings';
        }*/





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
            background: #003f6f !important;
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
    </style>
    <style>
        .formlabel {
            color: #fff !important;
        }

        .bg-1 {
            background-color: #384b8f;
        }

        .mainbodysec {
            padding-bottom: 55px;
        }

        .d-grid {
            display: grid;
            /*grid-template-columns: 160px 300px 160px 300px;*/
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }
    </style>

    <style>
        .stretch-card {
            display: -webkit-box;
            display: -ms-flexbox;
            display: flex;
            -webkit-box-align: stretch;
            -ms-flex-align: stretch;
            align-items: stretch;
            -webkit-box-pack: stretch;
            -ms-flex-pack: stretch;
            justify-content: stretch;
        }

            .stretch-card > .card {
                width: 100%;
                min-width: 100%;
            }


        .grid-margin {
            margin-bottom: 1rem;
        }

        .card.card-img-holder {
            position: relative;
        }

        .stretch-card > .card {
            width: 100%;
            min-width: 100%;
            border-radius: 7px;
        }

        .card {
            border: 0;
            background: #fff;
        }

        .bg-gradient-primary {
            background: -webkit-gradient(linear, left top, right top, from(#da8cff), to(#9a55ff)) !important;
            background: linear-gradient(to right, #da8cff, #9a55ff) !important;
        }

        .text-white {
            color: #ffffff !important;
        }

        .card {
            position: relative;
            display: -webkit-box;
            display: -ms-flexbox;
            display: flex;
            -webkit-box-orient: vertical;
            -webkit-box-direction: normal;
            -ms-flex-direction: column;
            flex-direction: column;
            min-width: 0;
            word-wrap: break-word;
            background-color: #fff;
            background-clip: border-box;
            /*border: 1px solid rgba(0, 0, 0, 0.125);*/
            border-radius: 0.3125rem;
            padding: 0px !important;
        }

            .card .card-body {
                padding: 0.8rem 0.8rem;
            }

        .card-body {
            -webkit-box-flex: 1;
            -ms-flex: 1 1 auto;
            flex: 1 1 auto;
            min-height: 1px;
            padding: 1.25rem;
        }

        .card.card-img-holder .card-img-absolute {
            position: absolute;
            top: 0;
            right: 0;
            height: 100%;
        }

        .font-weight-normal {
            font-family: "ubuntu-regular", sans-serif;
        }

        .font-weight-normal {
            font-weight: 400 !important;
            color: #fff;
        }
        .font-weight-normal i {
            font-size: 24px;
        }
        .mb-3 {
            margin-bottom: 1rem !important;
        }

        .float-right {
            float: right !important;
        }

        .gvdigital1 {
            font-family: 'DSDIGI' !important;
            margin-top: 0px;
            letter-spacing: 2px;
            font-weight: 600;
            font-size: 30px;
            vertical-align: middle;
            color: #fff;
        }

        .card-text:last-child {
            margin-bottom: 0;
            color: #fff;
            font-size: 16px !important;
        }

        .bg-gradient-danger {
            background: -webkit-gradient(linear, left top, right top, from(#ffbf96), to(#fe7096)) !important;
            background: linear-gradient(to right, #ffbf96, #fe7096) !important;
        }

        .bg-gradient-info {
            background: -webkit-gradient(linear, left top, right top, from(#90caf9), color-stop(99%, #047edf)) !important;
            background: linear-gradient(to right, #90caf9, #047edf 99%) !important;
        }

        .bg-gradient-success {
            background: -webkit-gradient(linear, left top, right top, from(#84d9d2), to(#07cdae)) !important;
            background: linear-gradient(to right, #84d9d2, #07cdae) !important;
        }

        @font-face {
            font-family: 'DSDIGI';
            src: url('../assets/fonts/DSDIGI.eot');
            src: local('DSDIGI'), url('../assets/fonts/DSDIGI.woff') format('woff'), url('../assets/fonts/DSDIGI.ttf') format('truetype');
        }
        /* use this class to attach this font to any element i.e. <p class="fontsforweb_fontid_1091">Text with this font applied</p> */
        .fontsforweb_fontid_1091 {
            font-family: 'DSDIGI' !important;
        }


        .digital {
            font-family: 'DSDIGI' !important;
            margin-top: 0px;
            letter-spacing: 2px;
            font-weight: 600;
            font-size: 30px;
            vertical-align: middle;
            color: #E84600;
        }

        .grid-margin1 {
            margin-bottom: 10px;
        }

        .fs-12 {
            font-size: 20px !important;
        }

        .fs-10 {
            font-size: 11px !important;
        }

        .card-img-holder .mb-5 {
            padding-bottom: 38px !important;
        }


        .btn-process {
            font-size: 2rem;
            font-family: 'Montserrat', sans-serif;
            background-color: #256EFF;
            box-shadow: 0px 15px 27px 2px rgba(37,110,255,0.28);
            border: none;
            outline: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            padding: 1rem 3rem;
            border-radius: 1rem;
            color: #fff;
            cursor: pointer;
        }

        .btn-ring {
            display: none;
        }

            .btn-ring:after {
                content: "";
                display: block;
                width: 25px;
                height: 25px;
                margin: 8px;
                border-radius: 50%;
                border: 3px solid #fff;
                border-color: #fff transparent #fff transparent;
                animation: ring 1.2s linear infinite;
            }

        @keyframes ring {
            0% {
                transform: rotate(0deg);
            }

            100% {
                transform: rotate(360deg);
            }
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

        /*.topbar span {
            font-size: 15px !important;
            line-height: 20px;
        }*/

        .datagrid .page-list .dropdown-menu {
            min-height: 105px;
        }

        .datagrid .page-list {
            width: 200px;
        }

        .datagrid .bootstrap-table {
            padding: 10px;
            border: 0px;
        }

        .datagrid .pagination a {
            font-size: 13px;
        }
    </style>

    <%-- styles for this page only starts --%>
    <style>
        .fa {
            font-size: 14px;
        }
        .topbar-links li:first-child {
            font-size: 13px;
            line-height: 20px;
        }
        #lblUserName {
            font-size: 14px;
        }
        @media (min-width: 769px) {
            .logo {
                height: 90px !important;
                min-height: 90px !important;
                max-height: 90px !important;
            }
        }
        body {
        background: #e5e5e5;
        }
        .fixed-table-toolbar .columns label {
            padding: 3px 5px !important;
            font-size: 11px !important;
        }
        .export .dropdown-menu>li>a {
            padding: 3px 5px !important;
            font-size: 12px !important;
        }
        nav > div ul ul li a {
            padding: 1.625rem 1.875rem; 
        }
        nav > div ul ul {
            min-width: 30rem !important;
        }
    </style>
    <%-- styles for this page only ends --%>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <%-- dashboard 4 boxes starts --%>
        <div class="row pt-5">
            <div class="col-md-9">
                <div class="row">
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-primary card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-users mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblNoofProjects"></asp:Label>
                                    <%-- <asp:Label runat="server" ID="lblNoofProject">100</asp:Label>--%>
                                </h2>
                                <h6 class="card-text">No of Projects Requested</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-danger card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3">
                                    <img src="../assets/images/stamp.png" style="width: 32px; position: absolute; right: 7px;" />
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblApproved"></asp:Label></h2>
                                <%--  <asp:Label runat="server" ID="lblApproveds">231</asp:Label>--%>
                                <h6 class="card-text">Approved</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-info card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-file-text mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblPending"></asp:Label>
                                    <%-- <asp:Label runat="server" ID="lblPendings">987</asp:Label>--%>
                                </h2>
                                <h6 class="card-text">Pending</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-check mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblReqSubmitted"></asp:Label>
                                    <%-- <asp:Label runat="server" ID="lblReqSubmitteds">123</asp:Label>--%>
                                </h2>

                                <h6 class="card-text">Requisitions Submitted</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="row">
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0">
                                    <img src="../assets/images/stamp.png" style="width: 25px; position: absolute; right: 7px;" />
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12" style="font-size: 11px !important;">0</h2>
                                <h6 class="card-text fs-10">Approved</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-bell mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12" style="font-size: 11px !important;">0</h2>
                                <h6 class="card-text fs-10">PN</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-book mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12" style="font-size: 11px !important;">0</h2>
                                <h6 class="card-text fs-10">DD</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-inr mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12" style="font-size: 11px !important;">0</h2>
                                <h6 class="card-text fs-10">Award</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%-- dashboard 4 boxes ends --%>
        <%-- table starts --%>
        <div class="">
            <asp:HiddenField ID="hdnDistrict" runat="server" />
            <div class="row blue-green-bg p-1 m-0">
                <div class="d-flex align-items-center justify-content-start" style="column-gap: 30px;">
                    <div class="d-flex align-items-center justify-content-between" style="margin-left: 17%;">
                        <label class="col-md-6 text-white fs-16">Name of the District <span style="color: red">*</span>:</label>
                        <%-- <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" Style="font-size: 15px; margin-bottom: 0px;" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                        </asp:DropDownList>--%>
                        <select id="ddlDistrict" style="width: 100%;" class="personalSelectClass form-control select2">
                        </select>
                    </div>
                    <div class="d-flex align-items-center justify-content-between col-md-4">
                        <label class="col-md-6 text-white fs-16">Name of the Project <span style="color: red">*</span>:</label>
                        <%-- <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" Style="font-size: 15px; margin-bottom: 0px;">
                        </asp:DropDownList>--%>
                        <select id="ddlProject" style="width: 100%;" class="personalSelectClass form-control select2">
                            <option value="0">--ALL--</option>
                        </select>
                    </div>
                </div>
            </div>
            <%--<div class="container-fluid">
                <div class="row">
                    <div class="grid_bottom" style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; padding: 10px">
                        <div class="table-responsive">
                            <asp:GridView ID="grdReqReport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                HorizontalAlign="Center" Font-Bold="True">
                               

                                <Columns>

                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAgentName" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Total Agriculture Land Area Required (In Acrs)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblagriland" runat="server" Text='<%# Eval("Area_Agri_Land")%>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Total Non-Agriculture Land Area Required (In Sq. Yrds)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblnonagriland" runat="server" Text='<%# Eval("Area_NonAgri_Land") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Submitted Date" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center" Visible="false">
                                        <ItemTemplate>
                                          
                                            <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status") %>' />

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                  
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>--%>
            <div class="datagrid">


                <div class="card">
                    <div class="card-body">
                        <div class="row">
                            <div class="col-xl-12">
                                <asp:HiddenField ID="hdndistrictid" runat="server" />
                                <asp:HiddenField ID="HiddenField1" runat="server" />
                                <input type="hidden" id="hdndistrictname" />
                                <div class="table-responsive">

                                    <div runat="server" style="width: 100%">
                                        <table id="table"></table>
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
    <%-- table ends --%>


    <%--<script src="../Styles/jQuery.min.js"></script>--%>

    <script src="../Styles/bootstrap.min.js"></script>
    <script src="../Styles/bootstrap-table.js"></script>
    <script src="../assets/js/popper.min.js"></script>
    <script src="../Styles/bootstrap-dialog.min.js"></script>
    <script src="../Styles/tableExport.js"></script>
    <script src="../Styles/jspdf.min.js"></script>
    <script src="../Styles/jspdf.plugin.autotable.js"></script>
    <script src="../Styles/bootstrap-table-export.js"></script>
    <script src="../Styles/customValidationsjs.js"></script>
    <script src="../Styles/Ajaxfunctions.js"></script>
    <script src="CustomJS/TestSample.js"></script>

    <script type="text/javascript">
        $(function () {
            BindLabels();
        });
        debugger;
        function BindLabels() {

            var DistId = $("#ddlDistrict").val();
            var ProjectId = $("#ddlProject").val();
            //var DistId = $("#ContentPlaceHolder1_gvAncilary1_txtAadhaar_0").val();
            //var ProjectId = $("#ContentPlaceHolder1_gvAncilary1_txtAadhaar_0").val();           
            debugger;
            $.ajax({
                type: "POST",
                url: "Testsample.aspx/GetDashboardLabels",
                data: "{'Distid':'" + DistId + "','ProjectID':'" + ProjectId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    var Result = data.d;

                    var NoofProjects = Result[0]['NoofProjects'];
                    var Approved = Result[0]['Approved'];
                    var Pending = Result[0]['Pending'];
                    var RequisitionsSubmitted = Result[1]['RequisitionsSubmitted'];

                    $("#ContentPlaceHolder1_lblNoofProjects").html(NoofProjects);
                    $("#ContentPlaceHolder1_lblApproved").html(Approved);
                    $("#ContentPlaceHolder1_lblPending").html(Pending);
                    $("#ContentPlaceHolder1_lblReqSubmitted").html(RequisitionsSubmitted);

                    //return false;

                },

                error: function (response) {
                    var Res = response;
                    // return false;
                }
                //});

            });

        }

    </script>

    <%--<link href="../assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="//cdn.datatables.net/1.13.1/css/dataTables.bootstrap5.min.css" />--%>


</asp:Content>

