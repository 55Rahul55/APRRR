<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Appendix2.aspx.cs" Inherits="APRR.Views.Appendix2" %>--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix.Master" AutoEventWireup="true" CodeBehind="Appendix2.aspx.cs" Inherits="APRR.Views.Appendix2" %>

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

        function CheckZeroSeries() {
            var Firstval = $('#ContentPlaceHolder1_txtManyFamiliesareaffected').val().replace(/[\s\0\n\r]/g, "");
            if (Firstval.indexOf(0) == "0" || Firstval.indexOf(0) == 0) {
                Message('Error', 'Please Enter How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act. Other then Zero value', 'error');
                $('#ContentPlaceHolder1_txtManyFamiliesareaffected').val("");
                $('#ContentPlaceHolder1_txtManyFamiliesareaffected').focus();
                return false;
            }
        }

        function onTypeofFile(obj) {
            if (obj.id == "ContentPlaceHolder1_FileAttachofnegotiation") {
                var flFiled = document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value;
                if (flFiled == "" || flFiled == null || flFiled.length == 0) {
                    Message('Error', 'Please Attach the copy of terms of negotiation', 'error');
                    document.getElementById('<%=FileAttachofnegotiation.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flFiled != null && flFiled.length > 0) {
                    var FileType = flFiled.split('.')[1];
                    if (FileType != "" && FileType != "pdf") {
                        //alert("Please Attach the copy of terms of negotiation .pdf file only");
                        Message('Error', 'Attach the copy of terms of negotiation .pdf file only', 'error');
                        document.getElementById("<%=FileAttachofnegotiation.ClientID %>").focus();
                        $("#ContentPlaceHolder1_FileAttachofnegotiation").val("");
                        return false;
                    }
                }
            }
            else {
                var flFiled = document.getElementById('<%=FileUploadadministrativeapproval.ClientID %>').value;
                if (flFiled == "" || flFiled == null || flFiled.length == 0) {
                    Message('Error', 'Please Attach the Administrative Approval Copy of the Project', 'error');
                    document.getElementById('<%=FileUploadadministrativeapproval.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flFiled != null && flFiled.length > 0) {
                    var FileType = flFiled.split('.')[1];
                    if (FileType != "" && FileType != "pdf") {
                        Message('Error', 'Please Attach the Administrative Approval Copy of .pdf only', 'error');
                        document.getElementById("<%=FileUploadadministrativeapproval.ClientID %>").focus();
                        $("#ContentPlaceHolder1_FileUploadadministrativeapproval").val("");
                        return false;
                    }
                }
            }

        }

    </script>
    <script>
        $(function () {
            //$("#divReason").hide();
            if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'Y') {
                $('#divRadionrequisition21').show();
            }
            else if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'N') {
                $('#divRadionrequisition21').show();
            }
            else {
                $('#divRadionrequisition21').hide();
            }
            if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() == 'Y') {
                $('#divRadionrequisition21').show();
            }
            else if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() == 'N') {
                $('#divRadionrequisition21').show();
            }
            else {
                $('#divRadionrequisition21a').hide();
            }
            if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'Y') {
                $('#divRadionrequisition22ab').show();
            }
            else if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'N') {
                $('#divRadionrequisition22ab').show();
            }
            else {
                $('#divRadionrequisition22ab').hide();
            }

            if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                $('#lblRadionrequisitionAct40').text("");
                $('#lblRadionrequisitionAct40').text("On What ground?");
                $('#divRadionrequisitionAct40').show();
            }
            else if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'N') {
                $('#lblRadionrequisitionAct40').text("");
                $('#divRadionrequisitionAct40').show();
                $('#lblRadionrequisitionAct40').text("Remarks");
            }
            else {
                $('#divRadionrequisitionAct40').hide();
            }
            if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                $('#ContentPlaceHolder1_DivRadiolandtobeacquiredalready').css("display", "block");
                $('#ContentPlaceHolder1_DivRemarksRadiolandtobeacquiredalready').css("display", "none");
            }
            else if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'N') {
                $('#ContentPlaceHolder1_DivRadiolandtobeacquiredalready').css("display", "none");
                $('#ContentPlaceHolder1_DivRemarksRadiolandtobeacquiredalready').css("display", "block");
            }
            else {
                $('#ContentPlaceHolder1_DivRadiolandtobeacquiredalready').css("display", "none");
                $('#ContentPlaceHolder1_DivRemarksRadiolandtobeacquiredalready').css("display", "none");
            }

            if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                $('#Divradiorequisitionisfieldafter').show();
            }
            else if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                $('#Divradiorequisitionisfieldafter').show();
            }
            else {
                $("#divReason").hide();
            }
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

            $('#<%=radionrequisition21.ClientID%> input').change(function () {

                if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'Y') {
                    $('#divRadionrequisition21').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value = "";
                }
                else {
                    $('#divRadionrequisition21').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value = "";
                }
            });
            $('#<%=radionrequisition21a.ClientID%> input').change(function () {

                if ($('#<%=radionrequisition21.ClientID%> input:checked').val() == 'Y') {
                    $('#divRadionrequisition21a').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value = "";
                }
                else {
                    $('#divRadionrequisition21a').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value = "";
                }
            });
            $('#<%=radionrequisition22ab.ClientID%> input').change(function () {

                if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'Y') {
                    $('#divRadionrequisition22ab').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value = "";
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value = "";
                    $('#divRadionrequisition22ab').show();
                }
            });
            $('#<%=radionrequisitionAct40.ClientID%> input').change(function () {

                $('#lblRadionrequisitionAct40').text("");
                if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                    document.getElementById('ContentPlaceHolder1_txtWhatground').value = "";
                    $('#lblRadionrequisitionAct40').text("");
                    $('#lblRadionrequisitionAct40').text("On What ground?");
                    $('#divRadionrequisitionAct40').show();
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtWhatground').value = "";
                    $('#lblRadionrequisitionAct40').text("");
                    $('#divRadionrequisitionAct40').show();
                    $('#lblRadionrequisitionAct40').text("Remarks");
                }
            });
            $('#<%=radiolandtobeacquiredalready.ClientID%> input').change(function () {

                if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                    document.getElementById('ContentPlaceHolder1_txtWhatDate').value = "";
                    document.getElementById('ContentPlaceHolder1_txtWhatterms').value = "";
                    document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value = "";
                    document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value = "";
                    $('#ContentPlaceHolder1_DivRadiolandtobeacquiredalready').css("display", "block");
                    $('#ContentPlaceHolder1_DivRemarksRadiolandtobeacquiredalready').css("display", "none");
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtWhatDate').value = "";
                    document.getElementById('ContentPlaceHolder1_txtWhatterms').value = ""
                    document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value = "";
                    document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value = ""
                    $('#ContentPlaceHolder1_DivRadiolandtobeacquiredalready').css("display", "none");
                    $('#ContentPlaceHolder1_DivRemarksRadiolandtobeacquiredalready').css("display", "block");
                }
            });
            $('#<%=radiorequisitionisfieldafter.ClientID%> input').change(function () {

                if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                    $('#Divradiorequisitionisfieldafter').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value = "";
                    $("#divReason").show();
                    $("#ContentPlaceHolder1_txtResonsfordelayinfilingrequisition").val("");
                }
                else {
                    //$('#Divradiorequisitionisfieldafter').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value = "";
                    $("#divReason").hide();
                    $("#ContentPlaceHolder1_txtResonsfordelayinfilingrequisition").val("");
                }
            });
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
        function validateexample() {

            alert(document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value);
            alert(document.getElementById('ContentPlaceHolder1_ddlPurposeofAcquisition').value);
            var negation = document.getElementById('ContentPlaceHolder1_txtNegotiationFilePath');
            alert(document.getElementById('<%=hiddenNegotiationFilePath.ClientID %>').value)
            //var value = document.getElementById('ContentPlaceHolder1_txtNegotiationFilePath').value;

            //alert(document.getElementById('ContentPlaceHolder1_txtNegotiationFilePath').value);
        }
        function validate() {
            debugger;
            if (document.getElementById('ContentPlaceHolder1_txtRequisitionSign').value == "") {
                Message('Error', 'Please Enter Official designation of the requiring body Authorized to sign the requisition', 'error');
                document.getElementById('ContentPlaceHolder1_txtRequisitionSign').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_ddlPurposeofAcquisition').value == "00") {
                Message('Error', 'Please Select Purpose of Acquisition(in detail) ', 'error');
                document.getElementById('ContentPlaceHolder1_ddlPurposeofAcquisition').focus();
                return false;
            }

            if ($('#ContentPlaceHolder1_radionrequisition21').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control', 'error');
                $('#ContentPlaceHolder1_radionrequisition21').focus();
                return false;
            }
            if ($("#<%=radionrequisition21.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value == "") {
                    Message('Error', 'Please Enter Remarks of Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control', 'error');
                    $('#ContentPlaceHolder1_txtRemarksofReqisition21').focus();
                    return false;
                }
            }

            if ($('#ContentPlaceHolder1_radionrequisition21a').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisition21a').focus();
                return false;
            }
            if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value == "") {
                    Message('Error', 'Please Enter Remarks of  Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act', 'error');
                    $('#ContentPlaceHolder1_txtRemarksRequisition21a').focus();
                    return false;
                }
            }
            if ($('#ContentPlaceHolder1_radionrequisition22ab').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(2)(a) or (b) of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisition22ab').focus();
                return false;
            }
            if ($("#<%=radionrequisition22ab.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value == "") {
                    Message('Error', 'Please Enter Remarks of  Whether the requisition is filed u/s 2(2)(a) or (b) of the Act', 'error');
                    $('#ContentPlaceHolder1_txtRemarksRequisition22ab').focus();
                    return false;
                }
            }
            if (document.getElementById('ContentPlaceHolder1_txtManyFamiliesareaffected').value == "") {
                Message('Error', 'Please Enter How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act ', 'error');
                document.getElementById('ContentPlaceHolder1_txtManyFamiliesareaffected').focus();
                return false;
            }
            if ($('#ContentPlaceHolder1_radionrequisitionAct40').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 40 of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisitionAct40').focus();
                return false;
            }
            if ($("#<%=radionrequisitionAct40.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtWhatground').value == "") {
                    if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                        Message('Error', 'Please Enter on What ground?  ', 'error');
                    }
                    else {
                        Message('Error', 'Please Enter on Remarks  ', 'error');

                    }
                    document.getElementById('ContentPlaceHolder1_txtWhatground').focus();
                    return false;
                }
            }

            if ($('#ContentPlaceHolder1_radiolandtobeacquiredalready').find('input:checked').length == 0) {
                Message('Error', 'Please Select Has the land to be acquired already been taken over from the owners by private negotiation?', 'error');
                $('#ContentPlaceHolder1_radiolandtobeacquiredalready').focus();
                return false;
            }
            if ($("#<%=radiolandtobeacquiredalready.ClientID%> input:checked").val() != '') {
                if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                    if (document.getElementById('ContentPlaceHolder1_txtWhatDate').value == "") {
                        Message('Error', 'Please Select on What Date ', 'error');
                        //document.getElementById('ContentPlaceHolder1_txtWhatDate').focus();
                        return false;
                    }
                    if (document.getElementById('ContentPlaceHolder1_txtWhatterms').value == "") {
                        Message('Error', 'Please Enter On what terms(state the terms of negotiation in short) ', 'error');
                        document.getElementById('ContentPlaceHolder1_txtWhatterms').focus();
                        return false;
                    }
                    var flFiledMap = document.getElementById('<%= FileAttachofnegotiation.ClientID %>');//.value;
                    var txtCombinedFilepath = document.getElementById('<%= hiddenNegotiationFilePath.ClientID %>').value;
                    //txtCombinedFilepath
                    //alert(txtCombinedFilepath);
                    if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0) && (txtCombinedFilepath == "" || txtCombinedFilepath == null)) {
                        //alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)")
                        Message('Error', 'Please Attach the copy of terms of negotiation', 'error');
                        document.getElementById('<%= FileAttachofnegotiation.ClientID %>').focus();
                        //e.preventDefault();
                        return false;
                    }
                    else if (flFiledMap != null && flFiledMap.files != null && flFiledMap.files.length > 0) {
                        if (flFiledMap.files[0].type != "application/pdf") {
                            Message('Error', 'Please Attach the copy of terms of negotiation .pdf file only ', 'error');
                            document.getElementById("<%=FileAttachofnegotiation.ClientID %>").focus();
                            return false;
                        }
                    }
                    //return false;
                }
                else {
                    if (document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value == "") {
                        Message('Error', 'Please Enter Remarks of Has the land to be acquired already been taken over from the owners by private negotiation?', 'error');
                        $('#ContentPlaceHolder1_txtRemarksRequisition21a').focus();
                        return false;
                    }
                }
            }

            if (document.getElementById('ContentPlaceHolder1_txtDateofadministrativeapproval').value == "") {
                Message('Error', 'Please Select Date of issue of administrative approval for the project ', 'error');
                return false;
            }

            var flProjectReport = document.getElementById('<%= FileUploadadministrativeapproval.ClientID %>');//.value;
            //var txtDPRFilepath = document.getElementById('<%= hiddenAdminprojectFilePath.ClientID %>').value;
            var txtDPRFilepath = document.getElementById('<%= hiddenAdminprojectFilePath.ClientID %>').value;
            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0) && (txtDPRFilepath == "" || txtDPRFilepath == null)) {
                //if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0) && (txtDPRFilepath == "" || txtDPRFilepath == null)) {
                Message('Error', 'Please Attach the administrative approval copy of the project', 'error');
                document.getElementById('<%= FileUploadadministrativeapproval.ClientID %>').focus();
                //e.preventDefault();
                return false;
            }
            else if (flProjectReport != null && flProjectReport.files != null && flProjectReport.files.length > 0) {

                if (flProjectReport.files[0].type != "application/pdf") {
                    alert("Please Attach the administrative approval copy of the project .pdf file only");
                    document.getElementById("<%=FileUploadadministrativeapproval.ClientID %>").focus();
                    return false;
                }
            }
            if ($('#ContentPlaceHolder1_radiorequisitionisfieldafter').find('input:checked').length == 0) {
                Message('Error', 'Please Select if requisition is field after 6 weeks from the date of administrative approval for the project', 'error');
                $('#ContentPlaceHolder1_radiorequisitionisfieldafter').focus();
                return false;
            }
            if ($("#<%=radiorequisitionisfieldafter.ClientID%> input:checked").val() != '') {
                if ($("#<%=radiorequisitionisfieldafter.ClientID%> input:checked").val() == 'N') {
                    if (document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value == "") {
                        Message('Error', 'Please Enter Remarks of  if requisition is field after 6 weeks from the date of administrative approval for the project', 'error');
                        $('#ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').focus();
                        return false;
                    }
                }
                else if ($("#<%=radiorequisitionisfieldafter.ClientID%> input:checked").val() == 'Y') {
                    if (document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value == "") {
                        Message('Error', 'Please Enter Remarks of  if requisition is field after 6 weeks from the date of administrative approval for the project', 'error');
                        $('#ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').focus();
                        return false;
                    }
                    if (document.getElementById('ContentPlaceHolder1_txtResonsfordelayinfilingrequisition').value == "") {
                        Message('Error', 'Please Enter Reasons for delay in filling requisition', 'error');
                        $('#ContentPlaceHolder1_txtResonsfordelayinfilingrequisition').focus();
                        return false;
                    }
                }
            }

            if (document.getElementById('ContentPlaceHolder1_txtpossessionofthelandisrequried').value == "") {
                Message('Error', 'Please Select By what time possession of the land is required', 'error');
                //document.getElementById('ContentPlaceHolder1_txtpossessionofthelandisrequried').focus();
                return false;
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

            ShowProgress();
        }
