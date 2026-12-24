<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NewTest.aspx.cs" Inherits="APRR.Views.NewTest" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>


    <%--<link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />--%>
    <%--<link href="/APRR/assets/DataTables/datatables.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.datatables.net/buttons/2.3.2/css/buttons.dataTables.min.css" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css" rel="stylesheet" />
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>--%>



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
                    padding: 0.925rem 1.875em;
                    line-height: 22px;
                }

                    nav > div ul ul li a:before {
                        top: 6px;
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
        /*.fixed-table-container thead th {
            max-width: 100px;
        }*/
        .table-striped > tbody > tr:nth-of-type(odd) {
            background-color: #fffffff2 !important;
        }
    </style>

    <style type="text/css">
        .pdfHtml5 {
            color: red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:HiddenField ID="hfuserid" runat="server" />
        <asp:HiddenField ID="hfrole" runat="server" />

        <asp:HiddenField ID="hdnStatus" runat="server" />
        <asp:HiddenField ID="hdnIDK" runat="server" />
        <asp:HiddenField ID="hdnProjectID" runat="server" />
        <div>
            <section class="contact-box" style="background: #e5e5e5;">
                <div class="container-fluid">
                    <div class="card-style1">
                        <h5 class="formmainheading" style="text-align: center;">Determination of Market Value</h5>


                        <div class="row" style="display: none;">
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
                                    <table id="tabledata" class="display" style="width: 100%">
                                        <thead>
                                            <tr>
                                                <th>S.No</th>
                                                <th>RSNo</th>
                                                <th>Name Address Intrested Person</th>
                                                <th>Extent Under LA Accress</th>
                                                <th>Market Value Acre</th>
                                                <th>Total Market Value</th>
                                                <th>Factor Value</th>
                                                <th>Amount Allowed Trees</th>
                                                <th>Amount Allowed Structure</th>
                                                <th>Amount Allowed Crops</th>
                                                <th>Amount Damages</th>
                                                <th>Amount Tenant</th>
                                                <th>Compensition Property</th>
                                                <th>Solatium</th>
                                                <th>Additional Market Values 12 Percentage</th>
                                                <th>Total Compensition</th>

                                            </tr>
                                        </thead>
                                        <%-- <thead>
                                            <tr>
                                                <th>Name</th>
                                                <th>Position</th>
                                                <th>Office</th>
                                                <th>Age</th>
                                                <th>Start date</th>
                                                <th>Salary</th>
                                            </tr>
                                        </thead>
                                        <tbody>

                                            <tr>
                                                <td>Angelica Ramos</td>
                                                <td>Chief Executive Officer (CEO)</td>
                                                <td>London</td>
                                                <td>47</td>
                                                <td>2009-10-09</td>
                                                <td>$1,200,000</td>
                                            </tr>
                                            <tr>
                                                <td>Gavin Joyce</td>
                                                <td>Developer</td>
                                                <td>Edinburgh</td>
                                                <td>42</td>
                                                <td>2010-12-22</td>
                                                <td>$92,575</td>
                                            </tr>
                                            <tr>
                                                <td>Jennifer Chang</td>
                                                <td>Regional Director</td>
                                                <td>Singapore</td>
                                                <td>28</td>
                                                <td>2010-11-14</td>
                                                <td>$357,650</td>
                                            </tr>
                                            <tr>
                                                <td>Brenden Wagner</td>
                                                <td>Software Engineer</td>
                                                <td>San Francisco</td>
                                                <td>28</td>
                                                <td>2011-06-07</td>
                                                <td>$206,850</td>
                                            </tr>
                                            <tr>
                                                <td>Fiona Green</td>
                                                <td>Chief Operating Officer (COO)</td>
                                                <td>San Francisco</td>
                                                <td>48</td>
                                                <td>2010-03-11</td>
                                                <td>$850,000</td>
                                            </tr>
                                            <tr>
                                                <td>Shou Itou</td>
                                                <td>Regional Marketing</td>
                                                <td>Tokyo</td>
                                                <td>20</td>
                                                <td>2011-08-14</td>
                                                <td>$163,000</td>
                                            </tr>
                                            <tr>
                                                <td>Michelle House</td>
                                                <td>Integration Specialist</td>
                                                <td>Sydney</td>
                                                <td>37</td>
                                                <td>2011-06-02</td>
                                                <td>$95,400</td>
                                            </tr>
                                            <tr>
                                                <td>Suki Burks</td>
                                                <td>Developer</td>
                                                <td>London</td>
                                                <td>53</td>
                                                <td>2009-10-22</td>
                                                <td>$114,500</td>
                                            </tr>
                                            <tr>
                                                <td>Prescott Bartlett</td>
                                                <td>Technical Author</td>
                                                <td>London</td>
                                                <td>27</td>
                                                <td>2011-05-07</td>
                                                <td>$145,000</td>
                                            </tr>
                                            <tr>
                                                <td>Gavin Cortez</td>
                                                <td>Team Leader</td>
                                                <td>San Francisco</td>
                                                <td>22</td>
                                                <td>2008-10-26</td>
                                                <td>$235,500</td>
                                            </tr>
                                            <tr>
                                                <td>Martena Mccray</td>
                                                <td>Post-Sales support</td>
                                                <td>Edinburgh</td>
                                                <td>46</td>
                                                <td>2011-03-09</td>
                                                <td>$324,050</td>
                                            </tr>
                                            <tr>
                                                <td>Unity Butler</td>
                                                <td>Marketing Designer</td>
                                                <td>San Francisco</td>
                                                <td>47</td>
                                                <td>2009-12-09</td>
                                                <td>$85,675</td>
                                            </tr>
                                            <tr>
                                                <td>Howard Hatfield</td>
                                                <td>Office Manager</td>
                                                <td>San Francisco</td>
                                                <td>51</td>
                                                <td>2008-12-16</td>
                                                <td>$164,500</td>
                                            </tr>
                                            <tr>
                                                <td>Hope Fuentes</td>
                                                <td>Secretary</td>
                                                <td>San Francisco</td>
                                                <td>41</td>
                                                <td>2010-02-12</td>
                                                <td>$109,850</td>
                                            </tr>
                                            <tr>
                                                <td>Vivian Harrell</td>
                                                <td>Financial Controller</td>
                                                <td>San Francisco</td>
                                                <td>62</td>
                                                <td>2009-02-14</td>
                                                <td>$452,500</td>
                                            </tr>
                                            <tr>
                                                <td>Timothy Mooney</td>
                                                <td>Office Manager</td>
                                                <td>London</td>
                                                <td>37</td>
                                                <td>2008-12-11</td>
                                                <td>$136,200</td>
                                            </tr>
                                            <tr>
                                                <td>Jackson Bradshaw</td>
                                                <td>Director</td>
                                                <td>New York</td>
                                                <td>65</td>
                                                <td>2008-09-26</td>
                                                <td>$645,750</td>
                                            </tr>
                                            <tr>
                                                <td>Olivia Liang</td>
                                                <td>Support Engineer</td>
                                                <td>Singapore</td>
                                                <td>64</td>
                                                <td>2011-02-03</td>
                                                <td>$234,500</td>
                                            </tr>
                                            <tr>
                                                <td>Bruno Nash</td>
                                                <td>Software Engineer</td>
                                                <td>London</td>
                                                <td>38</td>
                                                <td>2011-05-03</td>
                                                <td>$163,500</td>
                                            </tr>
                                            <tr>
                                                <td>Sakura Yamamoto</td>
                                                <td>Support Engineer</td>
                                                <td>Tokyo</td>
                                                <td>37</td>
                                                <td>2009-08-19</td>
                                                <td>$139,575</td>
                                            </tr>
                                            <tr>
                                                <td>Thor Walton</td>
                                                <td>Developer</td>
                                                <td>New York</td>
                                                <td>61</td>
                                                <td>2013-08-11</td>
                                                <td>$98,540</td>
                                            </tr>
                                            <tr>
                                                <td>Finn Camacho</td>
                                                <td>Support Engineer</td>
                                                <td>San Francisco</td>
                                                <td>47</td>
                                                <td>2009-07-07</td>
                                                <td>$87,500</td>
                                            </tr>
                                            <tr>
                                                <td>Serge Baldwin</td>
                                                <td>Data Coordinator</td>
                                                <td>Singapore</td>
                                                <td>64</td>
                                                <td>2012-04-09</td>
                                                <td>$138,575</td>
                                            </tr>
                                            <tr>
                                                <td>Zenaida Frank</td>
                                                <td>Software Engineer</td>
                                                <td>New York</td>
                                                <td>63</td>
                                                <td>2010-01-04</td>
                                                <td>$125,250</td>
                                            </tr>
                                            <tr>
                                                <td>Zorita Serrano</td>
                                                <td>Software Engineer</td>
                                                <td>San Francisco</td>
                                                <td>56</td>
                                                <td>2012-06-01</td>
                                                <td>$115,000</td>
                                            </tr>
                                            <tr>
                                                <td>Jennifer Acosta</td>
                                                <td>Junior Javascript Developer</td>
                                                <td>Edinburgh</td>
                                                <td>43</td>
                                                <td>2013-02-01</td>
                                                <td>$75,650</td>
                                            </tr>
                                            <tr>
                                                <td>Cara Stevens</td>
                                                <td>Sales Assistant</td>
                                                <td>New York</td>
                                                <td>46</td>
                                                <td>2011-12-06</td>
                                                <td>$145,600</td>
                                            </tr>
                                            <tr>
                                                <td>Hermione Butler</td>
                                                <td>Regional Director</td>
                                                <td>London</td>
                                                <td>47</td>
                                                <td>2011-03-21</td>
                                                <td>$356,250</td>
                                            </tr>
                                            <tr>
                                                <td>Lael Greer</td>
                                                <td>Systems Administrator</td>
                                                <td>London</td>
                                                <td>21</td>
                                                <td>2009-02-27</td>
                                                <td>$103,500</td>
                                            </tr>
                                            <tr>
                                                <td>Jonas Alexander</td>
                                                <td>Developer</td>
                                                <td>San Francisco</td>
                                                <td>30</td>
                                                <td>2010-07-14</td>
                                                <td>$86,500</td>
                                            </tr>
                                            <tr>
                                                <td>Shad Decker</td>
                                                <td>Regional Director</td>
                                                <td>Edinburgh</td>
                                                <td>51</td>
                                                <td>2008-11-13</td>
                                                <td>$183,000</td>
                                            </tr>
                                            <tr>
                                                <td>Michael Bruce</td>
                                                <td>Javascript Developer</td>
                                                <td>Singapore</td>
                                                <td>29</td>
                                                <td>2011-06-27</td>
                                                <td>$183,000</td>
                                            </tr>
                                            <tr>
                                                <td>Donna Snider</td>
                                                <td>Customer Support</td>
                                                <td>New York</td>
                                                <td>27</td>
                                                <td>2011-01-25</td>
                                                <td>$112,000</td>
                                            </tr>
                                        </tbody>--%>
                                    </table>
                                </div>

                            </div>
                        </div>





                    </div>

                </div>

            </section>


            <%--   <script src="../Styles/jQuery.min.js"></script>--%>

            <%--   <script type="text/javascript" src="  https://code.jquery.com/jquery-3.5.1.js"></script>--%>

            <%--            <script type="text/javascript" src="https://cdn.datatables.net/1.13.1/js/jquery.dataTables.min.js"></script>
            <script type="text/javascript" src="https://cdn.datatables.net/buttons/2.3.2/js/dataTables.buttons.min.js"></script>
            <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/pdfmake.min.js"></script>
            <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/pdfmake/0.1.53/vfs_fonts.js"></script>
            <script type="text/javascript" src="https://cdn.datatables.net/buttons/2.3.2/js/buttons.html5.min.js"></script>--%>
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
            <%--   <script src="CustomJS/TestSample.js"></script>--%>


            <script type="text/javascript">
                //$(function () {
                $(document).ready(function () {
                    BindFinal();
                });
                //});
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


                    debugger;
                    $.ajax({
                        type: "POST",
                        url: "NewTest.aspx/GetFinalValDetails",
                        data: "{'DistID':'" + DistId + "','ProjectID':'" + ProjectId + "','RequisitionNo':'" + ReqNo + "','PINID':'" + PNID + "','DDID':'" + DDID + "',}",
                        contentType: "application/json; charset=utf-8",
                        dataType: "json",
                        success: function (data) {
                            var Result = data.d;
                            Result = $("[id*=tabledata]").DataTable(
                            //$("#tabledata]").DataTable(
                     {
                         bLengthChange: true,
                         lengthMenu: [[5, 10, -1], [5, 10, "All"]],
                         bFilter: true,
                         bSort: true,
                         bPaginate: true,
                         data: data.d,

                         columns: [
           { 'data': 'IDK' },
          { 'data': 'RSNo' },
        { 'data': 'Name_Address_IntrstedPersion' },
        { 'data': 'Extent_Under_LA_Accress' },
        { 'data': 'Market_Value_Acre' },
        { 'data': 'Total_Market_Value' },
        { 'data': 'Factor_Value' },
        { 'data': 'Amount_Allowed_Trees' },
          { 'data': 'Amount_Allowed_Structure' },
         { 'data': 'Amount_Allowed_Crops' },
         { 'data': 'Amount_Damages' },
         { 'data': 'Amount_Tenant' },
         { 'data': 'Compensition_Property' },
         { 'data': 'Solatium' },
          { 'data': 'Additional_Market_Values_12_Percentage' },
           { 'data': 'Total_Compensition' }
                         ],
                         buttons: [
                             {
                                 extend: 'copyHtml5',
                                 text: '<i class="fa fa-files-o"></i>',
                                 titleAttr: 'Copy'
                             },
                             {
                                 extend: 'excelHtml5',
                                 text: '<i class="fa fa-file-excel-o"></i>',
                                 titleAttr: 'Excel'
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

            <%--<script type="text/javascript">
                $(document).ready(function () {
                    $('#example').DataTable({
                        dom: 'Bfrtip',
                        buttons: [
                            {
                                extend: 'copyHtml5',
                                text: '<i class="fa fa-files-o"></i>',
                                titleAttr: 'Copy'
                            },
                            {
                                extend: 'excelHtml5',
                                text: '<i class="fa fa-file-excel-o"></i>',
                                titleAttr: 'Excel'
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
                });
            </script>--%>
        </div>
    </form>
</body>
</html>
