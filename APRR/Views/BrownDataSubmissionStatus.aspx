<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataSubmissionStatus.aspx.cs" Inherits="APRR.Views.BrownDataSubmissionStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <%--  <link href="../Styles/Datatables/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/font-awesome.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/fixedHeader.dataTables.min.css" rel="stylesheet" />--%>


    <style type="text/css">
        @media(max-width:996px) {
            .mb-width {
                width: 100% !important;
            }
            /*.menu-wrap nav{
                margin-top:32px;

            }
                .menu-wrap nav span {
                    margin-top: 37px;
                }*/
        }

        a {
            text-decoration: none !important;
        }

        .viewempty {
            text-decoration: underline !important;
        }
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
    <style>
        .dt-button.buttons-columnVisibility {
            background: #0f63ad !important;
            color: #fff !important;
        }

        .dt-button.active {
            background: #ccc !important;
            color: #111 !important;
        }

        /*table.dataTable tbody tr {
            background-color: white;
        }*/

        .dataTable thead th {
            border-bottom: 1px solid #fff;
        }

        button.dt-button {
            color: #111 !important;
            /*background: #fff !important;*/
            /*border: 1px solid #fff !important;*/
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

        button.dt-button i.fa fa-text-o {
            color: black;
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

        button.dt-button i.fa-caret-square-o-down {
            color: firebrick;
        }

        button.dt-button i.fa-th {
            color: black;
        }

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

        /*.table tbody tr {
        }*/

        .dt-button-collection {
            max-height: 250px;
            overflow: auto !important;
            position: absolute !important;
        }

        .dt-buttons {
            position: absolute !important;
        }

        table.dataTable thead th, table.dataTable thead td {
            border-bottom: 1px solid #fff;
        }
    </style>
    <%-- style for datatbale end only --%>
    <style type="text/css">
        .text-left {
            text-align: left;
        }

        .text-right {
            text-align: right;
        }
        /*.dataTable thead th {
            border-bottom: 1px solid #fff;
        }*/
        /*.dataTable thead th {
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
        .table-bordered > :not(caption) > * > * {
            border-width: 1px 1px;
        }

        /*#tabledata thead tr th:nth-child(1) {
            width: 50px;
            min-width: 145px;
            max-width: 145px;
        }

        #tabledata thead tr th:nth-child(2) {
            width: 100px;
            min-width: 106px;
            max-width: 100px;
        }

        #tabledata thead tr th:nth-child(3) {
            width: 120px;
            min-width: 154px;
            max-width: 120px;
        }

        #tabledata thead tr th:nth-child(4) {
            width: 100px;
            min-width: 184px;
            max-width: 184px;
        }

        #tabledata thead tr th:nth-child(5) {
            width: 150px;
            min-width: 184px;
            max-width: 184px;
        }

        #tabledata thead tr th:nth-child(6) {
            width: 230px;
            min-width: 230px;
            max-width: 230px;
        }

        #tabledata thead tr th:nth-child(7) {
            width: 150px;
            min-width: 187px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(8) {
            width: 150px;
            min-width: 210px;
            max-width: 160px;
        }

        #tabledata thead tr th:nth-child(9) {
            width: 150px;
            min-width: 193px;
            max-width: 193px;
        }

            */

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



        button {
            height: 50px;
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
            width: 100% !important;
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

        /*@media (min-width: 769px) {
            .logo {
                min-height: 90px !important;
            }
        }*/
        /*@media (min-width: 769px) {
            .logo {
                min-height: auto !important;
            }
        }*/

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
            min-width: 250px;
        }

            nav > div ul ul li {
                font-size: 14px;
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

        .dataTable tbody tr td,
        .dataTable thead tr th {
            font-family: 'Poppins' !important;
            font-weight: 100 !important;
            font-size: 12px !important;
        }

        .dataTable thead tr td {
            color: #111 !important;
        }

        tr.odd {
            background: #f5f5f5 !important;
        }
        /*tr.even {
            background: #f9f9f9 !important;
        }*/

        .card-style1 {
            padding: 10px;
        }

        .form-control {
            margin-bottom: 10px;
        }

        nav > div > ul > li.menu-item-has-children > a {
            padding-right: 1.6rem;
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
            background-color: #fffff2 !important;
        }
    </style>
    <style type="text/css">
        .form-control {
            margin-bottom: 0px !important;
        }

        .header-left .menu-item-has-children ul li a {
            font-size: 13px !important;
        }



        .header-left .menu-item-has-children ul {
            margin-top: 2px;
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

        - @font-face {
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
            padding-top: 25px;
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
            width: 14.28%;
            padding: 5px;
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
            /*font-weight: 600;*/
            font-size: 30px;
            vertical-align: middle;
            color: #fff;
        }

        .card-text:last-child {
            margin-bottom: 0;
            color: #fff;
            font-size: 15px !important;
        }

        /*.bg-gradient-danger {
            background: -webkit-gradient(linear, left top, right top, from(#fd868b), to(#cb2e34)) !important;
            background: linear-gradient(to right, #fd868b, #cb2e34) !important;
        }*/

        .bg-gradient-info {
            background: -webkit-gradient(linear, left top, right top, from(#90caf9), color-stop(99%, #047edf)) !important;
            background: linear-gradient(to right, #90caf9, #047edf 99%) !important;
        }

        /*.bg-gradient-success {
            background: -webkit-gradient(linear, left top, right top, from(#9d67eb), to(#5b04db)) !important;
            background: linear-gradient(to right, #9d67eb, #5b04db) !important;
        }*/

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

        /*.fs-12 {
            font-size: 20px !important;
        }

        .fs-10 {
            font-size: 11px !important;
        }*/

        /*.card-img-holder .mb-5 {
            padding-bottom: 38px !important;
        }*/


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
            font-size: 18px;
        }

        .topbar-links li:first-child {
            font-size: 13px;
            line-height: 20px;
        }

        #lblUserName {
            font-size: 14px;
        }

        /*@media (min-width: 769px) {
            .logo {
                height: 90px !important;
                min-height: 90px !important;
                max-height: 90px !important;
            }
        }*/

        body {
            background: #e5e5e5;
        }

        .fixed-table-toolbar .columns label {
            padding: 3px 5px !important;
            font-size: 11px !important;
        }

        .export .dropdown-menu > li > a {
            padding: 3px 5px !important;
            font-size: 12px !important;
        }



        nav > div ul ul {
            min-width: 213px !important;
        }

        body {
            background-color: #fff !important;
        }

        /*.menu-wrap {
            display: none;
        }*/
        .menu-wrap nav {
            height: auto !important;
        }

        nav > div > ul > li {
            line-height: 1.875rem;
        }

        .paginate_button {
            color: #fff !important;
        }

        .paging_simple_numbers {
            background-color: #e0d4d4 !important;
            /*background-color: #003f6f !important;*/
            border-radius: 20px !important;
            padding: 2px !important;
        }

        .paginate_button.current {
            background-color: #fff !important;
        }

        .paginate_button {
            padding: 8px !important;
            line-height: 10px !important;
        }
        /*.paging_simple_numbers *,
       .paging_simple_numbers a {
        color: #fff !important;
       }*/
        .logo-info-bar-wrap {
            height: 115px;
        }

        .menu-wrap {
            background-color: #aba6a62b !important;
            margin-top: 0px;
            padding: 3px;
        }

        .header-right-btns {
            margin-top: 0px !important;
        }

        nav > div > ul > li {
            margin-right: 2px !important;
            background-color: #245076 !important;
            padding: 3px !important;
            border-radius: 5px !important;
        }

        .headertoggle i {
            font-size: 14px !important;
            background-color: #fff;
            padding: 3px;
            color: #245076;
            margin-right: 10px;
            border-radius: 20px;
            height: 20px;
            width: 20px;
            text-align: center;
        }
        #tabledata tfoot tr{
            background:#003f6f !important;
            color:#fff !important;
        }
    </style>




</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container">

        <div class="">

            <br />
            <div class="row blue-green-bg p-1 m-0">
                <div class="d-md-flex align-items-center justify-content-center newselectors" style="column-gap: 30px;">
                    <label class="text-white fs-16">Project Status Report</label>
                </div>
            </div>

            <div class="row">
                <div class="col-xl-12">
                    <div class="card">
                        <div class="card-body">
                            <div class="table-responsive">
                                <table id="tabledata" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                    <thead>
                                       <tr>
                                            <th rowspan="3">S.No</th>
                                            <th rowspan="3">Project</th>
                                            <th rowspan="3">Name of the LAO</th>
                                          
                                            <th rowspan="3">LAO User ID</th>
                                            <th colspan="4">New Requisitions</th>
                                            <th colspan="4">Brown Data Uploaded</th>
                                        </tr>
                                        <tr>
                                           <%-- <th colspan="2">Cases where LA Process is yet to be initiated</th>--%>
                                            <th colspan="2">Notifications between PN and Awards stage</th>
                                            <th colspan="2">Awards already passed</th>
                                            <th colspan="2">Notifications between PN and Awards stage</th>
                                            <th colspan="2">Awards already passed</th>
                                           <%-- <th colspan="2">Cases where LA Process is yet to be initiated</th>--%>
                                            </tr>
                                        <tr>
                                             <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>
                                            <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>

                                            <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>

                                            <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>

                                           <%-- <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>--%>
                                          <%--  <th colspan="1">Number</th>
                                            <th colspan="1">Extent</th>--%>
                                        </tr>
                                    </thead>
                                    <tbody>

                                    </tbody>
                                    <tfoot style="font-weight:bold">
                                        <tr>
                                            <th >Total</th>
                                            <th></th>
                                            <th></th><th></th>
                                            <%--<th></th>
                                             <th style="text-align:right;"></th>--%>
                                             <th></th>
                                             <th style="text-align:right;"></th>
                                             <th></th>
                                             <th style="text-align:right;"></th>
                                             <th></th>
                                             <th style="text-align:right;"></th>
                                             <th></th>
                                             <th style="text-align:right;"></th>

                                        </tr>
                                    </tfoot>
                                </table>

                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>


    </div>
    <style>
        i.nicon {
            background: #fff;
            color: indigo;
            border-radius: 50%;
            height: 20px;
            width: 20px;
            font-size: 10px;
            text-align: center;
            padding-top: 4px;
        }

        .box1 {
            border: 1px solid #ddd;
            border-radius: 10px;
        }

        .cardheading {
            padding: 8px;
            border-top-right-radius: 6px;
            border-top-left-radius: 6px;
            text-align: center;
            margin: 0px;
            font-weight: 100 !important;
            text-transform: uppercase;
        }

        .dflex1 {
            display: flex;
            justify-content: space-around;
            text-align: center;
            color: #fff;
            padding: 5px;
            /*background-color: #255e91;
                background-color: #9a55ff;*/
            /*background-color: #6ec362;*/
            background-color: #f37079 !important;
        }

        .d-flex2 {
            display: flex;
            justify-content: space-around;
            align-items: center;
        }

        .p10 {
            padding: 0px;
        }

        .d-flex2 table tbody tr td:first-child {
            width: 30%;
        }

        .d-flex2 table tbody tr td:last-child {
            width: 70%;
        }

        .d-flex2 table tbody tr:first-child td {
            font-weight: bold !important;
        }

        .d-flex2 table tbody tr td {
            text-align: center;
        }

        .d-flex2 div:first-child {
            border-bottom-left-radius: 6px;
            border-right: 1px solid #fff;
        }

        .d-flex2 div:last-child {
            border-bottom-right-radius: 6px;
        }

        .d-flex2 table tbody,
        .d-flex2 table tr,
        .d-flex2 table td {
            border-style: none !important;
        }

            .d-flex2 table tbody tr:first-child {
                border-bottom: 1px solid #fff !important;
            }

        /*.d-flex2 table tbody tr:first-child td:last-child,
                    .d-flex2 table tbody tr:last-child td:last-child {
                        border-left: 1px dashed #fff !important;
                    }*/

        .fa-pencil {
            font-size: 13px;
            background: #fff;
            border-radius: 50%;
            padding: 2px;
            height: 17px;
            width: 17px;
            color: #a272df;
        }

        .d-flex2 table tbody tr:first-child td {
            font-size: 15px !important;
        }

        .d-flex2 table tbody tr:last-child td {
            font-size: 17px !important;
        }

        .bg-gradient-primary1 {
            /*background-color: #245076 !important;*/
            background-color: #183d5c !important;
            color: #fff !important;
        }
    </style>

    <%-- <script src="../Styles/Ajaxfunctions.js"></script>--%>


    <script>
        $(function () {
            //  BindLabels();

            BindFinalDistrict();
        });
        function BindFinalDistrict() {
            debugger;
            $.ajax({

                url: "BrownDataSubmissionStatus.aspx/GetBrownDataSubStatus",
                type: "POST",
                //data: {},
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    // console(response);
                    debugger;
                    //alert(response.d[0]);
                    // var i = 0;
                    var Result = response.d;

                    //var rsfuntion = BindFinal();
                    //if (!$.fn.dataTable.isDataTable('#tabledata')) {

                    var table = $('#tabledata').DataTable({

                        bLengthChange: true,
                        lengthMenu: [[ 10, 15, 20, 25, -1], [ 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: true,
                        data: Result,

                        //columns: [
                        //                { 'data': 'SNO', 'className': 'text-center' },
                        //                { 'data': 'ProjectName', 'className': 'text-left' },
                        //                { 'data': 'AgentDeptName', 'className': 'text-left' },
                        //                { 'data': 'DepartmentName', 'className': 'text-left' },
                        //                { 'data': 'CategoryName', 'className': 'text-left' },
                        //                { 'data': 'AuthorizedPersonName', 'className': 'text-left' },
                        //                { 'data': 'Email', 'className': 'text-left' },
                        //                { 'data': 'Mobile', 'className': 'text-center' },
                        //                { 'data': 'Status', 'className': 'text-left' }

                        //],

                        bPaginate: true,
                        dom: 'Bfrtip',
                        dom: 'Blfrtip',

                        columns: [
                                              { 'data': 'SNO', 'className': 'text-center' },
                                              { 'data': 'ProjectName', 'className': 'text-left'},
                                              { 'data': 'NameOFLAO', 'className': 'text-left'},
                                            
                                              { 'data': 'LAOUserID', 'className': 'text-left'},
                                              { 'data': 'PNBTAwarsdStageNumber', 'className': 'text-center'},
                                              { 'data': 'PNBTAwarsdStageExtent', 'className': 'text-right'},
                                              { 'data': 'AwardsAlreadyPassedNumber', 'className': 'text-center'},
                                              { 'data': 'AwardsAlreadyPassedExtent', 'className': 'text-right'},
                                              { 'data': 'BrownDataUploadedNumber', 'className': 'text-center'},
                                              { 'data': 'BrownDataUploadedExtent', 'className': 'text-right'},
                                              { 'data': 'BrownDataUploadedNumber1', 'className': 'text-center'},
                                              { 'data': 'BrownDataUploadedExtent2', 'className': 'text-right' }

                                              //{ 'data': 'BrownDataUploadedNumber3', 'className': 'text-center' },
                                              //{ 'data': 'BrownDataUploadedExtent4', 'className': 'text-right' }

                                                //{ 'data': 'LAProcessYetToBeInitiatedNumber', 'className': 'text-center' },
                                              //{ 'data': 'LAProcessYetToBeInitiatedExtent', 'className': 'text-right' },

                        ],

                        //  });

                        buttons: [
                          {
                              extend: 'copyHtml5',
                              text: '<i class="fa fa-copy"></i>',
                              titleAttr: 'Copy'
                          },

                           {
                               extend: 'pdfHtml5',
                               text: '<i class="fa fa-file-pdf"></i>',
                               className: 'red',
                               pageSize: 'A3',
                               titleAttr: 'PDF',
                               title: 'Project Details',

                               orientation: 'landscape',
                               filename: 'Project Details',

                               customize: function (doc) {
                                   doc.content[1].table.widths = ['5%', '10%', '10%', '10%', '20%', '10%', '10%', '12%', '14%']
                               }
                           },


                        {
                            extend: 'excelHtml5',
                            title: 'Project Details',
                            text: '<i class="fa fa-file-excel-o"></i>',
                            titleAttr: 'Excel',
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
                                       else if (columnIdx == 1) {
                                            return 'Project Name';
                                        }

                                        else if (columnIdx == 2) {
                                            return 'Name Of the LAO';
                                        }
                                       

                                        else if (columnIdx == 3) {
                                            return 'LAO User ID';
                                        }
                                        //else if (columnIdx == 5) {
                                        //    return 'Projects Processed offline Cases where LA Process is yet to be initiated Number';
                                        //}
                                        //else if (columnIdx == 6) {
                                        //    return 'Projects Processed offline Cases where LA Process is yet to be initiated Extent';
                                        //}
                                        else if (columnIdx == 4) {
                                            return 'Projects Processed offline Notifications between PN and Awards stage Number';
                                        }
                                        else if (columnIdx == 5) {
                                            return 'Projects Processed offline Notifications between PN and Awards stage Extent';
                                        }
                                        else if (columnIdx == 6) {
                                            return 'Projects Processed offline Awards already passed Number';
                                        }

                                        else if (columnIdx == 7) {
                                            return ' Projects Processed offline Awards already passed Extent';
                                        }
                                       
                                        else if (columnIdx == 8) {
                                            return 'Brown Data Uploaded Notifications between PN and Awards stage Number';
                                        }
                                        else if (columnIdx == 9) {
                                            return 'Brown Data Uploaded Notifications between PN and Awards stage Extent';
                                        }

                                            //new 
                                   //     <th colspan="6">Projects Processed offline</th>
                                   //    <th colspan="6">Brown Data Uploaded</th>
                                   //</tr>
                                   //<tr>
                                   //    <th colspan="2">Notifications between PN and Awards stage</th>
                                   //    <th colspan="2">Awards already passed</th>
                                   //    <th colspan="2">Cases where LA Process is yet to be initiated</th>

                                   //    <th colspan="2">Notifications between PN and Awards stage</th>
                                   //    <th colspan="2">Awards already passed</th>
                                   //    <th colspan="2">Cases where LA Process is yet to be initiated</th>
                                        else if (columnIdx == 11) {
                                            return 'Brown Data Uploaded Awards already passed Number';
                                        }
                                        else if (columnIdx == 12) {
                                            return 'Brown Data Uploaded Awards already passed Extent';
                                        }
                                        //else if (columnIdx == 15) {
                                        //    return 'Brown Data Uploaded Cases where LA Process is yet to be initiated Number';
                                        //}
                                        //else if (columnIdx == 16) {
                                        //    return 'Brown Data Uploaded Cases where LA Process is yet to be initiated Extent';
                                        //}

                                        else {
                                            return data;
                                        }
                                    }
                                    //footer: function (data, columnIdx) {
                                    //    if(columnIdx == 0){
                                    //        return 'Total';
                                    //    }
                                    //}
                                }
                            }
                        },

                      {

                          //extend: 'Html5',
                          text: '<i class="fa fa-toggle-down" id="btnpaginationshow"></i>',
                          titleAttr: 'Show Pagination',

                      },
                      {

                          //extend: 'Html5',
                          text: '<i class="fa fa-toggle-up" id="btnpaginationoff"></i>',
                          titleAttr: 'Hide Pagination',

                      },
                      {

                          extend: 'colvis',
                          //text: '<i class="fa fa-caret-square-o-down"></i>',
                          text: '<i class="fa fa-th"></i>',
                          titleAttr: 'Columns',

                      }

                        ],

                        //Footer Caluclation code

                        footerCallback: function (row, data, start, end, display) {
                            var api = this.api();

                            // Helper function to sum a column
                            var intVal = function (i) {
                                return typeof i === 'string' ?
                                    i.replace(/[\$,]/g, '') * 1 :
                                    typeof i === 'number' ? i : 0;
                            };

                            // Calculate total for columns 5, 6, 7, 8, etc.
                            [4, 5, 6, 7, 8, 9, 10, 11].forEach(function (colIndex) {
                                var total = api
                                    .column(colIndex, { page: 'all' })
                                    .data()
                                    .reduce(function (a, b) {
                                        return intVal(a) + intVal(b);
                                    }, 0);
                                //if (colIndex == 6 || colIndex ==8 ||colIndex == 10)
                                //{
                                //   total= total.toFixed(2);
                                //}
                                if (colIndex == 5 || colIndex == 7 || colIndex == 9 || colIndex == 11) {
                                    total = total.toFixed(4);
                                }
                                // Update footer with the calculated total
                                $(api.column(colIndex).footer()).html(total);
                            });
                        }

                    });
                    debugger;
                    var oSettings;
                    oSettings = table.settings();
                    $('#btnpaginationshow').on('click', function () {
                        oSettings[0]._iDisplayLength = oSettings[0].fnRecordsTotal();
                        //set display length of dataTables settings to the total records available
                        table.draw();  //draw the table
                    });
                    $('#btnpaginationoff').on('click', function () {
                        oSettings[0]._iDisplayLength = 5;
                        //set display length of dataTables settings to the total records available
                        table.draw();  //draw the table
                    });

                },

                error: function (response) {
                    var Res = response;

                }


            });

        }

    </script>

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
        .newselectors label {
            min-width: 200px;
        }

        .newselectors .select2-container {
            min-width: 230px;
            width: 230px;
        }

        @media (max-width: 768px) {
            .xs-m-0 {
                margin: 0px;
            }

            .dataTables_length {
                position: relative;
                margin-bottom: 0px;
                margin-top: 40px;
            }
        }
    </style>
</asp:Content>