function CheckDate(sender, args) {

    var d = new Date();
    var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
    //var today = "6-20-2021";
    if (new Date(sender._selectedDate) > new Date(d)) {
        alert('Future dates not allowed');
        sender._selectedDate = new Date(d);
        sender._textbox.set_Value(sender._selectedDate.format(sender._format));
    }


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
    });
</script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:Label ID="lblAppNo" runat="server" Visible="false" />
    <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix - II </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>


                        <%-- New code starats --%>
                        <%--<div class="">
                            <div class="row m-0 " >
                            <div class="col-md-4">
                                <span style="min-height:49px;display:block"><b>Name of the Project <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Name of the Department / Government/ Company,Local Authority,Institution <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Official designation of the requiring body Authorized to sign the requisition <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span style="min-height:49px;display:block"><b>Purpose of Acquisition(in detail) <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-8">
                                <span><b>Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control <span style="color: red">*</span>:</b></span>                               
                                <asp:RadioButtonList ID="s1" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                    <asp:ListItem Value="N">No</asp:ListItem>
                                </asp:RadioButtonList>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Whether the requisition is filed u/s 2(2)(a) or (b) of the Act  <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Whether the requisition is filed u/s 40 of the Act  <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Has the land to be acquired already been taken over from the owners by private negotiation?<span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>Date of issue of administrative approval for the project<span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span style="min-height:49px;display:block"><b>Please Attach the administrative approval copy of the project(.Pdf File Only) <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>if requisition is field after 6 weeks from the date of administrative approval for the project <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span style="min-height:49px;display:block"><b>Reasons for delay in filling requisition <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                            <div class="col-md-4">
                                <span><b>By what time possession of the land is required <span style="color: red">*</span>:</b></span>
                                <input type="text" class="form-control" placeholder="Nawin" />
                            </div>
                           
                            <div class="col-md-4">
                                <div class="float-end mt-4">
                                    <button class="btn btn-danger">Back</button>
                                    <button class="btn btn-primary">Save & Continue</button>
                                    <button class="btn btn-primary">Next</button>
                                </div>
                            </div>                             
                        </div>
                        </div>--%>
                        <%-- New code ends --%>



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
                                        <label>Name of the Department / Government/ Company,Local Authority,Institution <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtDeptName" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Official designation of the requiring body Authorized to sign the requisition <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtRequisitionSign" runat="server" CssClass="form-control" onkeypress="javascript:return allowAlphaNumericSpace(event)"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Purpose of Acquisition(in detail) <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:DropDownList ID="ddlPurposeofAcquisition" runat="server" CssClass="form-control">
                                        <asp:ListItem Value="00">Select</asp:ListItem>
                                         <asp:ListItem Value="Land for submergence">Land for submergence</asp:ListItem>
                                          <asp:ListItem Value="Land for canal">Land for canal</asp:ListItem>
                                           <asp:ListItem Value="Land for construction of R&R colonies">Land for construction of R&R colonies</asp:ListItem>
                                    <asp:ListItem Value="Land to Land">Land to Land</asp:ListItem>
                                     <asp:ListItem Value="Land for Head Works">Land for Head Works</asp:ListItem>
                                         <asp:ListItem Value="Others">Others</asp:ListItem>
                                         </asp:DropDownList>
                                    <%--<asp:TextBox ID="txtPurposeofAcquisition" autocomplete="off" TextMode="MultiLine" Rows="1" runat="server" onkeypress="javascript:return allowAlphaNumericSpace(event)" CssClass="form-control"></asp:TextBox>--%>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition21" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition21">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label class="st">Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksofReqisition21" autocomplete="off" Rows="1" onkeypress="javascript:return allowAlphaNumericSpace(event);" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>

                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition21a" autocomplete="off" runat="server" RepeatDirection="Horizontal" Class="table-y">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition21a">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label class="st">Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksRequisition21a" Rows="1" autocomplete="off" onkeypress="javascript:return allowAlphaNumericSpace(event);" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>


                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Whether the requisition is filed u/s 2(2)(a) or (b) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition22ab" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition22ab">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label class="st">Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksRequisition22ab" autocomplete="off" Rows="1" onkeypress="javascript:return allowAlphaNumericSpace(event);" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtManyFamiliesareaffected" runat="server" autocomplete="off" onkeypress="javascript:return isNumber(event);" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Whether the requisition is filed u/s 40 of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisitionAct40" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisitionAct40">

                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label id="lblRadionrequisitionAct40" class="st"></label>
                                                    <span style="color: red">*</span>:
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtWhatground" autocomplete="off" onkeypress="javascript:return allowAlphaNumericSpace(event);" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Has the land to be acquired already been taken over from the owners by private negotiation? <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radiolandtobeacquiredalready" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="DivRemarksRadiolandtobeacquiredalready" runat="server">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label class="st">Reasons <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksLandtobeacquiredalready" autocomplete="off" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>

                                        </div>
                                    </div>

                                </div>

                            </div>
                            <div id="DivRadiolandtobeacquiredalready" class="row" runat="server">
                                <div class="row" style="margin: 0px; padding: 0px;">
                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label class="st">On What Date <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:TextBox ID="txtWhatDate" runat="server" placeholder="Enter Date" AutoComplete="off" onkeypress="return false;"
                                            CssClass="form-control"></asp:TextBox>
                                    </div>


                                </div>
                                <div class="row" style="margin: 0px; padding: 0px;">
                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label class="st">On what terms(state the terms of negotiation in short)<span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:TextBox ID="txtWhatterms" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="row" style="margin: 0px; padding: 0px;">
                                    <div class="col-sm-5">
                                        <div class="backs">
                                            <label class="st">Please Attach the copy of terms of negotiation(.Pdf File Only)<span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <div class="file-s">
                                            <asp:FileUpload ID="FileAttachofnegotiation" runat="server" CssClass="form-control"></asp:FileUpload>
                                            <%--<asp:FileUpload ID="FileAttachofnegotiation" onchange="return onTypeofFile(this);" runat="server" />--%>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <asp:HiddenField ID="hiddenNegotiationFilePath" runat="server" />
                                        <asp:HyperLink ID="btntxtNegotiationFilePath" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Date of issue of administrative approval for the project<span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtDateofadministrativeapproval" placeholder="Enter Date" runat="server" AutoComplete="off" onkeypress="return false;"
                                        CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Please Attach the administrative approval copy of the project(.Pdf File Only)<span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <div class="file-s">
                                        <asp:FileUpload ID="FileUploadadministrativeapproval" runat="server" CssClass="form-control"></asp:FileUpload>
                                        <%-- <asp:FileUpload ID="FileUploadadministrativeapproval" onchange="return onTypeofFile(this);" runat="server" />--%>
                                    </div>
                                </div>
                                <div class="col-sm-4">
                                    <asp:HiddenField ID="hiddenAdminprojectFilePath" runat="server" />
                                    <asp:HyperLink ID="btnAdminFilePath" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                </div>

                            </div>
                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>if requisition is field after 6 weeks from the date of administrative approval for the project <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radiorequisitionisfieldafter" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="Divradiorequisitionisfieldafter">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label class="st">Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksrequisitionisfieldafter" Rows="1" autocomplete="off" onkeypress="javascript:return allowAlphaNumericSpace(event);" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row" id="divReason">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">Reasons for delay in filling requisition <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtResonsfordelayinfilingrequisition" autocomplete="off" TextMode="MultiLine" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label class="st">By what time possession of the land is required <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtpossessionofthelandisrequried" placeholder="" runat="server" AutoComplete="off" CssClass="form-control"></asp:TextBox>
                                    <%-- <ajax:CalendarExtender ID="CalendarExtender3" runat="server" OnClientDateSelectionChanged="CheckDate" Format="dd/MM/yyyy" TargetControlID="txtpossessionofthelandisrequried"></ajax:CalendarExtender>--%>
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
                                            <%-- <asp:FileUpload ID="FileUploadadministrativeapproval" onchange="return onTypeofFile(this);" runat="server" />--%>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <asp:HiddenField ID="HiddenSecFile" runat="server" />
                                        <asp:HyperLink ID="HyperLinkSecFile" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="float-end">
                                <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />
                                <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save & Continue" OnClientClick="return validate(event);" OnClick="btnSave_Click" />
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
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtWhatDate]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
        });
        $('[id*=txtDateofadministrativeapproval]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
        });
        //$('[id*=txtpossessionofthelandisrequried]').datepicker({
        //    changeMonth: true,
        //    changeYear: true,
        //    format: "dd/mm/yyyy",
        //    autoclose: true
        //});

    </script>
    <style>
        .card-style1 .form-control {
            height: 36px !important;
            line-height: 27px;
        }
    </style>
</asp:Content>
