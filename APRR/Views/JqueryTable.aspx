<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="JqueryTable.aspx.cs" Inherits="APRR.Views.JqueryTable" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.1/css/jquery.dataTables.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.2/css/buttons.dataTables.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" />


    <%--  <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/5.2.0/css/bootstrap.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.1/css/dataTables.bootstrap5.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.2/css/buttons.bootstrap5.min.css" />--%>

    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <style type="text/css">
        .text-left {
            text-align: left;
        }

        .text-right {
            text-align: right;
        }

        /*#tabledata thead tr th:nth-child(0) {
            width: 30px;
            min-width: 30px;
            max-width: 30px;
        }*/

        #tabledata thead tr th:nth-child(1) {
            width: 50px;
            min-width: 50px;
            max-width: 50px;
        }

        #tabledata thead tr th:nth-child(2) {
            width: 100px;
            min-width: 90px;
            max-width: 100px;
        }

        #tabledata thead tr th:nth-child(3) {
            width: 120px;
            min-width: 154px;
            max-width: 120px;
        }

        #tabledata thead tr th:nth-child(4) {
            width: 100px;
            min-width: 100px;
            max-width: 100px;
        }

        #tabledata thead tr th:nth-child(5) {
            width: 150px;
            min-width: 258px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(6) {
            width: 150px;
            min-width: 170px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(7) {
            width: 150px;
            min-width: 290px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(8) {
            width: 150px;
            min-width: 270px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(9) {
            width: 150px;
            min-width: 193px;
            max-width: 193px;
        }

        #tabledata thead tr th:nth-child(10) {
            width: 150px;
            min-width: 193px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(11) {
            width: 150px;
            min-width: 193px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(12) {
            width: 150px;
            min-width: 193px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(13) {
            width: 150px;
            min-width: 193px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(14) {
            width: 150px;
            min-width: 200px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(15) {
            width: 150px;
            min-width: 309px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(16) {
            width: 138px;
            min-width: 138px;
            max-width: 138px;
        }


        .pdfHtml5 {
            color: red;
        }

        .fixed-table-footer {
            border-top: 0px solid #0f63ad !important;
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
            background: #003f6f !important;
            color: #fff !important;
        }

        .iheading {
            position: absolute;
            font-weight: bold;
            color: #0f63ad;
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
                    padding: 0.925rem 1.875em;
                    line-height: 22px;
                }

                    nav > div ul ul li a:before {
                        top: 6px;
                    }

        .table thead tr th {
            background-color: #003f6f !important;
            color: #fff !important;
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
            font-size: 15px;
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

        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #fffffff2 !important;
        }
    </style>


    <%-- style for datatbale only --%>
    <style>
        button.dt-button {
            color: #111 !important;
            background: #fff !important;
            border: 1px solid #fff !important;
            padding: 0.3em !important;
            font-size: 1.5em !important;
            line-height: 0.6em !important;
            margin-right: 0px !important;
            margin-left: 0.123px !important;
            border-color: #ccc !important;
            cursor: pointer !important;
        }

            button.dt-button i.fa-file-excel-o {
                color: green;
            }

            button.dt-button i.fa-file-pdf-o {
                color: red;
            }

            button.dt-button i.fa-file-text-o {
                color: blue;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hdnStatus" runat="server" />
    <asp:HiddenField ID="hdnIDK" runat="server" />
    <asp:HiddenField ID="hdnProjectID" runat="server" />
    <section class="contact-box" style="background: #e5e5e5;">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center;">Determination of Market Value</h5>
                <div class="row">
                    <div class="col-sm-3">
                        <label>District<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>PN ID<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Survey No<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <br />
                <br />
                <div class="row">
                    <div class="col-xl-12">
                     
                        <div class="table-responsive">
                            <table id="tabledata" class="table table-bordered table hover" style="width: 100%">
                                <thead>

                                    <tr>
                                        <th>S.No</th>

                                        <th>RSNo</th>

                                        <th>Name Address Intrested Persons</th>

                                        <th>Extent Under LA Accress</th>

                                        <th>Market Value per Acres  (DeterMined as Provided Under Section 26) (in Rs.)</th>

                                        <th>Total Market Value of the  Property (Col 4x5) (in Rs.)</th>

                                        <th>Factor Value As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014 (in Rs.)</th>

                                        <th>Amount Allowed for Trees, Houses or any  other immovable things (Determined as Provided  under Section 29 (in Rs.)</th>

                                        <th>Amount Allowed for Structure (in Rs.)</th>
                                        <th>Amount Allowed for Crops  (in Rs.)</th>

                                        <th>Amount Allowed for Damages (in Rs.)</th>

                                        <th>Amount Allowed for Tenant (in Rs.)</th>

                                        <th>Compensation for the Property (7+8+9) (in Rs.)</th>

                                        <th>Solatium U/s 30(1) of LA RR Act 2013 (100% on Col.No.10) (in Rs.)</th>

                                        <th>12% Additional Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013 (in Rs.)</th>

                                        <th>Total Compensition (in Rs.)</th>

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
                                        <th>13</th>
                                        <th>14</th>
                                        <th>15</th>
                                        <th>16(13+14+15)</th>

                                    </tr>
                                </thead>

                            </table>
                        </div>
                        
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script type="text/javascript" src="https://code.jquery.com/jquery-3.5.1.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/1.13.1/js/jquery.dataTables.min.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/buttons/2.3.2/js/dataTables.buttons.min.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/jszip/3.1.3/jszip.min.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
    <script type="text/javascript" src="https://cdn.datatables.net/buttons/2.3.2/js/buttons.html5.min.js"></script>

   


    <script type="text/javascript">
        $(function () {

            BindFinal();
        });
        $("#exportExcel").click(function () {
            $('<table>')
            .append(
                 $("#tabledata thead").html()
             )
             .append(
                $("#tabledata").DataTable().$('tr').clone()
             )
             .table2excel({
                 exclude: "",
                 name: "casting",
                 filename: "ExportedData.xls"
             });
        });
        debugger;
        function BindFinal() {

            //var DistId = $("#ddlDistrict").val();
            //var ProjectId = $("#ddlProject").val();
            //string DistID = "7", ProjectID = "CRR00034", RequisitionNo = "202212000049", PNID = "PN202212100075", DDID = "DD202212120006";
            //string DistID = "5", ProjectID = "CRR00048", RequisitionNo = "202212000073", PNID = "PN202212120095", DDID = "DD202212120020";
            var DistId = "5";
            var ProjectId = "CRR00048";
            var ReqNo = "202212000073";
            var PNID = "PN202212120095";
            var DDID = "DD202212120020";
            //var DistId = "7";
            //var ProjectId = "CRR00034";
            //var ReqNo = "202212000049";
            //var PNID = "PN202212100075";
            //var DDID = "DD202212120006";


            debugger;
            $.ajax({
                type: "POST",
                url: "JqueryTable.aspx/GetFinalValDetails",
                data: "{'DistID':'" + DistId + "','ProjectID':'" + ProjectId + "','RequisitionNo':'" + ReqNo + "','PINID':'" + PNID + "','DDID':'" + DDID + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    var Result = data.d;
                    var table = $("[id*=tabledata]").DataTable(
                    //$("#tabledata]").DataTable(
                 {
                     bLengthChange: false,
                     lengthMenu: [[5, 10, -1], [5, 10, "All"]],
                     bFilter: true,
                     bSort: false,
                     bPaginate: true,
                     dom: 'Bfrtip',
                     data: data.d,

                     columns: [
                                     { 'data': 'RSNo', 'className': 'text-center' },
                                    { 'data': 'RSNo', 'className': 'text-center' },
                                    { 'data': 'Name_Address_IntrstedPersion', 'className': 'text-left' },
                                    { 'data': 'Extent_Under_LA_Accress', 'className': 'text-right' },
                                    { 'data': 'Market_Value_Acre', 'className': 'text-right' },
                                    { 'data': 'Total_Market_Value', 'className': 'text-right' },
                                    { 'data': 'Factor_Value', 'className': 'text-right' },
                                    { 'data': 'Amount_Allowed_Trees', 'className': 'text-right' },
                                    { 'data': 'Amount_Allowed_Structure', 'className': 'text-right' },
                                    { 'data': 'Amount_Allowed_Crops', 'className': 'text-right' },
                                    { 'data': 'Amount_Damages', 'className': 'text-right' },
                                    { 'data': 'Amount_Tenant', 'className': 'text-right' },
                                    { 'data': 'Compensition_Property', 'className': 'text-right' },
                                    { 'data': 'Solatium', 'className': 'text-right' },
                                    { 'data': 'Additional_Market_Values_12_Percentage', 'className': 'text-right' },
                                    { 'data': 'Total_Compensition', 'className': 'text-right' }
                     ],
                     order: [[1, 'asc']],

                     buttons: [
                         {
                             extend: 'copyHtml5',
                             text: '<i class="fa fa-files-o"></i>',
                             titleAttr: 'Copy'
                         },
                         {
                             extend: 'excelHtml5',
                             text: '<i class="fa fa-file-excel-o"></i>',
                             title: 'Determination of Market Value',
                             titleAttr: 'Excel',
                             //exportOptions: {
                             //    columns: [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]

                             //}

                         },

                         {
                          extend: 'csvHtml5',
                           text: '<i class="fa fa-file-text-o"></i>',
                           titleAttr: 'CSV'
                       },
                         {
                             extend: 'pdfHtml5',
                             text: '<i class="fa fa-file-pdf-o"></i>',
                             titleAttr: 'PDF'
                         }
                     ]

                 });

                    table.on('order.dt search.dt', function () {
                        let i = 1;

                        table.cells(null, 0, { search: 'applied', order: 'applied' }).every(function (cell) {
                            this.data(i++);
                        });
                    }).draw();

                },

                error: function (response) {
                    var Res = response;

                }


            });

        }
    </script>

</asp:Content>

