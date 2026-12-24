<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LandParcelwiseFinalValuation.aspx.cs" Inherits="APRR.Views.LandParcelwiseFinalValuation" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <%-- <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/1.13.1/css/jquery.dataTables.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdn.datatables.net/buttons/2.3.2/css/buttons.dataTables.min.css" />
    <link rel="stylesheet" type="text/css" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" />--%>


    <link href="../Styles/Datatables/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/font-awesome.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/fixedHeader.dataTables.min.css" rel="stylesheet" />

    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <%-- style for datatbale start only --%>
    <style>
        @media(max-width:420px){
            .dataTables_length{
                margin-top:50px;
            }
        }
        .dt-button.buttons-columnVisibility {
            background: #0f63ad !important;
            color: #fff !important;
        }

        .dt-button.active {
            background: #ccc !important;
            color: #111 !important;
        }



        button.dt-button {
            color: #111 !important;
            /*background: #fff !important;*/
            border: 1px solid #fff !important;
            padding: 0.3em !important;
            font-size: 1.5em !important;
            line-height: 0.6em !important;
            margin-right: 6px !important;
            margin-left: 0.123px !important;
            border-color: #ccc !important;
            cursor: pointer !important;
        }

        dt-button buttons columnVisibility {
            color: #111 !important;
            background: #fff !important;
        }

        /*div.dt-button-background {
            position: fixed;
        }*/

        button.dt-button i.fa-file-excel-o {
            color: green;
        }

        button.dt-button i.fa-file-pdf-o {
            color: red;
        }

        button.dt-button i.fa-file-text-o {
            color: blue;
        }

        button.dt-button i.fa-file-refresh-o {
            color: black;
        }
        /*button.dt-button i.fas fa-grid {
            color: black;
        }*/
        button.dt-button i.fa-th-large {
            color: black;
        }

        button.dt-button i.fa-th {
            color: steelblue;
        }
        /*fa th-large*/
        /*button.dt-button i.fa-caret-square-o-down {
            color: firebrick;
        }*/

        /*nagu changes*/
        #btnExcel {
            color: forestgreen;
            position: relative;
            top: 35px;
            z-index: 9999;
            left: 196px;
            padding: 4px 8px;
            border: 1px solid #ccc;
            /*background: #fff;*/
            font-size: 19px;
            line-height: 10px;
            margin-left: 5px;
        }

        .table tbody tr {
        }

        .dt-button-collection {
            max-height: 250px;
            overflow: auto !important;
            position: absolute !important;
        }

        .dt-buttons {
            position: absolute !important;
        }
    </style>
    <%-- style for datatbale end only --%>

    <style type="text/css">
        /*new button changes*/
        button.dt-button {
            background: transparent !important;
            border: none !important;
            /*padding: 10px !important;*/
            margin: 0px !important;
            line-height: 0px !important;
            height: 32px !important;
        }

            button.dt-button:not(:last-child) {
                border-right: 1px solid #918c8c !important;
            }


        div.dt-buttons {
            margin-left: 155px;
            border: 1px solid #918c8c;
            border-radius: 8px;
            background: transparent;
            /*padding: 0px 15px;*/
            line-height: 25px;
        }
        /*new  button changes*/
    </style>
    <style type="text/css">
        .text-left {
            text-align: left;
        }

        .text-right {
            text-align: right;
        }

        .table-bordered > :not(caption) > * > * {
            border-width: 1px 1px;
        }

        /*table.dataTable thead th {
            border-bottom: 1px solid #fff;
        }

        table.dataTable tbody tr:nth-child(even) {
            background-color: #f5f5f5 !important;
        }*/
        /*table.dataTable tbody tr:nth-child(odd)
       {
          background-color:#f1f1f1 !important;
       }*/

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
            min-width: 180px;
            max-width: 120px;
        }

        #tabledata thead tr th:nth-child(4) {
            width: 100px;
            min-width: 114px;
            max-width: 100px;
        }

        #tabledata thead tr th:nth-child(5) {
            width: 150px;
            min-width: 180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(6) {
            width: 150px;
            min-width: 180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(7) {
            width: 150px;
            min-width: 309px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(8) {
            width: 150px;
            min-width: 308px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(9) {
            width: 150px;
            min-width:  180px;
            max-width: 193px;
        }

        #tabledata thead tr th:nth-child(10) {
            width: 150px;
            min-width:  180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(11) {
            width: 150px;
            min-width:  180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(12) {
            width: 150px;
            min-width:  180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(13) {
            width: 150px;
            min-width:  180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(14) {
            width: 150px;
            min-width:  180px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(15) {
            width: 150px;
            min-width: 331px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(16) {
            width: 138px;
            min-width: 150px;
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

        .fa-grid-3:before, .fa-grid:before {
            content: "\e195";
        }

        .glyphicon-collapse-down:before { /**/
            font-family: 'Glyphicons Halflings';
        }

        .glyphicon-refresh:before { /**/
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

        /*.formmainheading {
            font-size: 20px !important;
            font-weight: 600 !important;
            margin-top: 0px;
        }*/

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
    <script type="text/javascript">
        $(document).ready(function () {
            $("#btnExcel").click(function () {
                $("#tabledata").table2excel({
                    filename: "DeterminationOfMarketValue.xls"
                    //name: "Excel",
                    //titleAttr: "Excel"
                });
            });
        });
    </script>

     <style type="text/css">
    .modal
    {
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
    .loading
    {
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
</style>


    <script type="text/javascript">
    function ShowProgress() {
        setTimeout(function () {
            debugger;
            var modal = $('<div />');
            modal.addClass("modal");
            $('body').append(modal);
            var loading = $(".loading");
            loading.show();
            var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
            var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
            loading.css({ top: top, left: left });
        }, 200);
    }
    
    $(document).ready(function () {

        //$("#ContentPlaceHolder1_btnSave").bind("click", function () {
        //    debugger;
        //    ShowProgress();
        //})
        $("#ContentPlaceHolder1_btnSubmit").bind("click", function () {
            debugger;
            ShowProgress();
        })
    });
</script>

    <%--<script type="text/javascript">

        $(function () {
            BindFinal();

        });

        function BindFinal() {

            //21 CRR00060 202212000107 PN202212240139 DD202212260077
            //5	Agriculture	CRR00069	202212000108	PN202212260140	DD202212260078
            //string DistID = "15", ProjectID = "CRR00003", RequisitionNo = "202212000001", PNID = "PN202212280001", DDID = "DD202212280001";
            var DistId = "15";
            var ProjectId = "CRR00003";
            var ReqNo = "202212000001";
            var PNID = "PN202212280001";
            var DDID = "DD202212280001";
           
          
            //var objfinal = {
            //    DistId: DistId, ProjectId: ProjectId,
            //    ReqNo: ReqNo, PNID: PNID, DDID: DDID,
            //};

            $.ajax({
                type: "POST",
                url: "NewJqueryTable.aspx/GetFinalValDetails",
                //data: "{'DistID':'" + JSON.stringify(DistId) + "','ProjectID':'" + JSON.stringify(ProjectId) + "','RequisitionNo':'" + JSON.stringify(ReqNo) + "','PNID':'" + JSON.stringify(PNID) + "','DDID':'" + JSON.stringify(DDID) + "'}",
                data: "{'DistID':'" + DistId + "','ProjectID':'" + ProjectId + "','RequisitionNo':'" + ReqNo + "','PINID':'" + PNID + "','DDID':'" + DDID + "'}",
                //data: '{objFinal: ' + JSON.stringify(Final) + '}',
                //data: '{objFinal: ' + JSON.stringify(Final) + '}',
                //data: JSON.stringify(objfinal),
                //data1:JSON.parse(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    debugger;
                    var Result = data.d;
                    //var rsfuntion = BindFinal();
                    var table = $("[id*=tabledata]").DataTable({
                        //$("#tabledata]").DataTable(
                        //ajax:jQuery.parseJSON(Result),
                        bLengthChange: true,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: false,
                        serverSide:'true',
                        deferRender: 'true',
                        bPaginate: true,
                        dom: 'Bfrtip',
                        dom: 'Blfrtip',
                        stateSave: true,
                        fixedHeader: true,
                        data: Result,
                        select: true,
                        data:Result,
                        //ajax:'data',
                        fixedHeader:
                            {
                                header: true
                            },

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
                                text: '<i class="fa fa-copy"></i>',
                                titleAttr: 'Copy'
                            },

                             {
                                 extend: 'copyHtml5',
                                 text: '<i class="fa fa-refresh" id="btnrefresh"></i>',
                                 titleAttr: 'Refresh',

                                
                             },
                             //$('#btnrefresh').on('click',function(){
                             //    tabledata.ajax.reload();
                             //}),









                    {
                        extend: 'excelHtml5',
                        title: 'Determination of Market Value',
                        text: '<i class="fa fa-file-excel-o"></i>',
                        titleAttr: 'Excel',
                        filename: 'Determination of Market Value',
                        customize: function ( xlsx ){
                            var sheet = xlsx.xl.worksheets['sheet1.xml'];

                            // jQuery selector to add a border
                            $('row c[r*="10"]', sheet).attr( 's', '25' );
                        },
                        "oSelectorOpts": { filter: 'applied', order: 'current' },
                        exportOptions: {
                            modifier: {
                                page: 'all'
                            },
                            format: {
                                header: function (data, columnIdx) {

                                    if (columnIdx == 0) {
                                        return 'SNO';
                                    }
                                    if (columnIdx == 1) {
                                        return 'RSNo';
                                    }
                                    else if (columnIdx == 2) {
                                        return 'Name Address Intrested Persons';
                                    }
                                    else if (columnIdx == 3) {
                                        return 'Extent Under LA Accress';
                                    }
                                    else if (columnIdx == 4) {
                                        return 'Market Value per Acres  (DeterMined as Provided Under Section 26) (in Rs.)';
                                    }
                                    else if (columnIdx == 5) {
                                        return 'Total Market Value of the  Property (Col 4x5) (in Rs.)';
                                    }
                                    else if (columnIdx == 6) {
                                        return 'Factor Value As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014 (in Rs.)';
                                    }
                                    else if (columnIdx == 7) {
                                        return 'Amount Allowed for Trees, Houses or any  other immovable things (Determined as Provided  under Section 29 (in Rs.)';
                                    }
                                    else if (columnIdx == 8) {
                                        return 'Amount Allowed for Structure (in Rs.)';
                                    }
                                    else if (columnIdx == 9) {
                                        return 'Amount Allowed for Crops  (in Rs.)';
                                    }
                                    else if (columnIdx == 10) {
                                        return 'Amount Allowed for Damages (in Rs.)';
                                    }
                                    else if (columnIdx == 11) {
                                        return 'Amount Allowed for Tenant (in Rs.)';
                                    }
                                    else if (columnIdx == 12) {
                                        return 'Compensation for the Property (7+8+9+10+11+12) (in Rs.)';
                                    }
                                    else if (columnIdx == 13) {
                                        return 'Solatium U/s 30(1) of LA RR Act 2013 (100% on Col.No.10) (in Rs.)';
                                    }
                                    else if (columnIdx == 14) {
                                        return '12% Additional Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013 (in Rs.)';
                                    }
                                    else if (columnIdx == 15) {
                                        return 'Total Compensition (in Rs.)';
                                    }
                                    else {
                                        return data;
                                    }
                                }
                            }
                        }
                    },
                        {
                            extend: 'colvis',
                            text: '<i class="fa fa-caret-square-o-down"></i>',
                            titleAttr: 'Columns',
                            scrollx: true,
                        },

                {

                    //
                    text: '<i class="fa fa-toggle-down" id="btnpagination"></i>',
                    titleAttr: 'Pagination',
                    //Paginate: false,
                    //paging: false,
                    //ordering: false,
                    //info: false,
                    action: function (e, dt, node, config) {

                        Paginate: false;
                        Paging: false;
                        ordering: false;
                    }

                    //scrollx: true,

                },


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


       


    </script>--%>
    <%--  <script type="text/javascript">
        $(document).ready(function () {

            $('#tabledata').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Data Found",
                    bSort: false,
                },
                
                //bPaginate: true,
               
            });
            $('#btnExcel').css("display", "none");

        });



    </script>--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hdnStatus" runat="server" />
    <asp:HiddenField ID="hdnIDK" runat="server" />
    <asp:HiddenField ID="hdnProjectID" runat="server" />

    <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>

    <section class="contact-box">
        <div class="container">
            <div class="card-style1 mt-3">
                <h5 class="formmainheading" style="text-align: center;">Determination of Market Value - 

                     <asp:Label ID="lblLandParcel" runat="server"></asp:Label> &nbsp;
                    &nbsp;&nbsp;&nbsp;
                     (<asp:Label ID="lblAGNonAG" runat="server"></asp:Label> Land)
                </h5>
               
                     
                <div class="row">
                    <%--<div class="col-sm-3">
                        <label>District<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                        
                    </div>--%>
                    <asp:HiddenField ID="hdnDistID" runat="server"></asp:HiddenField>
                    <asp:Label ID="lblOptions" runat="server" Visible="false"></asp:Label>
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
                        <%--<asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>--%>
                        <asp:TextBox ID="txtSurveyNo" ReadOnly="true" CssClass="form-control"  runat="server"></asp:TextBox>
                    </div>
                </div>
                <div class="row">
                    <div class="float-end" style="margin-bottom:10px">
                        <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" style="margin-right:15px"/>
                        
                        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Confirm Market Value" OnClick="btnSubmit_Click"   />
                    </div>
                </div>
                
                <%--<div class="row">
                    <div class="col-sm-3">
                    </div>
                </div>--%>
                <div class="row">
                    <div class="col-xl-12">
                        <div class="table-responsive">
                            <%-- <asp:UpdatePanel ID="up1" runat="server">
                                <ContentTemplate>--%>
                            <%--<button id="btnExcel" title="Excel" style="color: forestgreen;"><i class='fa fa-file-excel-o'></i></button>--%>
                            <%-- <button id="toggle" title="Toggle" style="color: forestgreen;"><i class='fa fa-circle-o-notch'></i></button>--%>
                            <%--   <button id="btnRefresh" title="Refresh" onclick="BindFinal()" style="color: forestgreen;"><i class='fa fa-circle-o-notch'></i></button>--%>
                            <%--  </ContentTemplate>
                                
                            </asp:UpdatePanel>--%>
                            <table id="tabledata" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                <thead>

                                    <tr>
                                        <th class="text-center sorting sorting_asc">S.No</th>
                                        <th class="text-center sorting sorting_asc">RSNo</th>
                                        <th class="text-center sorting sorting_asc">Name Address Intrested Persons</th>
                                        <th class="text-center sorting sorting_asc">Extent Under LA In Acres</th>
                                        <th class="text-center sorting sorting_asc">Market Value per Acres  (DeterMined as Provided Under Section 26) (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Total Market Value of the  Property (Col 4x5) (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Factor Value As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014 (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Amount Allowed for Trees, Houses or any  other immovable things (Determined as Provided  under Section 29) (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Amount Allowed for Structure (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Amount Allowed for Crops  (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Amount Allowed for Damages (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Amount Allowed for Tenant (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Compensation for the Property  (in Rs.) (7+8+9+10+11+12)</th>
                                        <th class="text-center sorting sorting_asc">Solatium U/s 30(1) of LA RR Act 2013 (100% on Col.No.10) (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">12% Additional Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013 (in Rs.)</th>
                                        <th class="text-center sorting sorting_asc">Total Compensition (in Rs.) (13+14+15)</th>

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
                                </thead>

                            </table>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </section>
    <script src="SeS/Ajaxfunctions.js"></script>
   

    <script type="text/javascript">

        $(function () {
            BindFinal();

        });

        function BindFinal() {
            //ddlDistrict ddlProjectName ddlReqNo ddlPN ddlDDID
            //lblDistID
            debugger;
            var DistId = $('#ContentPlaceHolder1_hdnDistID').val(); //$('#ContentPlaceHolder1_ddlDistrict').val();
            var ProjectId = $('#ContentPlaceHolder1_ddlProjectName').val();
            var ReqNo = $('#ContentPlaceHolder1_ddlReqNo').val();
            var PNID = $('#ContentPlaceHolder1_ddlPN').val();
            var DDID = $('#ContentPlaceHolder1_ddlDDID').val();
            var Survey = $('#ContentPlaceHolder1_txtSurveyNo').val();
            var AGNonAG = $('#ContentPlaceHolder1_lblAGNonAG').text();

            $.ajax({
                type: "POST",
                url: "LandParcelwiseFinalValuation.aspx/GetFinalValDetails",
                //data: "{'DistID':'" + JSON.stringify(DistId) + "','ProjectID':'" + JSON.stringify(ProjectId) + "','RequisitionNo':'" + JSON.stringify(ReqNo) + "','PNID':'" + JSON.stringify(PNID) + "','DDID':'" + JSON.stringify(DDID) + "'}",
                data: "{'DistID':'" + DistId + "','ProjectID':'" + ProjectId + "','RequisitionNo':'" + ReqNo + "','PINID':'" + PNID + "','DDID':'" + DDID + "','Land_Parcel_SurveyNo':'" + Survey + "','LandType':'" + AGNonAG + "'}",
                //data: '{objFinal: ' + JSON.stringify(Final) + '}',
                //data: JSON.stringify(objfinal),
                //data1:JSON.parse(data),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    //var rsfuntion = BindFinal();
                    var table = $('#tabledata').DataTable({
                        //$("#tabledata]").DataTable(
                        //data: JSON.stringify(response.d),
                        //data:jQuery.parseJSON(response.d),
                        bLengthChange: true,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: false,
                        data: Result,
                        processing: true,
                        bPaginate: true,
                        dom: 'Bfrtip',
                        dom: 'Blfrtip',


                        columns: [
                                        { 'data': 'Sno', 'className': 'text-center' },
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
                        //order: [[1, 'asc']],

                        buttons: [
                            {
                                extend: 'copyHtml5',
                                text: '<i class="fa fa-copy"></i>',
                                titleAttr: 'Copy'
                            },


                             {

                                 text: '<i class="fa fa-refresh" id="btnrefresh"></i>',
                                 titleAttr: 'Refresh',


                             },



                        {
                            extend: 'excelHtml5',
                            title: 'Determination of Market Value',
                            text: '<i class="fa fa-file-excel-o"></i>',
                            titleAttr: 'Excel',
                            customize: function( xlsx, row ) {
                                var sheet = xlsx.xl.worksheets['sheet1.xml'];
                                $('row B[r^="B3"]', sheet).attr( 's', 57);
                            },
                            "oSelectorOpts": { filter: 'applied', order: 'current' },
                            exportOptions: {
                                modifier: {
                                    page: 'all'
                                },
                                format: {
                                    header: function (data, columnIdx) {

                                        if (columnIdx == 0) {
                                            return 'S.No';
                                        }
                                        if (columnIdx == 1) {
                                            return 'RSNo';
                                        }
                                        else if (columnIdx == 2) {
                                            return 'Name Address Intrested Persons';
                                        }
                                        else if (columnIdx == 3) {
                                            return 'Extent Under LA In Acres';
                                        }
                                        else if (columnIdx == 4) {
                                            return 'Market Value per Acres  (DeterMined as Provided Under Section 26) (in Rs.)';
                                        }
                                        else if (columnIdx == 5) {
                                            return 'Total Market Value of the  Property (in Rs.) (Col 4x5)';
                                        }
                                        else if (columnIdx == 6) {
                                            return 'Factor Value As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014 (in Rs.)';
                                        }
                                        else if (columnIdx == 7) {
                                            return 'Amount Allowed for Trees, Houses or any  other immovable things (Determined as Provided  under Section 29) (in Rs.)';
                                        }
                                        else if (columnIdx == 8) {
                                            return 'Amount Allowed for Structure (in Rs.)';
                                        }
                                        else if (columnIdx == 9) {
                                            return 'Amount Allowed for Crops  (in Rs.)';
                                        }
                                        else if (columnIdx == 10) {
                                            return 'Amount Allowed for Damages (in Rs.)';
                                        }
                                        else if (columnIdx == 11) {
                                            return 'Amount Allowed for Tenant (in Rs.)';
                                        }
                                        else if (columnIdx == 12) {
                                            return 'Compensation for the Property (in Rs.) (7+8+9+10+11+12)';
                                        }
                                        else if (columnIdx == 13) {
                                            return 'Solatium U/s 30(1) of LA RR Act 2013 (100% on Col.No.10) (in Rs.)';
                                        }
                                        else if (columnIdx == 14) {
                                            return '12% Additional Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013 (in Rs.)';
                                        }
                                        else if (columnIdx == 15) {
                                            return 'Total Compensition (in Rs.) (13+14+15)';
                                        }
                                        else {
                                            return data;
                                        }
                                    }
                                }
                            }
                        },
                        {
                            //extend: 'csvHtml5',

                            text: '<i class="fa fa-toggle-down"  id="btnpaginationshow"></i>',
                            className: 'Show',
                            titleAttr: 'Show Pagination',
                        },
                          {
                              className: 'Hide',
                              text: '<i class="fa fa-toggle-up"   id="btnpaginationhide"></i>',
                              titleAttr: 'Hide Pagination',

                          },
                        {

                            extend: 'colvis',
                            //text: '<i class="fa fa-caret-square-o-down"></i>',
                            //text: '<i class="fas fa-grid"></i>',
                            text: '<i class="fa fa-th"></i>',
                            titleAttr: 'Columns',


                        }




                        ]

                    });
                    var oSettings;
                    debugger;

                    $('#btnrefresh').on('click', function () {

                        if ($.fn.dataTable.isDataTable('#tabledata')) {
                            $('#tabledata').DataTable().destroy();
                            //$('#tabledata').DataTable().fnDestroy();
                        }
                        //$("<option value='0' selected>--ALL--</option>").appendTo("#ddlProject");
                        //$("<option value='0' selected>--ALL--</option>").appendTo("#ddlDistrict");
                        BindFinal();
                        //table.ajax.reload();
                        //table.ajax.reload();
                        ////BindFinal();
                        //$(".tbldtcls").DataTable().ajax.reload();
                        ////window.location.href = "NewJqueryTable.aspx";
                        ////var tableActive = $('#tabledata').DataTable();
                        //var jqtable = $("[id*=tabledata]").DataTable();
                        //jqtable.ajax.reload();
                        //BindFinal();
                        //
                    });
               

                    //$('#btnpaginationoff').on('click', function () {

                    //    paging: false;
                    //}),
                    //var oTable; //global variable to hold reference to dataTables
                    //var oSettings; //global variable to hold reference to dataTables settings

                    //$(document).ready(function(){
                    //    table=$('#tabledata').DataTable( {
                    //        "bSort": false,
                    //        "pagingType": "full_numbers",
                    //        "dom": 'T<"clear">lfrtip',
                    //    }); //store reference of your table in oTable
                    oSettings = table.settings(); //store its settings in oSettings
                    // });

                    $('#btnpaginationshow').on('click', function () {
                        oSettings[0]._iDisplayLength = oSettings[0].fnRecordsTotal();
                        //set display length of dataTables settings to the total records available
                        table.draw();  //draw the table
                    });
                    $('#btnpaginationhide').on('click', function () {
                        oSettings[0]._iDisplayLength = 1;
                        //set display length of dataTables settings to the total records available
                        table.draw();  //draw the table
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



    <%--<script type="text/javascript">

        //$(function () {
        //    Docdetails();

        //});
       
        function GetMVDetails(resultobj) {//fun start
            
            var Result = Ajaxfunctioncall("LandParcelwiseFinalValuation.aspx", "GetMVCurentDetails", "dailyobjjson", resultobj);
            var succ_msg = "";
            if (Result != '[]') {
                if (Result.d == "") {
                }
                else {
                    succ_msg = JSON.parse(Result.d);
                    //var Response = Result.d;
                    //var rsfuntion = BindFinal();
                    var table = $('#tabledata').DataTable({

                        bLengthChange: true,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: false,
                        data: succ_msg,
                        processing: true,

                        bPaginate: true,
                        dom: 'Bfrtip',
                        dom: 'Blfrtip',


                        columns: [
                                       { 'data': 'IDK', 'className': 'text-center' },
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

                                 text: '<i class="fa fa-refresh" id="btnrefresh"></i>',
                                 titleAttr: 'Refresh',


                             },


                             {

                                 text: '<i class="fa fa-copy" id="btnchange"></i>',
                                 titleAttr: 'Change',


                             },

                        ]

                    });
                    debugger;

                    $('#btnrefresh').on('click', function () {
                        //if ($.fn.dataTable.isDataTable('#tabledata'))
                        //{
                        //    $('#tabledata').DataTable().destroy();
                        if ($.fn.dataTable.isDataTable('#tabledata')) {
                            $('#tabledata').DataTable().destroy();
                            //$('#tabledata').DataTable().fnDestroy();
                        }
                        Docdetails();
                        //}

                        //else
                        //{
                        //$('#tabldata tbody').empty();
                        //GetMVDetails();
                        //}
                        //if ($.fn.dataTable.isDataTable('#tabledata')) {
                        //    $('#tabledata').DataTable().destroy();
                        //    //$('#tabledata').DataTable().fnDestroy();
                        //}
                        //$('#tabledata').DataTable().destroy();
                        //$('#tabledata').dataTable().fnReloadAjax();
                        //table.ajax.reload();
                        //table.ajax.reload();
                        //BindFinal();
                        //$(".tbldtcls").DataTable().ajax.reload();
                        //window.location.href = "NewJqueryTable.aspx";
                        //var tableActive = $('#tabledata').DataTable();
                        //var jqtable = $('#tabledata').DataTable();
                        //jqtable.ajax.reload();
                        //
                    }),
                     $('#btnchange').on('click', function () {
                         //table.cells(4, 2).data('XXX');
                         var data = table.row($(this).parents('tbody').data('Newcoulmn'));
                         data[0].cells(4, 2).data('XXX');
                     });

                    table.on('order.dt search.dt', function () {
                        let i = 1;

                        table.cells(null, 0, { search: 'applied', order: 'applied' }).every(function (cell) {
                            this.data(i++);
                        });
                    }).draw();

                    //},

                    //error: function (response) {
                    //    var Res = response;

                    //}


                    //});
                }


            }





        }
        debugger;
        function Docdetails() {
            //DistID ProjectID RequisitionNo PNID DDID            

            //var DistId = "15";
            //var ProjectId = "CRR00003";
            //var ReqNo = "202212000001";
            //var PNID = "PN202212280001";
            //var DDID = "DD202212280001";
            var DistId = $('#ContentPlaceHolder1_ddlDistrict').val();
            var ProjectId = $('#ContentPlaceHolder1_ddlProjectName').val();
            var ReqNo = $('#ContentPlaceHolder1_ddlReqNo').val();
            var PNID = $('#ContentPlaceHolder1_ddlPN').val();
            var DDID = $('#ContentPlaceHolder1_ddlDDID').val();
            var Survey = $('#ContentPlaceHolder1_ddlSurveyNo').val();

            var resultobj = {};
            resultobj.DistID = "15";
            resultobj.ProjectID = "CRR00003";
            resultobj.RequisitionNo = "202212000001";
            resultobj.PNID = "PN202212280001";
            resultobj.DDID = "DD202212280001";
            GetMVDetails(resultobj);





        }

    </script>--%>
</asp:Content>
