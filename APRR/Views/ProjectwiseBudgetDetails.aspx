<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ProjectwiseBudgetDetails.aspx.cs" Inherits="APRR.Views.ProjectwiseBudgetDetails" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
   
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <style>
        .landtoland h6 {
            color: #fff;
            background: #003f6f;
            width: 300px;
            padding: 5px;
            margin-top: 10px;
            margin: auto;
            border-radius: 15px;
            margin-bottom: 15px;
        }
        /*#ContentPlaceHolder1_txtremarks {
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
        }*/
        .mb-pd {
            width: 75%;
        }

            .mb-pd label {
                margin-left: 5px;
            }

        .txtheight {
            height: 0px !important;
        }

        .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
        }

        .card-style1 {
            padding-top: 30px !important;
        }

        .form-control {
            margin-bottom: 20px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
        label {
            font-weight: 600;
            font-size: 14px;
        }

        #ContentPlaceHolder1_pnlform h5 {
            font-size: 16px;
        }

        #ContentPlaceHolder1_pnlform strong {
            font-size: 14px !important;
        }

        #ContentPlaceHolder1_pnlform textarea {
            margin-bottom: 0px !important;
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

            .outer-wrapper table td .form-control {
                margin-bottom: 0px !important;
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

            .mb-input input {
                margin-bottom: 5px;
                width: 100% !important;
            }

            .mb-input {
                display: block !important;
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

        .placeholder {
            background-color: White !important;
        }

        .select-all {
            height: -1px !important;
        }
        /*table header with size increase */
        /*.outer-wrapper th{
            white-space:nowrap !important;
        }*/
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <div class="row">

                    <div class="clearfix">

                        <div class="col-md-16">
                            <div class="mb-2">


                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; color: #fff;">Project wise Sanctions </h5>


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
                                <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true"
                                     OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged" >
                                </asp:DropDownList>
                                <asp:HiddenField ID="hdnEdit" runat="server" ></asp:HiddenField>
                            </div>


                        </div>

                       
                        <asp:Panel ID="pnlform" runat="server" Visible="false">
                        <div  style="margin-top: 10px">

                             <div class="row">
                                <div class="col-md-6">
                                    <div class="forms1 outer-wrapper btn-font pnform" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 10px 0px 10px !important">
                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Administrative Sanctions :</h5>

                            </div>

                            <div class="row">
                                 <div class="col-md-6  mb-3">
                                    <label>GO/AS Order No.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtASOrderNo" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                        TargetControlID="txtASOrderNo" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>" FilterMode="InvalidChars">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                 <div class="col-md-6  mb-3">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtASDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                 
                                
                            </div>
                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtASAmount" runat="server" CssClass="form-control decimal" onkeypress="javascript:return CheckZeroSeries(this.id);" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Upload GO/AS Order<span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flASFile" runat="server" CssClass="form-control" style="float:left" ></asp:FileUpload>
                                    <asp:HyperLink ID="hlASDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>
                                    <asp:HiddenField ID="hdnASFilepath" runat="server" />
                                </div>
                                 
                            </div>

                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Techinical Sanctions :</h5>

                            </div>

                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>GO/TS Order No.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtTSOrderNo" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                        TargetControlID="txtTSOrderNo" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>" FilterMode="InvalidChars">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtTSDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                               
                                
                            </div>

                             <div class="row">
                                  <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtTSAmount" runat="server" CssClass="form-control decimal" onkeypress="javascript:return CheckZeroSeries(this.id);" MaxLength="20"></asp:TextBox>
                                </div>
                                 <div class="col-md-6  mb-3">
                                    <label>Upload GO/TS Order<span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flTSFile" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>
                                    <asp:HiddenField ID="hdnTSFilepath" runat="server" />

                                    <asp:HyperLink ID="hlTSDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                                 
<asp:Panel ID="pnlbs" runat="server" Visible="false">

                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Budget Sanctions :</h5>

                            </div>

                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>GO/BS Order No.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtBSOrderNo" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                        TargetControlID="txtBSOrderNo" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>" FilterMode="InvalidChars">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtBSDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtBSAmount" runat="server" CssClass="form-control decimal" onkeypress="javascript:return CheckZeroSeries(this.id);" MaxLength="20"></asp:TextBox>
                                </div>

                                <div class="col-md-6  mb-3">
                                    <label>Upload GO/BS Order<span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flBSFile" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>
                                    <asp:HiddenField ID="hdnBSFilepath" runat="server" />

                                    <asp:HyperLink ID="hlBSDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                                
                            </div>

                             </asp:Panel>
                            </div>
                            </div>

                            <div class="col-md-6">
                                      
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                       
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                                                        <%--  <a href="#" class="btn-bdr btn text-primary fw-bold m-r10">Add Notes <i class="fa fa-plus-circle"></i></a>
                                        <a href="#" class="btn-bdr btn text-success fw-bold">View Notes <i class="fa fa-book"></i></a>--%>


                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                            <%--<label class="formlabel">Remarks <span style="color: red">*</span> :</label>--%>
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" Height="300" MaxLength="550"  ></asp:TextBox>
                                             <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px;max-height: 760px;overflow: auto; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                       
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%"  class="" style="overflow:hidden;height: 100vh;"  seamless="seamless"></iframe>--%>
                                          
                                        </div>
                                            
                                        <div class="row">
                                               
                                            <asp:HiddenField ID="HiddenField1" runat="server" />
                                        <asp:HiddenField ID="HiddenField2" runat="server" />
                                           
                                            
                                         
                                </div>
                            </div>
                        </div>
                            </div>
                        </div>





                        
                        <div class="row" style="margin-top: 10px">
                            <div class="d-flex justify-content-end mb-input">
                                <asp:Button ID="btnBSSubmit" runat="server" class="btn btn-primary" Text="Submit Budget Sanctions" OnClientClick="return ValidateBS(event);" Style="margin-right: 15px" OnClick="btnBSSubmit_Click" Visible="false" />
                                <asp:Button ID="btnSubmit" runat="server" class="btn btn-primary" Text="Submit AS & TS" OnClientClick="return validatedata(event);" Style="margin-right: 15px" OnClick="btnSubmit_Click" />

                                <asp:Button ID="btnclear" runat="server" class="btn btn-danger" Text="Clear" OnClick="btnclear_Click" />
                            </div>
                        </div>

                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnSubmit" />
                       <asp:PostBackTrigger ControlID="btnBSSubmit" />
                         <asp:PostBackTrigger ControlID="ddlReqNo" />
                        <asp:PostBackTrigger ControlID="btnclear" />
                        <asp:PostBackTrigger ControlID="lnkviewpdf" />
                          <asp:PostBackTrigger ControlID="lnkaddnotes" />

                    </Triggers>
                </asp:UpdatePanel>


            </div>
        </div>

    </section>
     <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
     <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <script type="text/javascript">
        function CheckZeroSeries(id) {
            var Firstval = $('#' + id).val().replace(/[\s\0\n\r]/g, "");
            if (Firstval.indexOf(0) == "0" || Firstval.indexOf(0) == 0) {
                Message('Error', 'Enter Valid Amount', 'error');
             
                $('#' + id).val("");
                $('#' + id).focus();
                return false;
            }
        }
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
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });

        $('.rcdtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //onSelect: function (datetext) {
            //    //console.log($(this).val());
            //    //var datetypevar = $(".rcdtp").datepicker('getDate');
            //    //var copydate = $.datepicker.formatDate('dd/mm/yyyy', datetypevar);
            //    $("#ContentPlaceHolder1_txtlandacqdate").val(datetext);
            //}
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
        $(".rcdtp").on("change", function () {
            $("#ContentPlaceHolder1_txtlandacqdate").val($(this).val());
        })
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

        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
                !(code > 64 && code < 91) && // upper alpha (A-Z)
                !(code > 96 && code < 123)) { // lower alpha (a-z)
                e.preventDefault();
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

       
    </script>
    <script>

        function validatedata(e) {

            debugger;
            if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00" || document.getElementById('<%= ddlProjectName.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('<%= ddlReqNo.ClientID %>').value == "00" || document.getElementById('<%= ddlReqNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlReqNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }



            
            if (document.getElementById('<%= txtASOrderNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter GO/AS Order No.', 'error');
                document.getElementById('<%= txtASOrderNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('<%= txtASDate.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtASDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('<%= txtASAmount.ClientID %>').value == "") {
                Message('Error', 'Please Enter Amount in Sanction Order Rs.', 'error');
                document.getElementById('<%= txtASAmount.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('<%= txtASAmount.ClientID %>').value != "") {
                var amount = document.getElementById('<%= txtASAmount.ClientID %>').value;
                if (parseFloat(amount) <=0) {
                    Message('Error', 'Please Enter valid Amount in Sanction Order Rs.', 'error');
                    document.getElementById('<%= txtASAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
            }
            var flGOASOrder = document.getElementById('<%= flASFile.ClientID %>');//.value;
            var hdnASFilepath = document.getElementById('<%= hdnASFilepath.ClientID %>').value;

            if ((flGOASOrder == "" || flGOASOrder == null || flGOASOrder.files.length == 0) && (hdnASFilepath == "" || hdnASFilepath == null)) {
                //alert("Please Upload GO/AS Order")
                Message('Error', 'Please Upload GO/AS Order', 'error');
                document.getElementById('<%= flASFile.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flGOASOrder != null && flGOASOrder.files != null && flGOASOrder.files.length > 0 && typeof (flGOASOrder.files) != undefined) {

                if (flGOASOrder.files[0].type != "application/pdf") {
                    //alert("Upload GO/AS Order File .pdf file only");
                    Message('Error', 'Upload GO/AS Order File .pdf file only', 'error');
                    document.getElementById("<%=flASFile.ClientID %>").focus();
                    e.preventDefault();
                    return false;
                }


            }

            if (document.getElementById('<%= txtTSOrderNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter GO/TS Order No.', 'error');
                document.getElementById('<%= txtTSOrderNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('<%= txtTSDate.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtTSDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('<%= txtTSAmount.ClientID %>').value == "") {
                Message('Error', 'Please Enter Amount in Sanction Order Rs.', 'error');
                document.getElementById('<%= txtTSAmount.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('<%= txtTSAmount.ClientID %>').value != "") {
                var amount = document.getElementById('<%= txtTSAmount.ClientID %>').value;
                if (parseFloat(amount) <=0) {
                    Message('Error', 'Please Enter valid Amount in Sanction Order Rs.', 'error');
                    document.getElementById('<%= txtTSAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
            }
            var flGOTSOrder = document.getElementById('<%= flTSFile.ClientID %>');//.value;
            var hdnTSFilepath = document.getElementById('<%= hdnTSFilepath.ClientID %>').value;

            if ((flGOTSOrder == "" || flGOTSOrder == null || flGOTSOrder.files.length == 0) && (hdnTSFilepath == "" || hdnTSFilepath == null)) {
                //alert("Please Upload GO/TS Order")
                Message('Error', 'Please Upload GO/TS Order', 'error');
                document.getElementById('<%= flTSFile.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flGOTSOrder != null && flGOTSOrder.files != null && flGOTSOrder.files.length > 0 && typeof (flGOTSOrder.files) != undefined) {

                if (flGOTSOrder.files[0].type != "application/pdf") {
                    //alert("Upload GO/TS Order File .pdf file only");
                    Message('Error', 'Upload GO/TS Order File .pdf file only', 'error');
                    document.getElementById("<%=flTSFile.ClientID %>").focus();
                    e.preventDefault();
                    return false;
                }


            }
              if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Remarks', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
                return false;
            }

        return true;
        }

        function ValidateBS(e) {
                    if (document.getElementById('<%= txtBSOrderNo.ClientID %>').value == "") {
                    Message('Error', 'Please Enter GO/BS Order No.', 'error');
                    document.getElementById('<%= txtBSOrderNo.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                if (document.getElementById('<%= txtBSDate.ClientID %>').value == "") {
                    Message('Error', 'Please Select Date', 'error');
                    document.getElementById('<%= txtBSDate.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                if (document.getElementById('<%= txtBSAmount.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Amount in Sanction Order Rs.', 'error');
                    document.getElementById('<%= txtBSAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                var flGOBSOrder = document.getElementById('<%= flBSFile.ClientID %>');//.value;
                var hdnBSFilepath = document.getElementById('<%= hdnBSFilepath.ClientID %>').value;

                if ((flGOBSOrder == "" || flGOBSOrder == null || flGOBSOrder.files.length == 0) && (hdnBSFilepath == "" || hdnBSFilepath == null)) {
                    //alert("Please Upload GO/BS Order")
                    Message('Error', 'Please Upload GO/BS Order', 'error');
                    document.getElementById('<%= flBSFile.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flGOBSOrder != null && flGOBSOrder.files != null && flGOBSOrder.files.length > 0 && typeof (flGOBSOrder.files) != undefined) {

                    if (flGOBSOrder.files[0].type != "application/pdf") {
                        //alert("Upload GO/BS Order File .pdf file only");
                        Message('Error', 'Upload GO/BS Order File .pdf file only', 'error');
                        document.getElementById("<%=flBSFile.ClientID %>").focus();
                        e.preventDefault();
                        return false;
                    }


                }
             if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Remarks', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
                return false;
            }
            return true;
             
        }
    </script>



</asp:Content>
