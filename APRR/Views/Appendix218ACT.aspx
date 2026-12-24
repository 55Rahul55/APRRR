<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix18ACT.Master" AutoEventWireup="true" CodeBehind="Appendix218ACT.aspx.cs" Inherits="APRR.Views.Appendix218ACT" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../assets/js/jquery.3.6.0.min.js" type="text/javascript"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/DatePicker.css" rel="stylesheet" />--%>
    <%--<link href="../assets/bootstrap.min.css" rel="stylesheet" />--%>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>



    <script type="text/javascript">

        $(function () {
            debugger;
            if ($('#<%=RadioButtonListSecFlag.ClientID%> input:checked').val() == 'Y') {
                $('#ContentPlaceHolder1_divSecfileUpload').css("display", "block");
                $('#divSecfileUpload').show();
            }
            else if ($('#<%=RadioButtonListSecFlag.ClientID%> input:checked').val() == 'Y') {
                $('#divSecfileUpload').show();
                $('#ContentPlaceHolder1_divSecfileUpload').css("display", "block");
            }
            else {
                $("#divSecfileUpload").hide();
                $('#ContentPlaceHolder1_divSecfileUpload').css("display", "none");
            }


            $('#<%=RadioButtonListSecFlag.ClientID%> input').change(function () {

                if ($('#<%=RadioButtonListSecFlag.ClientID%> input:checked').val() == 'Y') {
                    $('#divSecfileUpload').show();
                    $('#ContentPlaceHolder1_divSecfileUpload').css("display", "block");

                }
                else {
                    $("#divSecfileUpload").hide();
                    $('#ContentPlaceHolder1_divSecfileUpload').css("display", "none");
                }
            });

        });

    </script>
    <script>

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
        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
              !(code > 64 && code < 91) && // upper alpha (A-Z)
              !(code > 96 && code < 123) && !(code == 32) && (code >= 32 && code <= 32)) { // lower alpha (a-z)
                e.preventDefault();
            }
            //((code>=32 && code<=32)||)
        }

        function validate(e) {
            debugger;

            if (document.getElementById('ContentPlaceHolder1_txtTotalArea').value == "") {
                Message('Error', 'Please Enter Total area under Requisition (in acres/Sq.yards)', 'error');
                document.getElementById('ContentPlaceHolder1_txtTotalArea').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtPurposeofAcquisition').value == "") {
                Message('Error', 'Please Enter Purpose of Acquisition(in detail) ', 'error');
                document.getElementById('ContentPlaceHolder1_txtPurposeofAcquisition').focus();
                return false;
            }

            var rb = document.getElementById("<%=rbtnlstYesNo.ClientID%>");
            var radio = rb.getElementsByTagName("input");
            var isChecked = false;
            var checkvalue = "";
            for (var i = 0; i < radio.length; i++) {
                if (radio[i].checked) {
                    isChecked = true;
                    checkvalue = radio[i].value;
                    break;
                }
            }
            if (!isChecked) {
                //alert("Please select an option!");
                Message('Error', 'Please Select Are any religious structures, grave yard or tomb etc proposed for acquisition', 'error');
                e.preventDefault();
                return false;
            }
            else if (checkvalue == "Y") {
                if (document.getElementById('ContentPlaceHolder1_txtReasons').value == "") {
                    Message('Error', 'Please Enter If yes, reasons for inclusion', 'error');
                    document.getElementById('ContentPlaceHolder1_txtReasons').focus();
                    e.preventDefault();
                    return false;
                }

            }

            if ($('#ContentPlaceHolder1_RadioButtonListSecFlag').find('input:checked').length == 0) {
                Message('Error', 'Are you authorised to rise the requisition as per Rule 3 of Chapter-II of RFCT in LA, R&R Act 2013,Rule 2014.', 'error');
                $('#ContentPlaceHolder1_RadioButtonListSecFlag').focus();
                return false;
            }

            if ($("#<%=RadioButtonListSecFlag.ClientID%> input:checked").val() != '') {
                if ($("#<%=RadioButtonListSecFlag.ClientID%> input:checked").val() == 'Y') {

                    var flFiledMap = document.getElementById('<%= FileUploadSecFile.ClientID %>');//.value;
                    var txtCombinedFilepath = document.getElementById('<%= HiddenSecFile.ClientID %>').value;
                    //txtCombinedFilepath
                    //alert(txtCombinedFilepath);
                    if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0) && (txtCombinedFilepath == "" || txtCombinedFilepath == null)) {
                        //alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)")
                        Message('Error', 'Please Upload the Authorisation GO given by the Secretary of the Concerned Department', 'error');
                        document.getElementById('<%= FileUploadSecFile.ClientID %>').focus();
                        //e.preventDefault();
                        return false;
                    }
                    else if (flFiledMap != null && flFiledMap.files != null && flFiledMap.files.length > 0) {
                        if (flFiledMap.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload the Authorisation GO given by the Secretary of the Concerned Department .pdf file only ', 'error');
                            document.getElementById("<%=FileUploadSecFile.ClientID %>").focus();
                            return false;
                        }
                    }

            }
        }
            //New
        var flFiledMapA1 = document.getElementById('<%= FileuploadA1.ClientID %>');//.value;
            var txtCombinedFilepathA1 = document.getElementById('<%= HiddenA1.ClientID %>').value;
            if ((flFiledMapA1 == "" || flFiledMapA1 == null || flFiledMapA1.files.length == 0) && (txtCombinedFilepathA1 == "" || txtCombinedFilepathA1 == null)) {
                Message('Error', 'Please Upload the Form (A1)', 'error');
                document.getElementById('<%= FileuploadA1.ClientID %>').focus();
                document.getElementById('<%= FileuploadA1.ClientID %>').value = "";
                return false;
            }
            else if (flFiledMapA1 != null && flFiledMapA1.files != null && flFiledMapA1.files.length > 0) {
                if (flFiledMapA1.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload the Form (A1) .pdf file only ', 'error');
                    document.getElementById("<%=FileuploadA1.ClientID %>").focus();
                    document.getElementById('<%= FileuploadA1.ClientID %>').value = "";
                            return false;
                        }
                    }
            //New FormA2
                var flFiledMapA2 = document.getElementById('<%= FileuploadA2.ClientID %>');//.value;
            var txtCombinedFilepathA2 = document.getElementById('<%= HiddenA2.ClientID %>').value;
            if ((flFiledMapA2 == "" || flFiledMapA2 == null || flFiledMapA2.files.length == 0) && (txtCombinedFilepathA2 == "" || txtCombinedFilepathA2 == null)) {
                Message('Error', 'Please Upload the Form (A2)', 'error');
                document.getElementById('<%= FileuploadA2.ClientID %>').focus();
                document.getElementById('<%= FileuploadA2.ClientID %>').value = "";
                return false;
            }
            else if (flFiledMapA2 != null && flFiledMapA2.files != null && flFiledMapA2.files.length > 0) {
                if (flFiledMapA2.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload the Form (A2) .pdf file only ', 'error');
                    document.getElementById("<%=FileuploadA2.ClientID %>").focus();
                     document.getElementById('<%= FileuploadA2.ClientID %>').value = "";
                            return false;
                        }
                    }

                ShowProgress();
            }



    </script>
    <style>
        .tabbed.round ul li.app2,
        .tabbed.round ul li.app2:before,
        .tabbed.round ul li.app2:after {
            background: #ed9841 !important;
        }

        .card-style1 {
            padding-top: 30px !important;
        }
    </style>
    <script type="text/javascript">
        /*  $('app1a').removeclassname('active');
          $('app1b').removeclassname('active');
          $('app3').removeclassname('active');*/
    </script>
    <style>
        /*.form-control {
            margin-bottom: 5px;
            height: 50px;
        }*/

        .on-lable label {
            float: left;
            width: 70%;
        }

        label {
            font-weight: 600;
            font-size: 15px;
            height: 40px;
            padding: 0px;
            padding-left: 8px;
        }

        .backs {
            background: #0000001f !important;
            overflow: hidden;
            margin-bottom: 5px;
        }

            .backs label {
                font-weight: 400;
                padding: 5px;
                height: 50px;
            }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 8px 14px;
            font-size: 12px;
        }

        .remarks .form-control {
            height: 35px;
        }

        .file-s {
            margin-bottom: 20px;
        }

            .file-s input {
                width: 100%;
                padding: 2px;
            }

        .contact-box table td {
            padding: 13px 5px 0px !important;
        }

        .contact-box table tr {
            background: #fff !important;
        }

        @media(max-width:990px) {
            .float-end input:first-child {
                padding: 6px 8px;
            }

            .float-end {
                padding: 10px 0px;
            }
        }
    </style>
    <%--  <style>
        .ajax__calendar.ajax_calendar_container {
            z-index: 100 !important;
        }

        .ajax__calendar_body {
            height: 200px !important;
        }

        /*.main-content {
            overflow: visible !important;
        }*/

        .ajax__calendar_dayname {
            width: 5px !important;
        }


        .ajax__calendar_container {
            width: 15% !important;
        }
        /*all days*/
        .ajax__calendar {
            width: 130% !important;
        }

        .ajax__calendar_body {
            width: 100% !important;
        }

        .ajax__calendar_container TABLE {
            width: 100% !important;
        }

        .ajax__calendar_today {
            padding-top: 0px !important;
        }
    </style>--%>

    <style type="text/css">
        .ui-datepicker-month, .ui-datepicker-year {
            color: #167f92 !important;
        }
    </style>


    <style type="text/css">
        .ui-datepicker-month, .ui-datepicker-year {
            color: #167f92;
        }

        .table > tbody > tr > td {
            padding: 0px !important;
        }

        .col-md-3 {
            width: 30% !important;
        }

        td label {
            margin-right: 15px;
        }

        .select2-container {
            width: 70% !important;
        }

        .alert-success span {
            font-size: 14px;
        }
    </style>

    <style type="text/css">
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


    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />

    <div class="loading" align="center">
        Saving. Please wait.<br />
        <br />

        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
    </div>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix to Form - B(1) </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>






                        <div class="row">
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Name of the Project <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtProjectName" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Total area under Requisition (in acres/Sq.yards)<span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtTotalArea" runat="server" CssClass="form-control"></asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                        TargetControlID="txtTotalArea" ValidChars="0123456789.">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Purpose of Acquisition(in detail) <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtPurposeofAcquisition" autocomplete="off" TextMode="MultiLine" Rows="1" runat="server" onkeypress="javascript:return allowAlphaNumericSpace(event)" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>



                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Are any religious structures, grave yard or tomb etc proposed for acquisition <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="rbtnlstYesNo" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </div>



                            </div>


                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>If yes, reasons for inclusion :</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtReasons" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Are you authorised to rise the requisition as per Rule 3 of Chapter-II of RFCT in LA, R&R Act 2013,Rule 2014. <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="RadioButtonListSecFlag" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </div>
                            </div>
                            <div class="row">
                                <div id="divSecfileUpload" runat="server">
                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label>Upload the Authorisation GO given by the Secretary of the Concerned Department <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <div class="file-s">
                                            <asp:FileUpload ID="FileUploadSecFile" runat="server" CssClass="form-control"></asp:FileUpload>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <asp:HiddenField ID="HiddenSecFile" runat="server" />
                                        <asp:HyperLink ID="HyperLinkSecFile" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                            <div class="row" style="margin-top:-3px">
                                <div id="divA1" runat="server">

                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label>Form A (1) <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <div class="file-s">
                                            <asp:FileUpload ID="FileuploadA1" runat="server" CssClass="form-control"></asp:FileUpload>

                                        </div>
                                    </div>
                                    <div class="col-sm-4 mb-2" >
                                        <asp:HiddenField ID="HiddenA1" runat="server" />
                                        <asp:HyperLink ID="HyperLinkA1" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                             <div class="row" style="margin-top:-3px">
                                <div id="divA2" runat="server">
                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label>Form A (2) <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <div class="file-s">
                                            <asp:FileUpload ID="FileuploadA2" runat="server" CssClass="form-control"></asp:FileUpload>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <asp:HiddenField ID="HiddenA2" runat="server" />
                                        <asp:HyperLink ID="HyperLinkA2" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="row">
                            <div class="float-end">
                                <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />
                                <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save & Continue" OnClientClick="return validate(event);"
                                    OnClick="btnSave_Click" />

                                <%-- OnClick="btnSave_Click" --%>

                                <asp:Button ID="btnNext" runat="server" CssClass="btn btn-primary" Text="Next" OnClick="btnNext_Click" />
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnSave" />

                        <%-- <asp:PostBackTrigger ControlID="btnFileAdminApprove" />
                        <asp:PostBackTrigger ControlID="btnFilenegotiation" />--%>
                    </Triggers>
                </asp:UpdatePanel>


            </div>
        </div>

    </section>

    <style>
        .card-style1 .form-control {
            height: 36px !important;
            line-height: 27px;
        }
    </style>
</asp:Content>
