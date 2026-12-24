<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="DLNCProceedingsConsent.aspx.cs" Inherits="APRR.Views.DLNCProceedingsConsent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <link href="../Styles/Datatables/jquery.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/buttons.dataTables.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/font-awesome.min.css" rel="stylesheet" />
    <link href="../Styles/Datatables/fixedHeader.dataTables.min.css" rel="stylesheet" />
    <%--<script src="../assets/bootstrap.min.js"></script>--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style type="text/css">
        /*.btn.disabled, .btn:disabled, fieldset:disabled .btn {
            color: var(--bs-btn-disabled-color);
            pointer-events: none;
            background-color: var(--bs-btn-disabled-bg);
        }*/
        .aspNetDisabled {
            color: var(--bs-btn-disabled-color);
            pointer-events: none;
            background-color: var(--bs-btn-disabled-bg);
        }
         button.dt-button i.fa-file-excel-o {
            color: green;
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

        @keyframes spinner {
            to {
                transform: rotate(360deg);
            }
        }

        .spinner:before {
            content: '';
            box-sizing: border-box;
            position: absolute;
            top: 50%;
            left: 50%;
            width: 20px;
            height: 20px;
            margin-top: -10px;
            margin-left: -10px;
            border-radius: 50%;
            border: 2px solid #ccc;
            border-top-color: #333;
            animation: spinner .6s linear infinite;
        }
    </style>
    <style>
        .text-left {
            text-align: center;
        }

        .text-right {
            text-align: right;
        }

        .alert-info table {
            margin: auto;
        }

        .alert-info label {
            margin-left: 5px;
        }

        .formmainheading {
            display: inline-block !important;
            width: auto !important;
        }


        .mb-mr {
            margin: 0px !important;
        }

            .mb-mr input {
                width: 100% !important;
            }

        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }


        .dis {
            background: #e9ecef !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
        }

        .auto-style1 {
            text-decoration: underline;
        }

        .form-control:disabled {
            background-color: #e9ecef;
        }

        .form-control {
            height: 37px;
        }

        .gen {
            margin: auto;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        span.select2-selection {
            height: 36px !important;
        }
    </style>
    <style>
        .form-group {
            position: relative;
        }

        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }

        .outerCon {
            overflow: hidden;
        }

        #ContentPlaceHolder1_pnlupload input {
            margin-bottom: 0px;
        }

        .outerCon iframe {
            width: inherit;
            height: inherit;
            overflow-x: hidden;
            overflow-y: scroll;
        }

            .outerCon iframe::-webkit-scrollbar {
                display: none;
            }

        .icon {
            display: none;
        }



        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
        }


        .hl {
            color: #fff !important;
            font-weight: bold !important;
            background: #ff7600;
            border-color: #ff7600;
            background-color: #ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
        }




        /*.btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }*/

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        #tblDLNC tfoot tr th {
            background: #003f6f !important;
            color: white !important;
            font-size: 20px;
        }

        textarea {
            height: 25em;
        }

        .outer-wrapper {
            height: 530px !important;
        }
    </style>

  

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="scp1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <asp:HiddenField ID="hfuserid" runat="server" />
        <asp:HiddenField ID="hfCal" runat="server" />
        <div class="container">
            <div class="card-style1" style="padding-top: 10px;">
                <div class="row">
                    <div class="clearfix">
                        <div class="col-md-16">
                            <div class="mb-2">
                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Enter the Details of District Level Negotiation Committee (DLNC) Proceedings </h5>
                            </div>
                        </div>
                    </div>

                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-3" style="padding: 17px 23px">
                                <div class="alert alert-info p-2 mx-auto" style="margin-right: 20px;">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <%--  Selected="True"--%>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <label>Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Form C ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlfromc" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <asp:Panel ID="pnlform" runat="server" Visible="false">
                            <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                                <div class="col-sm-10">
                                    <label>Enter the Details of District Level Negotiation Committee Meeting :</label>

                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Date of Meeting <span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtMeetingDate" runat="server" CssClass="form-control dtp" onkeypress="return false" AutoComplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Time <span style="color: red;">*</span>:</label>
                                    <asp:DropDownList ID="ddlTime" runat="server" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3">
                                    <label>Place  of DLNC  Meeting Held<span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtMeetingPlace" runat="server" CssClass="form-control" TextMode="MultiLine" AutoComplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Upload the Attendence of DLNC Meeting <span style="color: red;">*</span>:</label>
                                    <asp:FileUpload runat="server" ID="DLNCAttendenceFile" CssClass="form-control" />
                                    <asp:HiddenField ID="txtfileDLNCAttendenceFile" runat="server" />
                                    <asp:HyperLink ID="h1fileDLNCAttendenceFile" Target="_blank" CssClass="btn btn-primary pull-center" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                            </div>
                            <%--upload attendence--%>
                            <%--<div class="row">
                                <div class="col-sm-9"></div>
                                <div class="col-sm-3" runat="server" id="divDLNCAttendence" visible="false">
                                    <asp:HiddenField ID="txtfileDLNCAttendenceFile" runat="server" />
                                    <asp:HyperLink ID="h1fileDLNCAttendenceFile" Target="_blank" CssClass="btn btn-primary pull-right" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                            </div>--%>
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Upload the Minutes of DLNC Meeting<span style="color: red;">*</span>:</label>
                                    <asp:FileUpload runat="server" ID="DLNCMinutesFile" CssClass="form-control" />
                                    <asp:HiddenField ID="txtfileDLNCMinutesFile" runat="server" />
                                    <asp:HyperLink ID="h1fileDLNCMinutesFile" Target="_blank" CssClass="btn btn-primary pull-center" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>

                                <div class="col-sm-3">
                                    <label>Enter Basic Value (per Acre/Sq.Yards in Rs.)<span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtBasicValue" runat="server" onkeypress="Preventfirst(this.id)" CssClass="form-control decimal clsbase" AutoComplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Upload Supporting Document<span style="color: red;">*</span>:</label>
                                    <asp:FileUpload runat="server" ID="SupprtingDocFile" CssClass="form-control" />
                                    <asp:HiddenField ID="txtfileSupprtingDocFile" runat="server" />
                                    <asp:HyperLink ID="h1fileSupprtingDocFile" Target="_blank" CssClass="btn btn-primary pull-center" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                                <div class="col-sm-3">
                                    <label>Select Multiplication factor<span style="color: red;">*</span>:</label>
                                    <asp:DropDownList ID="ddlMultificationFactor" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="Select" Value="0"></asp:ListItem>
                                        <asp:ListItem Text="Urban-1" Value="1.00"></asp:ListItem>
                                        <asp:ListItem Text="Rural-1.25" Value="1.25"></asp:ListItem>
                                        <asp:ListItem Text="Tribal-1.5" Value="1.50"></asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <%--<div class="row">
                                <div class="col-sm-3" runat="server" id="divDLNCMinutesFile" visible="false">
                                    <asp:HiddenField ID="txtfileDLNCMinutesFile" runat="server" />
                                    <asp:HyperLink ID="h1fileDLNCMinutesFile" Target="_blank" CssClass="btn btn-primary pull-right" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                                <div class="col-sm-3"></div>

                                <div class="col-sm-3" runat="server" id="divSupprtingDocFile" visible="false">
                                    <asp:HiddenField ID="txtfileSupprtingDocFile" runat="server" />
                                    <asp:HyperLink ID="h1fileSupprtingDocFile" Target="_blank" CssClass="btn btn-primary pull-right" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                                <div class="col-sm-3"></div>
                            </div>--%>
                            <div class="row">
                                <div class="col-sm-6">
                                    <label>Enter the Achived Amount under the Provisions of sections 30 and 31 of the RFCTLARR Act 2013 read with rules 26 to 28 of AP RFCTLARR rules, 2014. ( per Acre/Sq.Yards in Rs.)<span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtAchivedAmount" runat="server" Enabled="false" onkeypress="Preventfirst(this.id)" CssClass="form-control decimal" ReadOnly="true" AutoComplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-6 mt-3">
                                    <label>Enter the Requested Amount of Farmers/Land owners (per Acre/Sq.Yards in Rs.)<span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtRequestedAmount" runat="server" onkeypress="Preventfirst(this.id)" CssClass="form-control decimal" AutoComplete="off"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <label>Enter the Agreed Amount of DLNC (per Acre/Sq.Yards in Rs.)<span style="color: red;">*</span>:</label>
                                    <asp:TextBox ID="txtAgreedAmount" runat="server" onkeypress="Preventfirst(this.id)" CssClass="form-control decimal clsaggr" AutoComplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Upload the final Proceedings/Order of the DLNC<span style="color: red;">*</span>:</label>
                                    <asp:FileUpload runat="server" ID="FinalProceedingsFile" CssClass="form-control" />
                                     <asp:HiddenField ID="txtfileFinalProceedings" runat="server" />
                                    <asp:HyperLink ID="h1fileFinalProceedings" Target="_blank" CssClass="btn btn-primary pull-center"  runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                               <%-- <div class="col-sm-3">
                                    <asp:HiddenField ID="txtfileFinalProceedings" runat="server" />
                                    <asp:HyperLink ID="h1fileFinalProceedings" Target="_blank" CssClass="btn btn-primary pull-right" Style="margin-top: 22px" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>--%>
                            </div>
                            <div class="row" id="divload">
                                <div class="loading" style="align-content:center">
                                    loading. Please wait.<br />
                                    <br />
                                    <img src="../assets/images/loader.gif" />
                                </div>

                            </div>

                            <div class="row" id="divTable" runat="server">
                                <div class="col-xl-12">
                                    <div class="">
                                        <div class="card-body mt-3" style="padding: 5px;">
                                            <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px; overflow-x: scroll">

                                                <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Land Parcel Wise Amount Details</h6>
                                                <asp:Label runat="server" ID="lblSno"></asp:Label>
                                                <table id="tblDLNC" class="table table-bordered" style="margin-bottom: 10px;">
                                                    <thead>
                                                        <%--SNO	SurveyNo	PattadharExtent	ExtentSelection	AreaUnderRequisition	Agreed_Amount	Amount_per_Total_Extent	Excess_Amount_Achieved--%>
                                                        <%--//SNO SurveyNo PattadharExtent ExtentSelection AreaUnderRequisition AgreedAmount AmountPerTotalExtent ExcessAmountAchieved--%>
                                                        <tr>
                                                            <th>S.No</th>
                                                            <th>Survey No</th>
                                                            <th>Extent(In Acres.)</th>
                                                            <th>Agreed Amount Per Acre. (In Rs.)</th>
                                                            <th>Amount on Total Extent (In Rs.)</th>
                                                            <th>Excess on Achieved Amount(In Rs.)</th>
                                                        </tr>

                                                    </thead>
                                                    <tfoot>
                                                        <tr>
                                                            <th></th>
                                                            <th style="text-align: center">Total</th>
                                                            <th style="text-align: right"></th>
                                                            <th style="text-align: right"></th>
                                                            <th style="text-align: right"></th>
                                                            <th style="text-align: right"></th>
                                                        </tr>
                                                    </tfoot>
                                                </table>

                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <br />
                            <div class="row">
                                <div class="col-sm-12" style="text-align: right">
                                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" Font-Bold="true" OnClientClick="return Validations();" OnClick="btnSubmit_Click" CssClass="btn btn-primary" />
                                    <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Font-Bold="true" CssClass="btn btn-danger" />
                                </div>
                            </div>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnSubmit" />
                        <asp:PostBackTrigger ControlID="btnClear" />
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                        <asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />
                        <asp:PostBackTrigger ControlID="ddlfromc" />

                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>
    </section>
    <script src="/APRR/Styles/Datatables/jquery.dataTables.min.js"></script>
    <script type="text/javascript">

        var date = new Date();
        var currentDate = date.getDate();
        var Cmonth = date.getMonth();
        var Cdate = date.getDate();
        var Cyear = date.getFullYear();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            //startDate: "currentDate",
            startDate: "currentDate",
            //minDate: 0,
            //minDate: date,
            //minDate: new Date(Cyear, Cmonth, Cdate),
            maxDate: date,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            // minDate: 0,
            yearRange: "-0:+100",
        });

        $("#ContentPlaceHolder1_ddlMultificationFactor").change(function () {
            cal();
        });



        var $clsbase = $(".clsbase");
        $clsbase.on('input', function () {

            cal();
        });
        function cal() {
            if (document.getElementById("ContentPlaceHolder1_txtBasicValue").value !== "" && document.getElementById("ContentPlaceHolder1_ddlMultificationFactor").value !== "0") {
                var BasicValue = document.getElementById("ContentPlaceHolder1_txtBasicValue").value;
                var MultificationFactor = document.getElementById("ContentPlaceHolder1_ddlMultificationFactor").value;
                var AchivedAmount;
                AchivedAmount = BasicValue * MultificationFactor * 2;
                document.getElementById("ContentPlaceHolder1_txtAchivedAmount").value = AchivedAmount;
                document.getElementById("ContentPlaceHolder1_hfCal").value = AchivedAmount;
            }
            else {
                document.getElementById("ContentPlaceHolder1_txtAchivedAmount").value = "0";
                document.getElementById("ContentPlaceHolder1_hfCal").value = "0";
            }

        }

        var $clsaggr = $(".clsaggr");
        $clsaggr.on('input', function () {
            var LandType = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
            var PNID = $("#ContentPlaceHolder1_ddlfromc").val();
            var AgreedAmount = $("#ContentPlaceHolder1_txtAgreedAmount").val();
            var txtRequestedAmount = $("#ContentPlaceHolder1_txtRequestedAmount").val();
           
            if ($("#ContentPlaceHolder1_txtBasicValue").val() == "" || $("#ContentPlaceHolder1_txtBasicValue").val() == null || $("#ContentPlaceHolder1_txtBasicValue").val() == undefined) {
                Message('Error', 'Please Basic Value per Acre/Sq.Yards in Rs.', 'error');
                $("#ContentPlaceHolder1_txtBasicValue").val("");
                return false;
            }
            if ($("#ContentPlaceHolder1_ddlMultificationFactor").val() == "0" || $("#ContentPlaceHolder1_ddlMultificationFactor").val() == null || $("#ContentPlaceHolder1_ddlMultificationFactor").val() == undefined) {
                Message('Error', 'Please Select Multiplication Factor', 'error');
                return false;
            }
          
            if ($("#ContentPlaceHolder1_txtRequestedAmount").val() == "" || $("#ContentPlaceHolder1_txtRequestedAmount").val() == null || $("#ContentPlaceHolder1_txtRequestedAmount").val() == undefined) {
                Message('Error', 'Please Enter the Requested Amount of Farmers/Land Owners', 'error');
                $("#ContentPlaceHolder1_txtRequestedAmount").val("");
                return false;
            }
            if (LandType != "" && PNID != "" && AgreedAmount != "" && txtRequestedAmount != "") {
                if (AgreedAmount.length >= 3 && parseInt(AgreedAmount) > 0) {
                    if (parseFloat(txtRequestedAmount) >= parseFloat(AgreedAmount)) {
                        $("#ContentPlaceHolder1_divTable").css("display", "block");
                        if ($.fn.dataTable.isDataTable('#tblDLNC')) {
                            $('#tblDLNC').DataTable().destroy();
                        }
                        GetAmountWiseTable();
                    }
                    else {
                        //Please Enter the Requested Amount of Farmers/Land Owners Enter the Agreed Amount of DLNC
                        $("#ContentPlaceHolder1_txtAgreedAmount").val("");
                        $("#ContentPlaceHolder1_divTable").css("display", "none");
                        Message('Error', 'Please Enter the Agreed Amount of DLNC Should not be Greater than Requested Amount of Farmers/Land Owners', 'error');
                        return false;
                    }
                }
                //$("#divload").show();
                //ShowProgress();

                //$("#divload").hide();
            }
            else {
                $("#ContentPlaceHolder1_divTable").css("display", "none");
                //$("#divload").hide();
            }
            //}

        });
    </script>

    <script type="text/javascript">
        function Preventfirst(txt) {
            var txtbx = txt;
            var extent = document.getElementById('' + txtbx + '').value;
            if (extent.charAt(0) == '.') {
                document.getElementById('' + txtbx + '').value = null;
                return false;
            }
        }

        //only allow decimal values code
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
    </script>

    <script type="text/javascript">
        $(document).ready(function () {


            //$('.tbldatatable').DataTable();


        });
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
        $(function () {
            //$("#ContentPlaceHolder1_divTable").css("display", "none");
            $("#divload").css("display", "none");

        });

        //  $("#ContentPlaceHolder1_txtAgreedAmount").change(function () {
        //$("#ContentPlaceHolder1_txtAgreedAmount").val().length > 4
        //{
        //var LandType = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
        //var PNID = $("#ContentPlaceHolder1_ddlfromc").val();
        //var AgreedAmount = $("#ContentPlaceHolder1_txtAgreedAmount").val();
        //if (LandType != "" && PNID != "" && AgreedAmount != "") {

        //    //$("#divload").show();
        //    //ShowProgress();
        //    $("#divTable").show();
        //    if ($.fn.dataTable.isDataTable('#tblDLNC')) {
        //        $('#tblDLNC').DataTable().destroy();
        //    }
        //    GetAmountWiseTable();
        //    //$("#divload").hide();
        //}
        //else {
        //    $("#divTable").hide();
        //    //$("#divload").hide();
        //}
        //}

        // });
        function GetAmountWiseTable() {

            var txtRequestedAmount = $("#ContentPlaceHolder1_txtRequestedAmount").val();
            var LandType = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
            var PNID = $("#ContentPlaceHolder1_ddlfromc").val();
            var InitialAmount = $("#ContentPlaceHolder1_txtAchivedAmount").val();
            var AgreedAmount = $("#ContentPlaceHolder1_txtAgreedAmount").val();
            var txtBasicValue = $("#ContentPlaceHolder1_txtBasicValue").val();
            //LandType,  PNID,  Amount
            debugger;
            $.ajax({
                type: "POST",
                url: "DLNCProceedingsConsent.aspx/GetDLNCWiseAmountDetails",
                //string LandType, string PNID, string InitialAmount, string AgreedAmount
                data: "{'LandType':'" + LandType + "','PNID':'" + PNID + "','InitialAmount':'" + InitialAmount + "','AgreedAmount':'" + AgreedAmount + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;


                    var table = $('#tblDLNC').DataTable({

                        //bDestroy: true,
                        processing: true,
                        bLengthChange: true,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: true,
                        data: Result,
                        bInfo: true,
                        bPaginate: true,
                        bDestroy: true,
                        Language: {
                            "sEmptyTable": "No records found",
                            loadingRecords: "&nbsp;",
                            "processing": "Loading...",
                            //'loadingRecords': '&nbsp;',
                            //"processing": '<div class="loading"></div>'
                        },
                        columns: [
                             //SNO SurveyNo PattadharExtent ExtentSelection AreaUnderRequisition AgreedAmount AmountPerTotalExtent ExcessAmountAchieved
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'SurveyNo', 'className': 'text-right' },

                                        { 'data': 'AreaUnderRequisition', 'className': 'text-right' },
                                        { 'data': 'AgreedAmount', 'className': 'text-right' },
                                        { 'data': 'AmountPerTotalExtent', 'className': 'text-right' },
                                        { 'data': 'ExcessAmountAchieved', 'className': 'text-right' }],
                        "footerCallback": function (row, data, start, end, display) {
                            var api = this.api(), data;

                            // converting to interger to find total
                            var intVal = function (i) {
                                return typeof i === 'string' ?
                                    i.replace(/[\$,]/g, '') * 1 :
                                    typeof i === 'number' ?
                                    i : 0;
                            };

                            // computing column Total of the complete result 
                            var monTotal = api
                                .column(1)
                                .data()
                                .reduce(function (a, b) {
                                    return intVal(a) + intVal(b);
                                }, 0);

                            var Extent = api
                                    .column(2)
                                    .data()
                                    .reduce(function (a, b) {
                                        return intVal(a) + intVal(b);
                                    }, 0);

                            var AgreedAmount = api
                                .column(3)
                                .data()
                                .reduce(function (a, b) {
                                    return intVal(a) + intVal(b);
                                }, 0);

                            var TotalExtent = api
                                   .column(4)
                                   .data()
                                   .reduce(function (a, b) {
                                       return intVal(a) + intVal(b);
                                   }, 0);

                            var ExcessAmount = api
                                   .column(5)
                                   .data()
                                   .reduce(function (a, b) {
                                       return intVal(a) + intVal(b);
                                   }, 0);


                            // Update footer by showing the total with the reference of the column index 
                            $(api.column(0).footer()).html();
                            $(api.column(1).footer()).html('Total');
                            $(api.column(2).footer()).html(Extent);
                            $(api.column(3).footer()).html(AgreedAmount);
                            $(api.column(4).footer()).html(TotalExtent);
                            $(api.column(5).footer()).html(ExcessAmount);
                        }
                    });

                    //$("#divload").hide();
                },

                error: function (response) {
                    var Res = response;
                }
            });
        }


        function GetAmountWiseTablesubmitted(AgreedAmount) {


            var LandType = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
            var PNID = $("#ContentPlaceHolder1_ddlfromc").val();
            var InitialAmount = $("#ContentPlaceHolder1_txtAchivedAmount").val();

            //LandType,  PNID,  Amount
            debugger;
            $.ajax({
                type: "POST",
                url: "DLNCProceedingsConsent.aspx/GetDLNCWiseAmountDetails",
                //string LandType, string PNID, string InitialAmount, string AgreedAmount
                //data: "{'LandType':'" + LandType + "','PNID':'" + PNID + "','Amount':'" + AgreedAmount + "'}",
                data: "{'LandType':'" + LandType + "','PNID':'" + PNID + "','InitialAmount':'" + InitialAmount + "','AgreedAmount':'" + AgreedAmount + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;


                    var table = $('#tblDLNC').DataTable({

                        //bDestroy: true,
                        processing: true,
                        bLengthChange: true,
                        lengthMenu: [[5, 10, 15, 20, 25, -1], [5, 10, 15, 20, 25, "All"]],
                        bFilter: true,
                        bSort: true,
                        data: Result,
                        bInfo: true,
                        bPaginate: true,
                        //dom: 'Bfrtip',
                        dom: 'Blfrtip',

                        Language: {
                            "sEmptyTable": "No records found",
                            loadingRecords: "&nbsp;",
                            "processing": "Loading...",
                            //'loadingRecords': '&nbsp;',
                            //"processing": '<div class="loading"></div>'
                        },
                        columns: [
                             //SNO SurveyNo PattadharExtent ExtentSelection AreaUnderRequisition AgreedAmount AmountPerTotalExtent ExcessAmountAchieved
                                        { 'data': 'SNO', 'className': 'text-center' },
                                       { 'data': 'SurveyNo', 'className': 'text-right' },

                                        { 'data': 'AreaUnderRequisition', 'className': 'text-right' },
                                        { 'data': 'AgreedAmount', 'className': 'text-right' },
                                        { 'data': 'AmountPerTotalExtent', 'className': 'text-right' },
                                        { 'data': 'ExcessAmountAchieved', 'className': 'text-right' }],
                        buttons: ['excel'],
                        //  {
                        //      extend: 'excelHtml5',
                        //      title: 'Land Parcel Wise Amount Details',
                        //      text: '<i class="fa fa-file-excel-o"></i>',
                        //      titleAttr: 'Excel',
                        //      "oSelectorOpts": { filter: 'applied', order: 'current' },
                        //      exportOptions: {
                        //          modifier: {
                        //              page: 'all'
                        //          },
                        //          format: {
                        //          }
                        //      }
                        //  }
                        //],
                        "footerCallback": function (row, data, start, end, display) {
                            var api = this.api(), data;

                            // converting to interger to find total
                            var intVal = function (i) {
                                return typeof i === 'string' ?
                                    i.replace(/[\$,]/g, '') * 1 :
                                    typeof i === 'number' ?
                                    i : 0;
                            };

                            // computing column Total of the complete result 
                            var monTotal = api
                                .column(1)
                                .data()
                                .reduce(function (a, b) {
                                    return intVal(a) + intVal(b);
                                }, 0);

                            var Extent = api
                                    .column(2)
                                    .data()
                                    .reduce(function (a, b) {
                                        return intVal(a) + intVal(b);
                                    }, 0);

                            var AgreedAmount = api
                                .column(3)
                                .data()
                                .reduce(function (a, b) {
                                    return intVal(a) + intVal(b);
                                }, 0);

                            var TotalExtent = api
                                   .column(4)
                                   .data()
                                   .reduce(function (a, b) {
                                       return intVal(a) + intVal(b);
                                   }, 0);

                            var ExcessAmount = api
                                   .column(5)
                                   .data()
                                   .reduce(function (a, b) {
                                       return intVal(a) + intVal(b);
                                   }, 0);


                            // Update footer by showing the total with the reference of the column index 
                            $(api.column(0).footer()).html();
                            $(api.column(1).footer()).html('Total');
                            $(api.column(2).footer()).html(Extent.toFixed(4));
                            $(api.column(3).footer()).html(AgreedAmount);
                            $(api.column(4).footer()).html(TotalExtent);
                            $(api.column(5).footer()).html(ExcessAmount);
                        }
                    });

                    //$("#divload").hide();
                },

                error: function (response) {
                    var Res = response;
                }
            });
        }
    </script>

    <script type="text/javascript">
        function Validations() {
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG input:radio:checked").val() == undefined) {

                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                return false;
            }

            var Project = $("#ContentPlaceHolder1_ddlProject").val();
            if (Project == "00" || Project == null || Project == undefined) {
                Message('Error', 'Please Select Project', 'error');
                $("#ContentPlaceHolder1_ddlProject").val("");
                return false;
            }

            var Requisition = $("#ContentPlaceHolder1_ddlRequisition").val();
            if (Requisition == "00" || Requisition == null || Requisition == undefined) {
                Message('Error', 'Please Select Requisition', 'error');
                $("#ContentPlaceHolder1_ddlRequisition").val("");
                return false;
            }

            var Formc = $("#ContentPlaceHolder1_ddlfromc").val();
            if (Formc == "00" || Formc == null || Formc == undefined) {
                Message('Error', 'Please Select Form C ID', 'error');
                $("#ContentPlaceHolder1_ddlfromc").val("");
                return false;
            }

            var Meetingdate = $("#ContentPlaceHolder1_txtMeetingDate").val();
            if (Meetingdate == "" || Meetingdate == null || Meetingdate == undefined) {
                Message('Error', 'Please Select Date of Meeting', 'error');
                $("#ContentPlaceHolder1_txtMeetingDate").val("");
                return false;
            }

            var Time = $("#ContentPlaceHolder1_ddlTime").val();
            if (Time == "00" || Time == null || Time == undefined) {
                Message('Error', 'Please Select Time', 'error');
                //$("#ContentPlaceHolder1_ddlTime").val("");
                return false;
            }

            var Place = $("#ContentPlaceHolder1_txtMeetingPlace").val();
            if (Place == "" || Place == null || Place == undefined) {
                Message('Error', 'Please Enter Place of DLNC Meeting Held', 'error');
                $("#ContentPlaceHolder1_txtMeetingPlace").val("");
                return false;
            }
            var fileattendence = document.getElementById('<%= DLNCAttendenceFile.ClientID %>');
            if (fileattendence == "" || fileattendence == null || fileattendence == undefined || fileattendence.files.length == 0) {

                Message('Error', 'Please Upload the Attendence of DLNC Meeting', 'error');
                $("#ContentPlaceHolder1_DLNCAttendenceFile").val("");

                return false;
            }
            else if (fileattendence != null && fileattendence.files != null && fileattendence.files.length > 0 && typeof (fileattendence.files) != undefined) {

                if (fileattendence.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the Attendence of DLNC Meeting (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_DLNCAttendenceFile").val("");
                    return false;
                }
                else if (fileattendence.files[0].size > (1024 * 1024)) {

                    Message('Error', 'Please Upload the Attendence of DLNC Meeting file size Below 1Mb only ', 'error');
                    $("#ContentPlaceHolder1_DLNCAttendenceFile").val("");
                    return false;
                }

            }


            var fileMinutes = document.getElementById('<%= DLNCMinutesFile.ClientID %>');
            if (fileMinutes == "" || fileMinutes == null || fileMinutes == undefined || fileMinutes.files.length == 0) {

                Message('Error', 'Please Upload the Minutes of DLNC Meeting', 'error');
                $("#ContentPlaceHolder1_DLNCMinutesFile").val("");
                return false;
            }
            else if (fileMinutes != null && fileMinutes.files != null && fileMinutes.files.length > 0 && typeof (fileMinutes.files) != undefined) {

                if (fileMinutes.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the Minutes of DLNC Meeting (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_DLNCMinutesFile").val("");
                    return false;
                }
                else if (fileMinutes.files[0].size > (1024 * 1024)) {

                    Message('Error', 'Please Upload the Minutes of DLNC Meeting file size Below 1Mb only ', 'error');
                    $("#ContentPlaceHolder1_DLNCMinutesFile").val("");
                    return false;
                }
            }

            var Basic = $("#ContentPlaceHolder1_txtBasicValue").val();
            if (Basic == "" || Basic == null || Basic == undefined) {
                Message('Error', 'Please Basic Value per Acre/Sq.Yards in Rs.', 'error');
                $("#ContentPlaceHolder1_txtBasicValue").val("");
                return false;
            }

            var fileSupporting = document.getElementById('<%= SupprtingDocFile.ClientID %>');
            if (fileSupporting == "" || fileSupporting == null || fileSupporting == undefined || fileSupporting.files.length == 0) {

                Message('Error', 'Please Upload Supporting Document', 'error');
                $("#ContentPlaceHolder1_SupprtingDocFile").val("");
                return false;
            }
            else if (fileSupporting != null && fileSupporting.files != null && fileSupporting.files.length > 0 && typeof (fileSupporting.files) != undefined) {

                if (fileSupporting.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload Supporting Document (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_SupprtingDocFile").val("");
                    return false;
                }
                else if (fileSupporting.files[0].size > (1024 * 1024)) {

                    Message('Error', 'Please Upload Supporting Document file size Below 1Mb only ', 'error');
                    $("#ContentPlaceHolder1_SupprtingDocFile").val("");
                    return false;
                }
            }

            var Factor = $("#ContentPlaceHolder1_ddlMultificationFactor").val();
            if (Factor == "0" || Factor == null || Factor == undefined) {
                Message('Error', 'Please Select Multiplication Factor', 'error');
                return false;
            }

            var Achived = $("#ContentPlaceHolder1_txtAchivedAmount").val();
            if (Achived == "" || Achived == null || Achived == undefined) {
                Message('Error', 'Please Enter the Achived Amount', 'error');
                $("#ContentPlaceHolder1_txtAchivedAmount").val("");
                return false;
            }

            var Requested = $("#ContentPlaceHolder1_txtRequestedAmount").val();
            if (Requested == "" || Requested == null || Requested == undefined) {
                Message('Error', 'Please Enter the Requested Amount of Farmers/Land Owners', 'error');
                $("#ContentPlaceHolder1_txtRequestedAmount").val("");
                return false;
            }

            var Agreed = $("#ContentPlaceHolder1_txtAgreedAmount").val();
            if (Agreed == "" || Agreed == null || Agreed == undefined) {
                Message('Error', 'Please Enter the Agreed Amount of DLNC', 'error');
                $("#ContentPlaceHolder1_txtAgreedAmount").val("");
                return false;
            }
            var fileProceeding = document.getElementById('<%= FinalProceedingsFile.ClientID %>');
            if (fileProceeding == "" || fileProceeding == null || fileProceeding == undefined || fileProceeding.files.length == 0) {

                Message('Error', 'Please Upload the final Proceedings/Order of the DLNC', 'error');
                $("#ContentPlaceHolder1_fileProceeding").val("");
                return false;
            }
            else if (fileProceeding != null && fileProceeding.files != null && fileProceeding.files.length > 0 && typeof (fileProceeding.files) != undefined) {

                if (fileProceeding.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the final Proceedings/Order of the DLNC (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileProceeding").val("");
                    return false;
                }
                else if (fileProceeding.files[0].size > (1024 * 1024)) {

                    Message('Error', 'Please Upload the final Proceedings/Order of the DLNC file size Below 1Mb only ', 'error');
                    $("#ContentPlaceHolder1_fileProceeding").val("");
                    return false;
                }
            }
            var AgreedAmount = $("#ContentPlaceHolder1_txtAgreedAmount").val();
            var txtRequestedAmount = $("#ContentPlaceHolder1_txtRequestedAmount").val();
            if (parseFloat(txtRequestedAmount) <= parseFloat(AgreedAmount)) 
            {
                $("#ContentPlaceHolder1_txtAgreedAmount").val("");
                $("#ContentPlaceHolder1_divTable").css("display", "none");
                Message('Error', 'Please Enter the Agreed Amount of DLNC Should not be Greater than Requested Amount of Farmers/Land Owners', 'error');
                return false;
            }
            else {
                //Please Enter the Requested Amount of Farmers/Land Owners Enter the Agreed Amount of DLNC
               
            }
            //var Place = $("#ContentPlaceHolder1_txtMeetingPlace").val();
            //if (Place == "" || Place == null || Place == undefined) {
            //    Message('Error', 'Please Enter Place of DLNC Meeting Held', 'error');
            //    $("#ContentPlaceHolder1_txtMeetingPlace").val("");
            //    return false;
            //}
        }
    </script>

</asp:Content>

