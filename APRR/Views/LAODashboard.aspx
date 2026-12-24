<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LAODashboard.aspx.cs" Inherits="APRR.Views.LAODashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../Styles/Datatables/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/font-awesome.min.css" rel="stylesheet" />
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>


    <style type="text/css">
        a {
            text-decoration: none !important;
        }
         nav > div ul .sub ul{
            left:-127% !important;
            min-width:164px !important;
            z-index:1111;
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
            /*border-radius: 8px;*/
            background: transparent;
            /*padding: 0px 15px;*/
            line-height: 25px;
        }
        /*new  button changes*/
    </style>
    <style type="text/css">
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

                nav > div ul ul li:hover a:before {
                    left: 1.0rem;
                    top: 11px;
                }

                nav > div ul ul li a {
                    padding: 10px 20px;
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

        .dataTable tbody tr td,
        .dataTable thead tr th {
            font-family: 'Poppins' !important;
            font-weight: 100 !important;
            /*font-size: 12px;*/
        }

        .modal-body Table tbody tr td {
            font-size: 12px !important;
        }

            .modal-body Table tbody tr td span {
                font-size: 12px !important;
            }

        .modal-body Table tbody tr th {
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
    <style type="text/css">
        .form-control {
            margin-bottom: 0px !important;
        }

        .header-left .menu-item-has-children ul li a {
            font-size: 14px !important;
        }

            .header-left .menu-item-has-children ul li a:before {
                top: 10px !important;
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
            min-width: 270px !important;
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


        .showhand {
            cursor: pointer;
        }

        .menu-wrap {
            background-color: #aba6a62b !important;
            margin-top: 0px;
            padding: 3px;
        }

        .header-right-btns {
            margin-top: 0px !important;
        }


        #ContentPlaceHolder1_gvAlerts th {
            text-align: center;
            vertical-align: middle;
            /*background-color: #aa55ff !important;*/
            background-color: #245076 !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }

        .chatbot_table tr td {
            text-align: center;
            padding: 0px 1px;
        }

            .chatbot_table tr td h6 a {
                cursor: pointer;
            }

            .chatbot_table tr td h6 {
                width: 100%;
            }
    </style>
    <%-- styles for this page only ends --%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="sc1" runat="server"></asp:ScriptManager>
    <div class="container">
        <%-- dashboard 4 boxes starts --%>
        <asp:HiddenField ID="hdnDistrict" runat="server" />
        <asp:HiddenField ID="hdnProject" runat="server" />
        <asp:HiddenField ID="hfUserid" runat="server" />

        <div class="row" style="margin: 0px; margin-top: 15px; display: none;">
            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-success card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0"><i class="fa fa-users mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblTotalRequisitions"></asp:Label>
                        </h2>
                        <h6 class="card-text fs-10">Total Requisitions</h6>
                    </div>
                </div>
            </div>
            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-primary card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0">
                            <img src="../assets/images/stamp.png" style="width: 25px; position: absolute; right: 7px;" />
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblApproved"></asp:Label>

                        </h2>

                        <h6 class="card-text fs-10">Approved</h6>
                    </div>
                </div>
            </div>

            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-danger card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0"><i class="fa fa-clock-o mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblPending"></asp:Label></h2>
                        <h6 class="card-text fs-10">Pending</h6>
                    </div>
                </div>
            </div>

            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-info card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0"><i class="fa fa-bell mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblPN"></asp:Label></h2>
                        <h6 class="card-text fs-10">PN</h6>
                    </div>
                </div>
            </div>
            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-success card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0"><i class="fa fa-book mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblDD"></asp:Label></h2>
                        <h6 class="card-text fs-10">DD</h6>
                    </div>
                </div>
            </div>

            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-primary card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0">
                            <i class="fa fa-trophy mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblAward"></asp:Label></h2>
                        <h6 class="card-text fs-10">Award</h6>
                    </div>
                </div>
            </div>

            <div class="stretch-card grid-margin1">
                <div class="card bg-gradient-info card-img-holder text-white">
                    <div class="card-body">
                        <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                        <h4 class="font-weight-normal mb-0"><i class="fa fa-inr mdi-24px float-right"></i>
                        </h4>
                        <h2 class="mb-2 gvdigital1 fs-12" style="font-size: 15px !important;">
                            <asp:Label runat="server" ID="lblPayments"></asp:Label></h2>
                        <h6 class="card-text fs-10">Payments</h6>
                    </div>
                </div>
            </div>
        </div>
        <%-- dashboard 4 boxes ends new code start --%>
        <br />
        <div class="d-flex mb-3" style="border-radius: 6px; background-color: #245076; padding: 0px; border-radius: 6px;">
            <%--<h5 class="text-white text-center">Total Projects</h5>--%>
            <div class="m-0 text-white d-flex justify-content-around align-items-center" style="margin: 0 auto; width: 40%; border-left: 6px solid #5f26a9; border-radius: 7px;">
                <div style="padding: 8px;">
                    <i class="fa fa-bar-chart nicon"></i>&nbsp;Total No of Projects :
                    <div class="gvdigital1" style="font-size: 17px; float: right; margin-left: 20px;">
                        <asp:Label runat="server" ID="lblTotalNoProjects"></asp:Label>
                    </div>
                </div>

                <div style="padding: 8px;">
                    <i class="fa fa-map nicon"></i>&nbsp;Extent&nbsp;(Acres) :
                    <div class="gvdigital1" style="font-size: 17px; float: right; margin-left: 20px;">
                        <asp:Label runat="server" ID="lblExtentAcres"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
        <div class="row m-0 alert alert-primary p-0 bg-gradient-primary mb-3" style="border-radius: 6px; display: none;">
            <div class="col-md-4 d-flex2 justitfy-content-center align-items-center" style="background-color: #a051f1 !important; border-top-left-radius: 6px; border-bottom-left-radius: 6px;">
                <h5 class="text-white text-center">Total Projects</h5>
            </div>
            <div class="col-md-8 d-flex2">
                <table class="table  text-white m-0">
                    <tr>
                        <td>No of Projects
                        </td>
                        <td>Extent (Acres)
                        </td>
                    </tr>
                    <tr>
                        <td class="gvdigital1">3</td>
                        <td class="gvdigital1">2300</td>
                    </tr>
                </table>
            </div>
        </div>
        <div class="row">
            <div class="col-md-4 mb-3">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">Requisitions</h6>
                        <div class="dflex1" style="background-color: #f57719 !important;">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <%--<div class="bg-gradient-success text-white p10" style="width: 50%; background-color: #ff8932 !important;">--%>
                            <div class="text-white p10" style="width: 50%; background-color: #ff8932 !important;">
                                <table class="table  text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="gvdigital1">
                                            <%-- <a href="/APRR/Views/ColReqRpt.aspx">--%>
                                            <%--<strong class="showhand" id="requisitioncount" onclick="return RequisitionCount();">--%>
                                            <asp:LinkButton runat="server">
                                                <asp:Label runat="server" ID="lblRequisitionApprovedCount"></asp:Label>
                                            </asp:LinkButton>

                                            <%--</strong>--%>


                                          
                                        </td>

                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblRequisitionApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <%-- <div class="bg-gradient-danger text-white p10" style="width: 50%; background-color: #ff8932 !important;">--%>
                            <div class="text-white p10" style="width: 50%; background-color: #ff8932 !important;">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="gvdigital1">
                                            <%--<asp:LinkButton runat="server" ID=""></asp:LinkButton>--%>
                                            <asp:Label runat="server" ID="lblRequisitionPendingCount"></asp:Label>

                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblRequisitionPendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <%--   <div class="col-md-4">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">SIA</h6>
                        <div class="dflex1">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <div style="width: 50%;" class="bg-gradient-success text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblSIAApprovedCount"></asp:Label></td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblSIAApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <div style="width: 50%;" class="bg-gradient-danger text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblSIAPendingCount"></asp:Label></td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblSIAPendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>--%>
            <div class="col-md-4 mb-3">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">Preliminary Notifications</h6>
                        <div class="dflex1" style="background-color: #3aa555 !important;">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <div style="width: 50%; background-color: #44c364;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:LinkButton runat="server">
                                                <asp:Label runat="server" ID="lblPNApprovedCount"></asp:Label>
                                            </asp:LinkButton>
                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblPNApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <div style="width: 50%; background-color: #44c364;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblPNPendingCount"></asp:Label></td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblPNPendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-3">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">Declarations</h6>
                        <div class="dflex1" style="background-color: #3f26bf !important;">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <%--<div style="width: 50%;" class="bg-gradient-success text-white p10">--%>
                            <div style="width: 50%; background-color: #593ee1;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:LinkButton runat="server">
                                                <asp:Label runat="server" ID="lblDDApprovedCount"></asp:Label>
                                            </asp:LinkButton>
                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblDDApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <%--<div style="width: 50%;" class="bg-gradient-danger text-white p10">--%>
                            <div style="width: 50%; background-color: #593ee1;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblDDPendingCount"></asp:Label></td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblDDPendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-3">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">Market Value & Apportionment</h6>
                        <div class="dflex1" style="background-color: #e30b5c !important;">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <%--<div style="width: 50%;" class="bg-gradient-success text-white p10">--%>
                            <div style="width: 50%; background-color: #ff2476;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:LinkButton runat="server">
                                                <asp:Label runat="server" ID="lblAwardsApprovedCount"></asp:Label>
                                            </asp:LinkButton>
                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblAwardsApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <%-- <div style="width: 50%;" class="bg-gradient-danger text-white p10">--%>
                            <div style="width: 50%; background-color: #ff2476;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblAwardsPendingCount"></asp:Label></td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lblAwardsPendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-3">
                <div class="box1">
                    <div class="card">
                        <h6 class="c1 cardheading text-white bg-gradient-primary1">Form-IX</h6>
                        <div class="dflex1" style="background-color: #e30bd7 !important;">
                            <span>Approved <i class="fa fa-check-circle"></i></span>
                            <span>Pending  <i class="fa fa-pencil"></i></span>
                        </div>
                        <div class="d-flex2">
                            <%--<div style="width: 50%;" class="bg-gradient-success text-white p10">--%>
                            <div style="width: 50%; background-color: #ff23f3;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:LinkButton runat="server" ID="lnkForm9ApprovedCount">
                                            </asp:LinkButton>
                                            <asp:Label runat="server" Visible="false" ID="Label2"></asp:Label>

                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lnkForm9ApprovedExtent"></asp:Label></td>
                                    </tr>
                                </table>
                            </div>
                            <%-- <div style="width: 50%;" class="bg-gradient-danger text-white p10">--%>
                            <div style="width: 50%; background-color: #ff23f3;" class="text-white p10">
                                <table class="table table-bordered text-white m-0">
                                    <tr>
                                        <td>No.
                                        </td>
                                        <td>Extent (Acres)
                                        </td>
                                    </tr>
                                    <tr>

                                        <td class="gvdigital1">
                                            <asp:LinkButton runat="server" ID="lnkForm9PendingCount">
                                            </asp:LinkButton>

                                        </td>
                                        <td class="gvdigital1">
                                            <asp:Label runat="server" ID="lnkForm9PendingExtent"></asp:Label></td>
                                    </tr>
                                </table>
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
                /*padding: 2px;*/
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
                    /*border-bottom: 1px dashed #fff !important;*/
                    border-bottom: 1px solid #fff !important;
                }

            /*  .d-flex2 table tbody tr:first-child td:last-child,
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
            @media (min-width:992px){

            }
        </style>


        <%-- table starts --%>



        <%--<div class="">
            <asp:HiddenField ID="hdnDistrict" runat="server" />
            <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
                    <div class="row blue-green-bg p-1 m-0">
                        <div class="d-flex align-items-center justify-content-start" style="column-gap: 30px;">
                            <div class="d-flex align-items-center justify-content-between" style="margin-left: 17%;">
                                <label class="col-md-6 text-white fs-16"><strong>Name of the District </strong><span style="color: red">*</span>:</label>
                                <select id="ddlDistrict" style="width: 100%;" class="personalSelectClass form-control select2">
                                    <option value="0">--ALL--</option>
                                </select>
                            </div>
                            <div class="d-flex align-items-center justify-content-between col-md-4">
                                <label class="col-md-6 text-white fs-16">Name of the Project <span style="color: red">*</span>:</label>
                                <select id="ddlProject" style="width: 100%;" class="personalSelectClass form-control select2">
                                    <option value="0">--ALL--</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
            <br />
        </div>--%>
        <div class="row">
            <div class="col-xl-12">
                <div class="card">
                    <div class="card-body" id="divreq" style="padding: 5px; display: none;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Requisitions</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <asp:Label runat="server" ID="lblSno"></asp:Label>
                            <table id="tblRequisition" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>
                                        <%--  <th class="text-left sorting" rowspan="2">Action</th>--%>
                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>
                    <div class="card-body" id="divrequisition" style="padding: 5px; display: none;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Approved Requisitions</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <asp:Label runat="server" ID="Label1"></asp:Label>
                            <table id="tblRequisition1" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>
                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>


                    <div class="card-body" style="padding: 5px;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Preliminary Notifications</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <table id="tblPre" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>
                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>
                    <div class="card-body" style="padding: 5px;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Declarations</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <table id="tblDraft" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>
                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>

                    <div class="card-body" style="padding: 5px;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Market Value & Apportionment</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <table id="tblAwards" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>

                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>

                    <div class="card-body" style="padding: 5px;">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Form-IX</h6>
                        <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px;">
                            <%--<h6  style="background: #245076; color: #fff; padding: 10px;">First Table </h6>--%>
                            <table id="tblForm9" class="table table-bordered" cellspacing="0" style="margin-bottom: 10px;">
                                <thead>
                                    <tr>
                                        <th rowspan="2">S.No</th>
                                        <th rowspan="2">Project Name</th>
                                        <th rowspan="2">Name of the Agency/ Department</th>
                                        <th rowspan="2">Estimated Cost Of Project (In Rs/-)</th>
                                        <th colspan="2">Total Land Area Required</th>
                                        <th rowspan="2">Status</th>

                                    </tr>
                                    <tr>
                                        <th>Agriculture (In Acres)</th>
                                        <th>Non Agriculture (In Sq.Yards)</th>
                                    </tr>
                                </thead>
                            </table>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <%-- table ends --%>

    <%-- sidebarcode starts --%>

    <div>
        <div class="title">
            <%--<svg viewBox="0 0 640 512" title="robot">
                <path fill="currentColor" d="M32,224H64V416H32A31.96166,31.96166,0,0,1,0,384V256A31.96166,31.96166,0,0,1,32,224Zm512-48V448a64.06328,64.06328,0,0,1-64,64H160a64.06328,64.06328,0,0,1-64-64V176a79.974,79.974,0,0,1,80-80H288V32a32,32,0,0,1,64,0V96H464A79.974,79.974,0,0,1,544,176ZM264,256a40,40,0,1,0-40,40A39.997,39.997,0,0,0,264,256Zm-8,128H192v32h64Zm96,0H288v32h64ZM456,256a40,40,0,1,0-40,40A39.997,39.997,0,0,0,456,256Zm-8,128H384v32h64ZM640,256V384a31.96166,31.96166,0,0,1-32,32H576V224h32A31.96166,31.96166,0,0,1,640,256Z" />
              </svg>
          <h3>Chatbot</h3>--%>
            <div>
                <div id="chatbot" class="main-card">
                    <button id="chatbot_toggle">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" id="chaticon">
                            <path d="M0 0h24v24H0V0z" fill="none" />
                            <path d="M15 4v7H5.17l-.59.59-.58.58V4h11m1-2H3c-.55 0-1 .45-1 1v14l4-4h10c.55 0 1-.45 1-1V3c0-.55-.45-1-1-1zm5 4h-2v9H6v2c0 .55.45 1 1 1h11l4 4V7c0-.55-.45-1-1-1z" />
                        </svg>
                        <%--<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="currentColor" style="display:none" id="closeicon">
                <path d="M0 0h24v24H0V0z" fill="none"/><path d="M19 6.41L17.59 5 12 10.59 6.41 5 5 6.41 10.59 12 5 17.59 6.41 19 12 13.41 17.59 19 19 17.59 13.41 12 19 6.41z"/>
            </svg>--%>
                        <svg viewBox="0 0 448 512" title="down arrow" style="display: none; transform: rotate(45deg);">
                            <path fill="currentColor" d="M434.47 282.06L256 460.54 17.53 282.06C7.75 272.28 0 260.37 0 247.99c0-12.38 7.75-24.29 17.53-34.07l22.23-22.23c9.37-9.37 24.56-9.37 33.94 0L208 325.29V40c0-13.25 10.75-24 24-24h16c13.25 0 24 10.75 24 24v285.29l134.3-134.3c9.37-9.37 24.56-9.37 33.94 0l22.23 22.23c9.78 9.78 17.53 21.69 17.53 34.07 0 12.38-7.75 24.29-17.53 34.07z"></path>
                        </svg>

                    </button>
                    <div class="main-title">

                        <div><i class="fa fa-bell"></i>&nbsp;&nbsp;e-LARRM</div>

                    </div>
                    <div class="chat-area" id="message-box">
                        <div class="buttons">
                            <%--exampleModal exampleModal2--%>
                            <table class="chatbot_table " style="width: 100%">
                                <tr>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalRequisition">Requisition</a></h6>
                                    </td>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalPN">PN</a></h6>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#Modal15Notice">VI(B) Notices</a></h6>
                                    </td>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalDD">DD</a></h6>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#Modal21Notice">21(1) Notice</a></h6>
                                    </td>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalAward">Award</a></h6>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalPayment">Payment</a></h6>
                                    </td>
                                    <td>
                                        <h6><a href="#" data-bs-toggle="modal" data-bs-target="#ModalPossession">Possession</a></h6>
                                    </td>
                                </tr>
                            </table>
                        </div>

                        <div class="modal fade" id="ModalRequisition" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:84%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel">Requisition</h1>
                                        <button type="button" class="btn-close btn-close-white " data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive" runat="server">
                                            <asp:GridView ID="gvRequisition" EmptyDataRowStyle-HorizontalAlign="Center" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" CssClass="table table-bordered tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="District" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="Label3" runat="server" Text='<%#Eval("DistName") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Mandal" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("MandalName") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Village" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("VillageName") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Requisition Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("Requisition_Status") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="ModalPN" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:84%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel1">Preliminary Notification</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvPN" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" EmptyDataRowStyle-HorizontalAlign="Center" CssClass="table table-bordered tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Requisition Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN ID" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("PN_ID") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("PN_DATE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("PN_EXTENT") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("PN_STATUS") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Timeline for DD" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("TIMELINE_FOR_DD") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="Modal15Notice1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel2">VI(B) Notices</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gv6BNotice" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" EmptyDataRowStyle-HorizontalAlign="Center" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN ID" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("PN_ID") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Timeline for VI(B) Notice" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("TIMELINE6BNOTICESTATUS") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="VI(B) Notice Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("6BNOTICESTATUS") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Notice Issued Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("NOTICEISSUEDDATE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                            </asp:GridView>
                                        </div>
                                    </div>
                                </div>
                                 </div>
                            </div>
                        </div>
                        <div class="modal fade" id="ModalDD1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel3">Declaration</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvDD" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" EmptyDataRowStyle-HorizontalAlign="Center" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("PN_EXTENT") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("PN_Date") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("DD_Status") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD ID" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("DDID") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("DD_EXTENT") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                    </div>

                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="Modal21Notice1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel4">21(1) Notice</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gv21Notice" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" EmptyDataRowStyle-HorizontalAlign="Center" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("PN_Extent") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("DD_Extent") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Timeline for 15(2) Notice" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("TIMELINE_FOR_15NOTICE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="21(1) Notice Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("21NOTICESTATUS") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Notice Issued Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("NOTICE_ISSUED_DATE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                    </div>

                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="ModalAward1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel5">Award</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvAward" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" EmptyDataRowStyle-HorizontalAlign="Center" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Project Name" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblProjectName" runat="server" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNExtent" runat="server" Text='<%#Eval("PN_Extent") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNDate" runat="server" Text='<%#Eval("PN_DATE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDDExtent" runat="server" Text='<%#Eval("DD_Extent") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="DD Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDDDate" runat="server" Text='<%#Eval("DD_Date") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Award Status" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAwardStatus" runat="server" Text='<%#Eval("AWARD_STATUS") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Award Extent (In Acres)" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAwardExtent" runat="server" Text='<%#Eval("AWARD_EXTENT") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Award Date" ItemStyle-HorizontalAlign="Left">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAwardDate" runat="server" Text='<%#Eval("AWARD_DATE") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                    </div>

                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="ModalPayment1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel6">Payment</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvPayment" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN ID">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("PNID") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Date">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("COL_PN_Final_Date") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="No.of days left for DD" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("Cnt") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                    </div>

                                </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal fade" id="ModalPossession1" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                            <div class="modal-dialog modal-lg">
                                <div class="container">
                                    <div class="modal-content" style="margin-top: 15%;width:80%;">
                                    <div class="modal-header" style="padding: 3px 17px">
                                        <h1 class="modal-title fs-5" id="exampleModalLabel7">Possession</h1>
                                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body" style="margin: 1px; padding: 0px; overflow: auto">
                                        <div class="table-responsive">
                                            <asp:GridView ID="gvPossession" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found"
                                                AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbljdatatable"
                                                Width="100%">
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN ID">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPNID" runat="server" Text='<%#Eval("PNID") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="PN Date">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCOL_PN_Final_Date" runat="server" Text='<%#Eval("COL_PN_Final_Date") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="No.of days left for DD" ItemStyle-HorizontalAlign="Center">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCnt" runat="server" Text='<%#Eval("Cnt") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>
                                        </div>

                                    </div>

                                </div>
                                 </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
    </div>
    <%-- sidebarcode ends --%>

    <%--<script src="CustomJS/SampleDashboard.js"></script>--%>

    <script src="../Styles/Ajaxfunctions.js"></script>
    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <%--<script>
        function RequisitionCount()
        {
           
            GetRequisitionPending();
            
        }
    </script>--%>
    <script type="text/javascript">
        $(function () {
            // BindLabels2();
            GetRequisitionsTable();
            //GetSIATable();
            GetPreliminaryNotifications();
            GetDraftTable();
            GetAwardsTable();
            GetForm9Table();

        });



        function BindLabels2() {



            var DistId = $("#ContentPlaceHolder1_hdnDistrict").val();

            debugger;
            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetLAODashboardLabels",
                data: "{'Distid':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    debugger;
                    var Result = data.d;
                    var SCount = Result[0]['SCount'];
                    var ApprovedCount = Result[0]['ApprovedCount'];
                    var PendingCount = Result[0]['PendingCount'];
                    var PN = Result[0]['PN'];
                    var DD = Result[0]['DD'];
                    var Award = Result[0]['Award'];
                    var Payment = Result[0]['Payment'];


                    $("#ContentPlaceHolder1_lblTotalRequisitions").html(SCount);

                    $("#ContentPlaceHolder1_lblApproved").html(ApprovedCount);
                    $("#ContentPlaceHolder1_lblPending").html(PendingCount);
                    $("#ContentPlaceHolder1_lblPN").html(PN);
                    $("#ContentPlaceHolder1_lblDD").html(DD);
                    $("#ContentPlaceHolder1_lblAward").html(Award);
                    $("#ContentPlaceHolder1_lblPayments").html(Payment);

                    //return false;
                },

                error: function (response) {
                    var Res = response;
                    // return false;
                }
                //});

            });

        }

        $(function () {


            try {
                var pageURL = $(location).attr('href'); //get current url     //additemmodal.aspx?ReqID= 001 &pageurl=report    
                debugger;
                var spliturl = pageURL.split("?enc=");
                if (spliturl.length > 1) {//additemmodal.aspx  ReqID= 001&pageurl=report         

                    var Encripted_parms = spliturl[1]; //ReqID= 001&pageurl=report       

                    //now decript it

                    var Decripted_parms = GetDecripted_String(Encripted_parms);
                    if (Decripted_parms.length > 0) {

                        var parmaslist = Decripted_parms.split('&'); //ReqID= 001  


                        var Sno = parmaslist[0].split('=')[1];
                        $("#ContentPlaceHolder1_lblSno").val(Sno)

                    }

                }

            }
            catch (Error) {

                alert("Please contact your technical Team" + Error);
                return false;
            }
        });

        //pending
        function GetRequisitionPending() {


            $('#divreq').hide();
            $('#divrequisition').show();
            var DistId = $("#ContentPlaceHolder1_hdnDistrict").val();

            debugger;
            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetRequisitionPendingData",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblRequisition1').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bSort: true,
                        data: Result,
                        bInfo: false,
                        bPaginate: false,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },

                                        {
                                            'data': 'SNO',
                                            'data': 'Status',
                                            targets: -1,
                                            render: function (data, type, row, meta) {
                                                var Number = row.SNO;
                                                var Status = row.Status;
                                                if (type === 'display') {
                                                    data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/ColReqRpt.aspx">' + Status + '</a>';
                                                }

                                                return data;

                                            }
                                        }




                        ]





                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }



        //end




        //Requisitions
        function GetRequisitionsTable() {

            //$('#divreq').css("display", "block");
            $('#divreq').show();
            $('#divrequisition').hide();
            //$('#divrequisition').css("display", "block");

            var DistId = $("#ContentPlaceHolder1_hfUserid").val();
            //var ProjectId = $("#ContentPlaceHolder1_hdnProject").val();
            //var DistId = "0";
            //var ProjectId = "0";
            debugger;
            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetRequisitionsDashboard",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblRequisition').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bSort: true,
                        data: Result,
                        bInfo: false,
                        bPaginate: false,
                        //dom: 'Bfrtip',
                        //dom: 'Blfrtip',
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        language:
                            {
                                decimal: ','
                            },
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },
                                        //{ 'data': 'Status', 'className': 'text-left' },

                                        {
                                            'data': 'SNO',
                                            'data': 'Status',
                                            targets: -1, // Start with the last
                                            render: function (data, type, row, meta) {
                                                var Number = row.SNO;
                                                var Status = row.Status;
                                                var url = row.URL;
                                                if (type === 'display') {
                                                    //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
                                                    data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/LAOReqRpt.aspx?' + url + '">' + Status + '</a>';
                                                    //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                }
                                                //if (type === 'display') {

                                                //    var Number = row.SNO;
                                                //    var Status = row.Status;
                                                //    // var encrstring = "DistId=" + $.trim(row.SNO) + "&DistrictName=" + $.trim(row.DistrictName);
                                                //    var encrstring = "SNO=" + $.trim(row.SNO);
                                                //    var encripted_Params = GetEncripted_String(encrstring);
                                                //    // var data = "PNPubDetails.aspx?" + encripted_Params;
                                                //    var data = "CLDashboard.aspx?" + encripted_Params;
                                                //    //href = "/APRR/Views/CLDashboard.aspx?id' + data + '"
                                                //    data = '<a id="viewreq"  style="color:blue;text-decoration: underline !important;"  href="/APRR/Views/CLDashboard.aspx?id=' + encripted_Params + '"> ' + Status + '</a>';
                                                //   // data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + row.SNO + '"> ' + data + '</a>';
                                                //    //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                //   // window.open(data, '_self');
                                                //}
                                                return data;

                                            }
                                        }




                        ]





                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }
        function GetDecripted_String(Encripted_parms) {


            var decriptedstring = "";


            var Result = Ajaxfunctioncall_singelparam("LAODashboard.aspx", "GetDecriptString", "dailyobjjson", Encripted_parms);


            if (Result.length > 0) {
                decriptedstring = (Result);


            }

            return decriptedstring;
        }
        function GetEncripted_String(Encripted_parms) {


            var decriptedstring = "";


            var Result = Ajaxfunctioncall_singelparam("LAODashboard.aspx", "GetEncriptString", "dailyobjjson", Encripted_parms);


            if (Result.length > 0) {
                decriptedstring = (Result);


            }



            return decriptedstring;
        }






        //SIA
        //function GetSIATable() {

        //    var DistId = $("#ContentPlaceHolder1_hdnDistrict").val();



        //    $.ajax({
        //        type: "POST",
        //        url: "CLDashboard.aspx/GetSIADashboard",
        //        data: "{'DistID':'" + DistId + "'}",
        //        contentType: "application/json; charset=utf-8",
        //        dataType: "json",
        //        success: function (response) {
        //            debugger;
        //            var Result = response.d;
        //            var table = $('#tblSIA').DataTable({
        //                autoWidth: false,
        //                bLengthChange: false,
        //                lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
        //                bFilter: false,
        //                bSort: true,
        //                bInfo: false,
        //                data: Result,

        //                bPaginate: false,
        //                "oLanguage": {
        //                    "sEmptyTable": "No Pending Requests"
        //                },
        //                //dom: 'Bfrtip',
        //                //dom: 'Blfrtip',
        //                columns: [
        //                                { 'data': 'SNO', 'className': 'text-center' },
        //                               { 'data': 'ProjectName', 'className': 'text-left' },
        //                                { 'data': 'AgentDeptName', 'className': 'text-left' },
        //                                { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
        //                                { 'data': 'AreaAgriLand', 'className': 'text-right' },
        //                                { 'data': 'AreaNonAgriLand', 'className': 'text-right' },
        //                                //{ 'data': 'Status', 'className': 'text-left' },
        //                {
        //                    'data': 'SNO',
        //                    'data': 'Status',
        //                    targets: -1, // Start with the last
        //                    render: function (data, type, row, meta) {
        //                        if (type === 'display') {
        //                            //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
        //                            data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/LtrSIAExemption.aspx"> ' + data + '</a>';
        //                            //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
        //                        }
        //                        return data;
        //                    }
        //                }

        //                ]




        //            });


        //        },

        //        error: function (response) {
        //            var Res = response;

        //        }


        //    });

        //}
        //PreliminaryNotifications
        function GetPreliminaryNotifications() {

            var DistId = $("#ContentPlaceHolder1_hfUserid").val();


            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetPreliminaryDashboard",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblPre').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bSort: true,
                        bInfo: false,
                        data: Result,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        bPaginate: false,
                        //dom: 'Bfrtip',
                        //dom: 'Blfrtip',
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },
                                        //{ 'data': 'Status', 'className': 'text-left' }
                                         {
                                             'data': 'SNO',
                                             'data': 'Status',
                                             targets: -1, // Start with the last
                                             render: function (data, type, row, meta) {
                                                 if (type === 'display') {
                                                     var url = row.URL;
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
                                                     data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/ViewDraftPNLAO.aspx?' + url + '"> ' + data + '</a>';
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                 }
                                                 return data;
                                             }
                                         }

                        ]




                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }
        //Draft
        function GetDraftTable() {

            var DistId = $("#ContentPlaceHolder1_hfUserid").val();

            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetDraftsDashboard",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblDraft').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bInfo: false,
                        bSort: true,
                        data: Result,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        bPaginate: false,
                        //dom: 'Bfrtip',
                        //dom: 'Blfrtip',
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },

                                         {
                                             'data': 'SNO',
                                             'data': 'Status',
                                             targets: -1, // Start with the last
                                             render: function (data, type, row, meta) {
                                                 if (type === 'display') {
                                                     var url = row.URL;
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
                                                     data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/ViewDraftDDLAO.aspx?' + url + '"> ' + data + '</a>';
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                 }
                                                 return data;
                                             }
                                         }

                        ]




                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }
        //Awards
        function GetAwardsTable() {
            var DistId = $("#ContentPlaceHolder1_hfUserid").val();


            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetAwardsDashboard",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblAwards').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bInfo: false,
                        bSort: true,
                        data: Result,

                        bPaginate: false,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        //dom: 'Bfrtip',
                        //dom: 'Blfrtip',
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },
                                        //{ 'data': 'Status', 'className': 'text-left' }
                                         {
                                             'data': 'SNO',
                                             'data': 'Status',
                                             targets: -1, // Start with the last
                                             render: function (data, type, row, meta) {
                                                 var Sno = row.SNO;
                                                 if (type === 'display') {
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
                                                     data = '<a id="viewreq"   style="color:blue;text-decoration: underline !important;" href="/APRR/Views/DeterminationofMVRequests.aspx"> ' + data + '</a>';
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                 }
                                                 return data;
                                             }
                                         }
                        ]

                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }

        //new

        function GetForm9Table() {
            var DistId = $("#ContentPlaceHolder1_hfUserid").val();


            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetForm9Dashboard",
                data: "{'DistID':'" + DistId + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblForm9').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bInfo: false,
                        bSort: true,
                        data: Result,
                        bPaginate: false,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        columns: [
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'ProjectName', 'className': 'text-left' },
                                        { 'data': 'AgentDeptName', 'className': 'text-left' },
                                        { 'data': 'EstimatedCostOfProject', 'className': 'text-right' },
                                        { 'data': 'AreaAgriLand', 'className': 'text-right' },
                                        { 'data': 'AreaNonAgriLand', 'className': 'text-right' },
                                         {
                                             'data': 'SNO',
                                             'data': 'Status',
                                             targets: -1, // Start with the last
                                             render: function (data, type, row, meta) {
                                                 var Sno = row.SNO;
                                                 if (type === 'display') {
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx?id=' + data + '"> '+ data +'</a>';
                                                     data = '<a id="viewreq"   style="color:blue;text-decoration: underline !important;" href="/APRR/Views/FormIXCOL.aspx"> ' + data + '</a>';
                                                     //data = '<a id="viewreq" class="viewempty" style="color:blue;text-decoration: underline !important;" href="/APRR/Views/CLDashboard.aspx">' + data + '</a>';
                                                 }
                                                 return data;
                                             }
                                         }
                        ]

                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }


        function GetTable() {
            var Uid = $("#ContentPlaceHolder1_hfUserid").val();


            $.ajax({
                type: "POST",
                url: "LAODashboard.aspx/GetTable",
                data: "{'UserId':'" + Uid + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;
                    var table = $('#tblModel').DataTable({
                        autoWidth: false,
                        bLengthChange: false,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: false,
                        bInfo: false,
                        bSort: true,
                        data: Result,
                        bPaginate: false,
                        "oLanguage": {
                            "sEmptyTable": "No Pending Requests"
                        },
                        columns: [

                                       { 'data': 'PNID', 'className': 'text-left' },
                                        { 'data': 'PNDate', 'className': 'text-left' },
                                        { 'data': 'NoOfDays', 'className': 'text-right' }



                        ]

                    });


                },

                error: function (response) {
                    var Res = response;

                }


            });

        }

    </script>
    <style>
        .d-flex2 {
            background: linear-gradient(to right, #9d67eb, #9f67e8) !important;
        }

        .bg-gradient-danger,
        .bg-gradient-success {
            background: linear-gradient(to right, #9d67eb, #9f67e8) !important;
        }

        /*offcanvas styles stats*/
        /*.offcanvas {
            top: auto !important;
            width: 200px;
            height: 50vh;
            bottom: 0px;
            background-color: #d9d9d9;
        }*/

        .title {
            margin: auto;
            font-size: x-large;
            font-family: Raleway, sans-serif;
            color: rebeccapurple;
        }

        @media (min-width: 450px) {
            .main-card {
                width: 96%;
                max-width: 400px;
                height: calc(100% - 32px) !important;
                border-radius: 8px !important;
                max-height: 300px;
                /*margin: 16px!important;*/
            }
        }

        .collapsed {
            width: 40px !important;
            height: 33px !important;
            border-radius: 24px !important;
            /*margin: 16px!important;*/
        }

        .main-card {
            background: white;
            color: white;
            width: 17%;
            height: 20%;
            margin: 0px;
            border-radius: 0px;
            display: flex;
            flex-direction: column;
            overflow: hidden;
            right: 0;
            bottom: 44px;
            position: fixed;
            transition: all 0.5s;
            box-shadow: 0 10px 16px 0 rgba(0, 0, 0, 0.2),0 6px 20px 0 rgba(0, 0, 0, 0.19);
            z-index: 9999;
        }

        #chatbot_toggle {
            position: absolute;
            right: 0;
            border: none;
            height: 33px;
            width: 41px;
            background: rebeccapurple;
            padding: 14px;
            color: white;
            display: flex;
            align-items: center;
        }

            #chatbot_toggle:hover {
                background: #7d56a5;
            }

        .line {
            height: 1px;
            background-color: rebeccapurple;
            width: 100%;
            opacity: 0.2;
        }

        .main-title {
            background-color: #2570d7 !important;
            font-size: large;
            font-weight: bold;
            display: flex;
            height: 33px;
            align-items: center;
        }

            .main-title > div {
                height: 48px;
                /*width:48px;*/
                width: 100%;
                display: flex;
                margin-left: 8px;
                text-align: center;
                justify-content: flex-start;
                align-items: center;
            }

            .main-title svg {
                height: 24px;
                margin: auto;
            }

            .main-title > span {
                margin: auto auto auto 8px;
            }

        .buttons {
            padding: 5px;
        }

            .buttons h6 {
                /*background: #245076;*/
                color: #245076;
                padding: 5px 15px;
                border-radius: 20px;
                display: inline-block;
                font-size: 12px;
                border: 1.5px solid #245076;
            }

                .buttons h6:hover {
                    background: #245076;
                    color: white;
                }

                .buttons h6 a:hover {
                    color: white;
                }

        .btn-close {
            height: 2px !important;
            width: 2px !important;
            margin: 5px !important;
        }

        .chat-area {
            flex-grow: 1;
            overflow: auto;
            border-radius: 8px;
            display: flex;
            flex-direction: column;
        }

            .chat-area h5 {
                background-color: #2570d7 !important;
                margin-bottom: 0px;
                color: white;
            }

        .input-message {
            padding: 8px 48px 8px 16px;
            flex-grow: 1;
            border: none;
        }

            .input-message:focus {
                outline: none;
            }

        .input-div {
            height: 48px;
            display: flex;
        }

        .input-send {
            background: transparent;
            width: 48px;
            height: 48px;
            right: 0%;
            border: none;
            cursor: pointer;
        }

        .modal-header {
            background-color: #2570d7;
        }

            .modal-header .modal-title {
                color: white;
            }

        .input-send:hover {
            background: lavender;
        }

        .input-send svg {
            fill: rebeccapurple;
            margin: 11px 8px;
        }

        .chat-message-div {
            display: flex;
        }

        .chat-message-sent {
            background-color: white;
            margin: 8px 16px 8px 64px;
            padding: 8px 16px;
            animation-name: fadeIn;
            animation-iteration-count: 1;
            animation-timing-function: ease-in;
            animation-duration: 100ms;
            color: black;
            border-radius: 8px 8px 2px 8px;
            background-color: lavender;
        }

        .chat-message-received {
            background-color: white;
            margin: 8px 64px 8px 16px;
            padding: 8px 16px;
            animation-name: fadeIn;
            animation-iteration-count: 1;
            animation-timing-function: ease-in;
            animation-duration: 100ms;
            color: black;
            border-radius: 8px 8px 8px 2px;
            background-color: lavender;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }

            to {
                opacity: 1;
            }
        }

        ::-webkit-scrollbar {
            width: 10px;
        }

        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }

        ::-webkit-scrollbar-thumb {
            background: #888;
        }

            ::-webkit-scrollbar-thumb:hover {
                background: #555;
            }

        #ContentPlaceHolder1_gvAlerts tbody {
            position: relative;
        }

            #ContentPlaceHolder1_gvAlerts tbody tr:first-child {
                position: sticky;
                top: 0px;
            }

            #ContentPlaceHolder1_gvAlerts tbody tr:nth-child(odd) {
                background-color: #d4ebff !important;
                /*background-color:#e7d0ff !important;*/
            }

            #ContentPlaceHolder1_gvAlerts tbody tr:nth-child(even) {
                background-color: #eaf5ff !important;
            }

        /*offcanvas styles ends*/
    </style>
    <script>

        $(document).ready(function () {
            if (document.getElementById("chatbot").classList.contains("main-card")) {
                document.getElementById("chatbot_toggle").children[1].style.display = ""
                document.getElementById("chatbot_toggle").children[0].style.display = "none"

            }
        })

        document.getElementById("chatbot_toggle").onclick = function (e) {
            e.preventDefault();
            if (document.getElementById("chatbot").classList.contains("collapsed")) {
                document.getElementById("chatbot").classList.remove("collapsed")
                document.getElementById("chatbot_toggle").children[0].style.display = "none"
                document.getElementById("chatbot_toggle").children[1].style.display = ""
                setTimeout(addResponseMsg, 1000, "Hi");
            }
            else {
                document.getElementById("chatbot").classList.add("collapsed")
                document.getElementById("chatbot_toggle").children[0].style.display = ""
                document.getElementById("chatbot_toggle").children[1].style.display = "none"
            }
        }
    </script>
    <style>
      @media (min-width: 576px) {
            .modal-dialog {
                /*margin-left:0px !important;
                 margin-left: 2.8% !important*/
            }
        }
        @media (min-width: 1200px) {
            .modal-dialog.modal-lg {
                min-width: 100% !important;
                 /*margin-left: 2.8% !important*/
                 
            }
        }
        .modal-open {
            padding-right: 0px !important;
        }

      
    </style>
</asp:Content>
