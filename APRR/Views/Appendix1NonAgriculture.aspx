<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="Appendix1NonAgriculture.aspx.cs" Inherits="APRR.Views.Appendix1NonAgriculture" %>--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="Appendix1NonAgriculture.aspx.cs" Inherits="APRR.Views.Appendix1NonAgriculture" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }
        .card-style1{
            padding-top:30px !important;
        }
        .f1{width:78%;float:left;margin-right:10px}
        .f2{width:69%;float:left;margin-right:10px}
        .btn-primary{padding:5px 10px}
        .mr-bottom .form-control{
            margin-bottom:0px !important;
        }
        label {
            font-weight: 600;
            font-size: 14px;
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

        #ContentPlaceHolder1_gvNonAGRData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size:small;
        }

        #ContentPlaceHolder1_gvNonAGRData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvNonAGRData tr:first-child {
            display: none;
        }

        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }

        .tabbed ul li.active,
        .tabbed ul li.active:before,
        .tabbed ul li.active:after {
            background-color: #ed9841;
            color: #fff;
        }
        @media(max-width:990px) {
            .float-end {
                padding: 10px 0px;
            }
        }
    </style>
    <script type="text/javascript">
        document.addEventListener("DOMContentLoaded", function () {
            var tabs = document.querySelectorAll('.tabbed li');
            var switchers = document.querySelectorAll('.switcher-box a');
            var skinable = document.getElementById('skinable');

            for (var i = 0, len = tabs.length; i < len; i++) {
                tabs[i].addEventListener("click", function () {
                    if (this.classList.contains('active'))
                        return;

                    var parent = this.parentNode,
                        innerTabs = parent.querySelectorAll('li');

                    for (var index = 0, iLen = innerTabs.length; index < iLen; index++) {
                        innerTabs[index].classList.remove('active');
                    }

                    this.classList.add('active');
                });
            }

            for (var i = 0, len = switchers.length; i < len; i++) {
                switchers[i].addEventListener("click", function () {
                    if (this.classList.contains('active'))
                        return;

                    var parent = this.parentNode,
                        innerSwitchers = parent.querySelectorAll('a'),
                        skinName = this.getAttribute('skin');

                    for (var index = 0, iLen = innerSwitchers.length; index < iLen; index++) {
                        innerSwitchers[index].classList.remove('active');
                    }

                    this.classList.add('active');
                    skinable.className = 'tabbed round ' + skinName;
                });
            }
        });
    </script>
    <script>



        function ValidateAGData(e) {

            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            <%--     var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation ")
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "" || ddlVillage == null) {
                alert("Please Select Village")
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                e.preventDefault();
                return false;
            }--%>


            //var rows = gvAGFinal.getElementsByTagName("tr");
            //if (gvAGFinal == null || rows.length<=1) {

            var gvNonAGFinal = document.getElementById('<%= gvNonAGFinal.ClientID %>'); //
            if (gvNonAGFinal == null) {
                alert("Please add atleast one row")

                e.preventDefault();
                return false;
            }
            else {
                var rows = gvNonAGFinal.getElementsByTagName("tr");
                if (gvNonAGFinal == null || rows.length <= 1) {
                    alert("Please add atleast one row")

                    e.preventDefault();
                    return false;
                }
            }
            var txtNonAGLandArea = document.getElementById('<%= txtNonAGLandArea.ClientID %>').value;
            if (txtNonAGLandArea == "" || txtNonAGLandArea == null) {
                alert("Please Enter Area of Non-Agriculture Land(Extent in/Sq. Yards)")
                document.getElementById('<%= txtNonAGLandArea.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtNonAGReason = document.getElementById('<%= txtNonAGReason.ClientID %>').value;
            if (txtNonAGReason == "" || txtNonAGReason == null) {
                alert("Please Enter Reasons for the inclusion of religious building,graveyard or tomb ect. for acquisition if any")
                document.getElementById('<%= txtNonAGReason.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('<%= txtNonAGReason.ClientID %>').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('<%= txtNonAGReason.ClientID %>').value.charAt(0)) == false) {
                alert('Reasons for the inclusion of religious building,graveyard or tomb ect. for acquisition if any First Character Should not allow Special Characters');
                document.getElementById('<%= txtNonAGReason.ClientID %>').focus();
                return false;
            }

            var flFiledMap = document.getElementById('<%= flFiledMap.ClientID %>');//.value;
            var txtCombinedFilepath = document.getElementById('<%= txtCombinedFilepath1.ClientID %>').value;
            //txtCombinedFilepath

            if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length==0) && (txtCombinedFilepath == "" || txtCombinedFilepath == null)) {
                alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)")
                document.getElementById('<%= flFiledMap.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flFiledMap != null && flFiledMap.files != null && flFiledMap.files.length > 0 && typeof (flFiledMap.files) != undefined) {

                if (flFiledMap.files[0].type != "application/pdf") {
                    alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch) File .pdf file only");
                    document.getElementById("<%=flFiledMap.ClientID %>").focus();
                    return false;
                }
                <%--var size = parseFloat(fileUpload.files[0].size / 1024).toFixed(2);
                if (size > maxFilesize) {
                    alert("Technical Sanctioning Authority File max size 5MB only");
                    document.getElementById("<%=flFiledMap.ClientID %>").focus();
                    return false;
                }--%>

            }

            var flProjectReport = document.getElementById('<%= flProjectReport.ClientID %>');//.value;
            var txtDPRFilepath = document.getElementById('<%= txtDPRFilepath1.ClientID %>').value;
            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length==0) && (txtDPRFilepath == "" || txtDPRFilepath == null)) {
                alert("Please Select Detailed Project Report (DRP)")
                document.getElementById('<%= flProjectReport.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flProjectReport != null && flProjectReport.files != null && flProjectReport.files.length > 0 && typeof (flProjectReport.files) != undefined) {

                if (flProjectReport.files[0].type != "application/pdf") {
                    alert("Detailed Project Report (DRP) File .pdf file only");
                    document.getElementById("<%=flProjectReport.ClientID %>").focus();
                    return false;
                }
            }

            var flDigitalmap = document.getElementById('<%= flDigitalmap.ClientID %>');//.value;
            var txtDigitalmapFilepath = document.getElementById('<%= txtDigitalmapFilepath1.ClientID %>').value;
            if ((flDigitalmap == "" || flDigitalmap == null || flDigitalmap.files.length==0) && (txtDigitalmapFilepath == "" || txtDigitalmapFilepath == null)) {
                alert("Please Select Upload Digital Map of Combined Sketch")
                document.getElementById('<%= flDigitalmap.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flDigitalmap != null && flDigitalmap.files != null && flDigitalmap.files.length > 0 && typeof (flDigitalmap.files) != undefined) {

                if (flDigitalmap.files[0].type != "application/pdf") {
                    alert("Upload Digital Map of Combined Sketch File .pdf file only");
                    document.getElementById("<%=flDigitalmap.ClientID %>").focus();
                    return false;
                }
            }
            ShowProgress();
        }

    </script>
    <script>

        function ValidateNonAGGridData(e) {
            //var xx = document.getElementById('gvAddBGDetails_txtAgreement_No').value;

            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
        <%--    var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation ")
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "" || ddlVillage == null) {
                alert("Please Select Village")
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                e.preventDefault();
                return false;
            }--%>

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSurveyNo').value == "") {
                alert('Please enter RSR Survey No');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSurveyNo').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSurveyNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSurveyNo').value.charAt(0)) == false) {
                alert('RSR Survey No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSurveyNo').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRExtent').value == "") {
                alert('Please enter RSR Total Extent in Acres');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivision').value == "") {
                alert('Please enter RSR Sub Division');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivision').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivision').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivision').value.charAt(0)) == false) {
                alert('RSR Sub Division First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivision').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivExtent').value == "") {
                alert('Please enter RSR Sub Division Extent(acres)');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtLandClassification').value == "") {
                alert('Please enter Classification of Land');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtLandClassification').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtLandClassification').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtLandClassification').value.charAt(0)) == false) {
                alert('Classification of Land First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtLandClassification').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtKhathaNo').value == "") {
                alert('Please enter House No/Plot No');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtKhathaNo').focus();
                return false;
            }
            //if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').value == "") {
            //    alert('Please enter Aadhaar No');
            //    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').focus();
            //    return false;
            //}
            var txtAadharNumber = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').focus();
                e.preventDefault();
                return false;

            }
            else if (Number(txtAadharNumber.length) == 12) {

                if (txtAadharNumber.trim() == "000000000000" || txtAadharNumber.trim() == "111111111111" ||
                    txtAadharNumber.trim() == "222222222222" || txtAadharNumber.trim() == "333333333333" ||
                    txtAadharNumber.trim() == "444444444444" || txtAadharNumber.trim() == "555555555555" ||
                    txtAadharNumber.trim() == "666666666666" || txtAadharNumber.trim() == "777777777777" ||
                    txtAadharNumber.trim() == "888888888888" || txtAadharNumber.trim() == "999999999999") {

                    alert("Please enter valid Aadhaar No");
                    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').focus();
                    e.preventDefault();
                    return false;
                }
                var aadhaarresult = Aadharvalidate(txtAadharNumber);
                if (aadhaarresult == false) {
                    alert("Please enter valid Aadhaar No");
                    e.preventDefault();
                    return false;
                }
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').value == "") {
                alert('Please enter Name of the Owner');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').value.charAt(0)) == false) {
                alert('Name of the Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').value.charAt(0) == ".") {
                alert('Name of the Land Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharName').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').value == "") {
                alert('Please enter Father/Husband Name');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').value.charAt(0)) == false) {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').value.charAt(0) == ".") {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtFatherName').focus();
                return false;
            }

            //if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').value == "") {
            //    alert('Please enter Phone No');
            //    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').focus();
            //    return false;
            //}
            var Mobile = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').value;
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').value != "") {

                if (Number(Mobile.length) < 10) {
                    alert("Please enter valid Phone No");
                    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').focus();
                    return false;
                }

                if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                    alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').focus();
                    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPhoneNo').value = "";
                    return false;
                }
            }

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharExtent').value == "") {
                alert('Please Enter Owner Extent in Sq. Yards');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharExtent').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition').value == "") {
                alert('Please Enter Area under requisition(in Sq. Yards)');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtNorth').value == "") {
                alert('Please enter North');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtNorth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtNorth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtNorth').value.charAt(0)) == false) {
                alert('North First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtNorth').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtEast').value == "") {
                alert('Please enter East');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtEast').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtEast').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtEast').value.charAt(0)) == false) {
                alert('East First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtEast').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtWest').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtWest').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtWest').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtWest').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtWest').focus();
                return false;
            }
           
            if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtSouth').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtSouth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtSouth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtSouth').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtSouth').focus();
                return false;
            }


        }


    </script>

    <script>

 window.onload = function () {

            debugger;

            var div = document.getElementById("divAGData");
            var div_position = document.getElementById("div_position");
            var position = parseInt('<%=Request.Form["div_position"] %>');
            if (isNaN(position)) {
                position = 0;
            }
            div.scrollTop = position;
            div.onscroll = function () {
                div_position.value = div.scrollTop;
            };
        };

        $(document).ready(function () {

            // Check if the localstorage has values on page load, if yes, set the scroll left for the wrapper div

            var gridScrollPos = localStorage.getItem("GridScrollPosition"),

            $grid = $("#divAGData");

            gridScrollPos && $grid.scrollLeft(gridScrollPos);

            //Bind the Scroll event to the grid to capture the scroll position and store it in localstorage

            $grid.on('scroll', function () {

                localStorage.setItem("GridScrollPosition", $(this).scrollLeft());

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


    <script language="javascript" type="text/javascript">

        var d = [
            [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
            [1, 2, 3, 4, 0, 6, 7, 8, 9, 5],
            [2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
            [3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
            [4, 0, 1, 2, 3, 9, 5, 6, 7, 8],
            [5, 9, 8, 7, 6, 0, 4, 3, 2, 1],
            [6, 5, 9, 8, 7, 1, 0, 4, 3, 2],
            [7, 6, 5, 9, 8, 2, 1, 0, 4, 3],
            [8, 7, 6, 5, 9, 3, 2, 1, 0, 4],
            [9, 8, 7, 6, 5, 4, 3, 2, 1, 0]
        ];

        // permutation table p
        var p = [
            [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
            [1, 5, 7, 6, 2, 8, 3, 0, 9, 4],
            [5, 8, 0, 3, 7, 9, 6, 1, 4, 2],
            [8, 9, 1, 6, 0, 4, 3, 5, 2, 7],
            [9, 4, 5, 3, 1, 2, 6, 8, 7, 0],
            [4, 2, 8, 6, 5, 7, 3, 9, 0, 1],
            [2, 7, 9, 3, 8, 0, 6, 4, 1, 5],
            [7, 0, 4, 6, 9, 1, 3, 2, 5, 8]
        ];

        // inverse table inv
        var inv = [0, 4, 3, 2, 1, 5, 6, 7, 8, 9];

        // converts string or number to an array and inverts it
        function invArray(array) {

            if (Object.prototype.toString.call(array) == "[object Number]") {
                array = String(array);
            }

            if (Object.prototype.toString.call(array) == "[object String]") {
                array = array.split("").map(Number);
            }

            return array.reverse();

        }

        // generates checksum
        function generate(array) {

            var c = 0;
            var invertedArray = invArray(array);

            for (var i = 0; i < invertedArray.length; i++) {
                c = d[c][p[((i + 1) % 8)][invertedArray[i]]];
            }

            return inv[c];
        }

        // validates checksum
        function Aadharvalidate(array) {

            var c = 0;
            var invertedArray = invArray(array);

            for (var i = 0; i < invertedArray.length; i++) {
                c = d[c][p[(i % 8)][invertedArray[i]]];
            }

            return (c === 0);
        }



    </script>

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
     <input type="hidden" id="div_position" name="div_position" />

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
                <h5 class="formmainheading">Appendix - IB ( Non Agriculture Lands ) </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>

                        <div class="row">
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                         <%--   <div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>--%>
                            <%--<div class="col-sm-4">
                                <label>Revenue Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRevVillage" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>
                          <%--  <div class="col-sm-4">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>--%>
                            <%--<div class="col-sm-4">
                                <label>Habitation / Ward <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlHabitation" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="1">Test Habitaion</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>RSR Survey No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRSRSurveyNo" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>RSR Sub Division <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRSRSubDivision" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>
                        </div>

                    </ContentTemplate>

                    <Triggers>
                        
                        <asp:PostBackTrigger ControlID="gvNonAGFinal" />
                        <asp:PostBackTrigger ControlID="btnSave" />
                        <asp:PostBackTrigger ControlID="ddlDistrict" />
                   
                      

                    </Triggers>
                </asp:UpdatePanel>

                        <h6>Non Agriculture : </h6>

                        <div class="row">


                            <div class="outer-wrapper mr-bottom" id="divAGData">

                                

                                <asp:GridView ID="gvNonAGRData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                    Width="100%" EmptyDataText="No Records Found"  OnRowDataBound="gvNonAGRData_RowDataBound">

                                    <Columns>

                                        <asp:TemplateField>
                                            <HeaderTemplate>


                                                <tr>
                                                    
                                                    <th rowspan="2">S.No.</th>
                                                    <th rowspan="2">Mandal / Municipality / Municipal Corporation <span style="color: red">*</span></th>
                                                    <th rowspan="2">Village <span style="color: red">*</span></th>
                                                    <th rowspan="2">RSR Survey No <span style="color: red">*</span></th>
                                                    <th rowspan="2">RSR Total Extent in Acres <span style="color: red">*</span></th>
                                                    <th rowspan="2">RSR Sub Division <span style="color: red">*</span></th>
                                                    <th rowspan="2">RSR Sub Division Extent(acres) <span style="color: red">*</span></th>
                                                    <th rowspan="2">Classification of Land <span style="color: red">*</span></th>
                                                    <th rowspan="2">TP No </th>
                                                    <th rowspan="2">House No / Plot No <span style="color: red">*</span></th>
                                                    <th rowspan="2">Aadhaar No <%--<span style="color: red">*</span>--%></th>
                                                    <th rowspan="2">Name of the Owner <span style="color: red">*</span></th>
                                                    <th rowspan="2">Father/Husband Name <span style="color: red">*</span></th>
                                                    <th rowspan="2">Phone No </th>
                                                    <th rowspan="2">Owner Extent in Sq. Yards <span style="color: red">*</span></th>
                                                    <th rowspan="2">Extent Selection <span style="color: red">*</span></th>
                                                    <th rowspan="2">Area under requisition(in Sq. Yards) <span style="color: red">*</span></th>
                                                    <th colspan="4">Boundaries of the area to be acquired <span style="color: red">*</span></th>
                                                    <th colspan="2">Details of Structures(Tanks,Tree,Wells,Buildings ect.) </th>
                                                    <th rowspan="2"></th>
                                                </tr>
                                                <tr>
                                                    <th>North</th>
                                                    <th>East</th>
                                                    <th>West</th>
                                                    
                                                    <th>South</th>
                                                   <%-- <th>Type & Sub Type</th>
                                                    <th>Count</th>--%>
                                                    <th>No.of Trees</th>
                                                    <th>No.of Structures</th>

                                                </tr>


                                            </HeaderTemplate>


                                            <ItemTemplate>
                                                <%-- //SNO Apndx_1_NonAgri_AutoID RSR_SurveyNo    RSR_TotalExtent RSR_SubDivision RSR_SubDivisionExtent ClasificationLand   KhataNo AadharNo
                                                //NameOfPattadhar Father_HusbandName  PattadharExtent ExtentSelection AreaUnderRequisition East    West North   South Structure_Type
                                                //Structure_Sub_Type Structure_Count Mobile_Number--%>
                                                
                                                <td style="text-align:center;" >
                                                     <span >
                                                    <%# Container.DataItemIndex+1 %>
                                                          </span >
                                                </td>
                                                <td>
                                                    <asp:DropDownList ID="ddlMandalGrd" CssClass="form-control" Width="170" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlMandalGrd_SelectedIndexChanged">
                                                    </asp:DropDownList>

                                                </td>
                                                <td>
                                                     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                        <ContentTemplate>

                                                    <asp:DropDownList ID="ddlVillageGrd" CssClass="form-control" Width="130" runat="server"></asp:DropDownList>

                                                     </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlMandalGrd" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" Width="110" MaxLength="15" runat="server" Text='<%# Eval("RSR_SurveyNo")%>'></asp:TextBox>

                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Width="110" MaxLength="7" style="text-align:right"
                                                         runat="server" Text='<%# Eval("RSR_TotalExtent")%>'></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>


                                                <td>
                                                    <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="110" runat="server" Text='<%# Eval("RSR_SubDivision")%>'></asp:TextBox>

                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" style="text-align:right" runat="server" Text='<%# Eval("RSR_SubDivisionExtent")%>'></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>



                                                <td>
                                                    <asp:Label ID="lblLandClassificationID" CssClass="form-control" Width="150" Visible="false" runat="server" Text='<%# Eval("LandClassificationID")%>'></asp:Label>

                                                    <asp:DropDownList ID="ddlLandClassification" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>

                                                    <%--<asp:Label ID="Label1" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>--%>
                                                
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtTPNo" autocomplete="off" CssClass="form-control" Width="70" MaxLength="15" runat="server" Text='<%# Eval("TPNo")%>'></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                        TargetControlID="txtTPNo" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td>
                                                    <asp:TextBox ID="txtKhathaNo" autocomplete="off" CssClass="form-control" Width="80" MaxLength="15" runat="server" Text='<%# Eval("KhataNo")%>'></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                        TargetControlID="txtKhathaNo" ValidChars="0123456789qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789./-,_ ">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>


                                                <td>
                                                    <asp:TextBox ID="txtAadharNo" autocomplete="off" CssClass="form-control" Width="140" MaxLength="12" runat="server" Text='<%# Eval("AadharNo")%>'></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                                        TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td>
                                                    <asp:TextBox ID="txtPattadharName" autocomplete="off" CssClass="form-control" Width="150" MaxLength="50" runat="server" Text='<%# Eval("NameOfPattadhar")%>'></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                    TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtFatherName" autocomplete="off" CssClass="form-control" Width="150" MaxLength="50" runat="server" Text='<%# Eval("Father_HusbandName")%>'></asp:TextBox>
                                                   <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                                    TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>

                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtPhoneNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="10" runat="server" Text='<%# Eval("Mobile_Number")%>'></asp:TextBox>

                                                </td>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                        TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>

                                                <td>
                                                    <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" MaxLength="7" Width="120" 
                                                        style="text-align:right" runat="server" Text='<%# Eval("PattadharExtent")%>' 
                                                        OnTextChanged="txtPattadharExtent_TextChanged" AutoPostBack="true"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                        TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <%--<td class="tdbdNonAG">
                                                    <asp:Label ID="lblExtentSelection" Width="150" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                                    <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" /><br />
                                                    <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" />

                                                </td>--%>

                                                <td>

                                                <asp:Label ID="lblExtentSelection" Width="70" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                                <asp:RadioButton ID="rbtnFull" runat="server" Width="70" GroupName="A" Text="&nbsp;Full" AutoPostBack="true" OnCheckedChanged="rbtnFull_CheckedChanged"  /><br />
                                                <asp:RadioButton ID="rbtnPart" runat="server" Width="70" GroupName="A" Text="&nbsp;Part" AutoPostBack="true" OnCheckedChanged="rbtnPart_CheckedChanged"  />

                                                

                                            </td>

                                                <td>
                                                    <asp:TextBox ID="txtAreaunderRequisition" autocomplete="off" CssClass="form-control" Width="150" runat="server" 
                                                        style="text-align:right" onblur="CheckValue(this)" Text='<%# Eval("AreaUnderRequisition")%>'></asp:TextBox>

                                                    <%-- <asp:TextBox ID="TextBox1" CssClass="form-control tdArea" Width="150" runat="server" Style="text-align: right"
                                                    Text='<%# Eval("AreaUnderRequisition")%>' onblur="CheckValue(this)"></asp:TextBox>--%>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                        TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtNorth" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("North")%>'></asp:TextBox>

                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtEast" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("East")%>'></asp:TextBox>

                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtWest" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("West")%>'></asp:TextBox>

                                                </td>
                                                
                                                <td>
                                                    <asp:TextBox ID="txtSouth" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("South")%>'></asp:TextBox>

                                                </td>
                                                <td>
                                                    <%--<asp:Label ID="lblType" runat="server" CssClass="form-control" Visible="false" Width="300" Text='<%# Eval("Structure_Type")%>'></asp:Label>
                                                    <asp:Label ID="lblSubType" runat="server" CssClass="form-control" Visible="false" Width="300" Text='<%# Eval("Structure_Sub_Type")%>'></asp:Label>

                                                    <asp:DropDownList ID="ddlType" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlType_SelectedIndexChanged"
                                                        Width="200" Height="35">
                                                    </asp:DropDownList>

                                                    
                                                  <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                        <ContentTemplate>

                                                             <asp:DropDownList ID="ddlSubType" runat="server" Height="35" Width="200"></asp:DropDownList>
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlType" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>

                                                     <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="150" style="text-align:right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                     <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                        TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>


                                                </td>

                                                <td>
                                                    <asp:TextBox ID="txtCount" runat="server" autocomplete="off" CssClass="form-control" MaxLength="4" Width="150" style="text-align:right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                     <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                        TargetControlID="txtCount" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="tdchkNonAG">


                                                    <asp:UpdatePanel ID="upAdd" runat="server">
                                                        <ContentTemplate>


                                                            <asp:Button ID="btnAddBody" runat="server" Text="Add Row" OnClick="btnAddBody_Click" class="btn btn-primary" />
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:PostBackTrigger ControlID="btnAddBody" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>

                                                </td>

                                            </ItemTemplate>


                                            <%--<FooterTemplate>


                                                <td class="gvFooter">
                                                    <asp:LinkButton ID="btnAddF" runat="server" Text="Add Row" class="btn btn-primary" OnClientClick="return ValidateNonAGGridData(event);" OnClick="btnAddF_Click" /></td>
                                                <td class="gvFooter"></td>

                                                <td class="gvFooter">
                                                    <asp:DropDownList ID="ddlMandalF" CssClass="form-control" Width="180" runat="server"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlMandalF_SelectedIndexChanged">
                                                    </asp:DropDownList>

                                                </td>
                                                <td class="gvFooter">
                                                    
                                                     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                        <ContentTemplate>

                                                            <asp:DropDownList ID="ddlVillageF" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlMandalF" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>
                                                    

                                                </td>

                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtRSRExtent" CssClass="form-control" Width="120" MaxLength="3" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtRSRSubDivision" CssClass="form-control" Width="120" MaxLength="50" runat="server"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtRSRSubDivExtent" CssClass="form-control" Width="120" MaxLength="3" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:DropDownList ID="ddlLandClassificationF" CssClass="form-control" Width="120" runat="server">
                                                   
                                                    </asp:DropDownList>
                                                </td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtTPNo" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                                        TargetControlID="txtTPNo" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtKhathaNo" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                                        TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtAadharNo" CssClass="form-control" Width="140" MaxLength="12" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                        TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtPattadharName" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtFatherName" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtPhoneNo" CssClass="form-control" Width="120" MaxLength="10" runat="server"></asp:TextBox>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtPattadharExtent" CssClass="form-control" MaxLength="3" Width="120" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                        TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </td>

                                                <td class="gvFooter">
                                                    <asp:RadioButton ID="rbtnFullF" runat="server" ForeColor="White" onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Full" /><br />
                                                    <asp:RadioButton ID="rbtnPartF" runat="server" ForeColor="White" onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Part" />


                                                </td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control" MaxLength="50" Width="120" runat="server"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtEast" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtWest" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtNorth" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox></td>
                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtSouth" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox></td>

                                                <td class="gvFooter">
                                                  
                                                    <asp:DropDownList ID="ddlTypeF" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTypeF_SelectedIndexChanged"
                                                        Width="200" Height="35">
                                                    </asp:DropDownList>

                                                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                        <ContentTemplate>

                                                             <asp:DropDownList ID="ddlSubTypeF" runat="server" Height="35" Width="200"></asp:DropDownList>
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlTypeF" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>
                                                   

                                                </td>


                                                <td class="gvFooter">
                                                    <asp:TextBox ID="txtCount" runat="server" CssClass="form-control" MaxLength="5" Width="200"></asp:TextBox></td>

                                            </FooterTemplate>--%>
                                        </asp:TemplateField>


                                    </Columns>
                                </asp:GridView>


                                </div>
                            <br />
                                <div class="outer-wrapper">   

                                


                                <asp:GridView ID="gvNonAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblNonAGJdatatable"
                                    Width="100%" EmptyDataText="No Records Found" OnRowDataBound="gvNonAGFinal_RowDataBound" OnPreRender="gvNonAGFinal_PreRender">
                                    <%-- //SNO Apndx_1_NonAgri_AutoID RSR_SurveyNo    RSR_TotalExtent RSR_SubDivision RSR_SubDivisionExtent ClasificationLand   KhataNo AadharNo
                                                //NameOfPattadhar Father_HusbandName  PattadharExtent ExtentSelection AreaUnderRequisition East    West North   South Structure_Type
                                                //Structure_Sub_Type Structure_Count Mobile_Number--%>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                            <ItemTemplate>
                                                <span>
                                                    <%--asp:Label ID="lblSNo" runat="server" Width="50" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                    <%# Container.DataItemIndex+1 %>
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="140">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="140" Text='<%#Eval("MandalID") %>'></asp:Label>
                                                <asp:Label ID="lblMandalName" runat="server"  Width="140" Text='<%#Eval("MandalName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Village" ItemStyle-Width="140">
                                            <ItemTemplate>
                                                <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="140" Text='<%#Eval("VillageID") %>'></asp:Label>
                                                <asp:Label ID="lblVillageName" runat="server" Width="140" Text='<%#Eval("VillageName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="RSR Survey No" ItemStyle-Width="110">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="RSR Total Extent <br> in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRSRExtent" runat="server" Width="120" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="RSR Sub Division" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRSRSubDivision" runat="server" Width="120" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="120" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Classification of Land" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLandClassificationID" runat="server" Width="120" Visible="false"  Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>

                                                <%--<asp:Label ID="Label1" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                <asp:Label ID="Label2" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>--%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="TP No" ItemStyle-Width="60">
                                            <ItemTemplate>
                                                <asp:Label ID="lblTPNo" runat="server" Width="60" Text='<%#Eval("TPNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="House No <br>/ Plot No" ItemStyle-Width="80">
                                            <ItemTemplate>
                                                <asp:Label ID="lblKhathaNo" runat="server" Width="80" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Aadhar No" ItemStyle-Width="100">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name of the Owner" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Father/Husband Name" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Phone No" ItemStyle-Width="90">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPhoneNo" runat="server" Width="90" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Owner Extent in Sq. Yards" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                            <ItemTemplate>
                                                <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Area under requisition <br> (in Sq. Yards)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="North" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="East" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="West" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <asp:TemplateField HeaderText="South" ItemStyle-Width="150">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Trees Count" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="50">
                                            <ItemTemplate>
                                                <asp:Label ID="lblType" runat="server" Width="50" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--<asp:TemplateField HeaderText="Sub Type">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                        <asp:TemplateField HeaderText="Structures Count" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90">
                                            <ItemTemplate>
                                                <asp:Label ID="lblCount" runat="server" Width="90" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField>

                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="DeleteDetails" class="btn btn-danger"
                                                    Text="Delete"></asp:LinkButton>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>


                            </div>
                        </div>
                        <br />
                        <div class="row">
                            <div class="col-sm-5">
                                <label>Area of Non-Agriculture Land(Extent in/Sq. Yards) <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtNonAGLandArea" MaxLength="5" runat="server" CssClass="form-control" ReadOnly="true">
                                    
                                </asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" Enabled="True"
                                    TargetControlID="txtNonAGLandArea" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-7">
                                <label>Reasons for the inclusion of religious building,graveyard or tomb ect. for acquisition if any <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtNonAGReason" TextMode="MultiLine" MaxLength="50" Rows="1" runat="server" CssClass="form-control">
                                    
                                </asp:TextBox>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-sm-5">
                                <label>Detailed Project Report (DRP)(.pdf only) <span style="color: red">*</span>:</label><br />
                                <asp:FileUpload ID="flProjectReport" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>

                                <asp:HiddenField ID="txtDPRFilepath1"  runat="server">
                                    
                                </asp:HiddenField>
                                <asp:HyperLink ID="hlAppendix1DPR" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>

                            </div>
                            <div class="col-sm-7">
                                <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flFiledMap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                                <asp:HiddenField ID="txtCombinedFilepath1"  runat="server">
                                    
                                </asp:HiddenField>
                                <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                            </div>
                            

                        </div>

                        <br />
                        <div class="row">
                            <div class="col-sm-5">
                                <label>Upload Digital Map of Combined Sketch(.pdf only) <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flDigitalmap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                                <asp:HiddenField ID="txtDigitalmapFilepath1"  runat="server">
                                    
                                </asp:HiddenField>
                                <asp:HyperLink ID="hlAppendix1DigitalMap" Target="_blank" CssClass="btn btn-primary" runat="server" style="float:left">View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-5">
                            </div>

                        </div>

                       
                        <div class="row">
                            <div class="float-end">
                                <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button>--%>
                                <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />

                                <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save & Continue"
                                    OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click" />

                                <asp:Button ID="btnNext" runat="server" class="btn btn-primary" Text="Next" OnClick="btnNext_Click" />

                            </div>
                        </div>

                    <%--</ContentTemplate>

                    <Triggers>
                        
                        <asp:PostBackTrigger ControlID="gvNonAGFinal" />
                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />

                    </Triggers>
                </asp:UpdatePanel>--%>


            </div>
        </div>
    </section>

    <script>
      


         function CheckValue(e) {
            debugger;
            var row = e.parentNode.parentNode;
            //var premiumMonthly = row.cells[15].innerHTML;
            //var xx = row.find("td:eq(15)");
            var enteredValue = e.value;
            
            //var controls = row.getElementsByTagName("*");
            var gridView = document.getElementById('<%= gvNonAGRData.ClientID %>'); //gvDocs
            //var rows = gridView.getElementsByTagName("tr");
            if (gridView != null) {

                for (var i = 0; i < gridView.rows.length - 1; i++) {

                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtPattadharExtent_' + i).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition_' + i).value;
                    if (txtPattadharExtent != "" && enteredValue != "" && txtAreaunderRequisition == enteredValue) {
                        if(parseFloat(txtPattadharExtent)<=parseFloat(enteredValue))
                        {
                            Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                            document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition_' + i).value = "";
                            //txtAreaunderRequisition.focus();
                            //e.preventDefault();
                            return false;
                        }
                    }
                }
            }
            
                //var xx = controls[i].id.indexOf("txtPattadharExtent");
                
           
           
        }


        $(document).ready(function () {

            // AG Start //

            $('#ContentPlaceHolder1_gvNonAGRData .tdbdNonAG').click(function () {
                debugger;
                //alert('Hi');
                var gvNonAGRData = $("#ContentPlaceHolder1_gvNonAGRData .tdbdNonAG").length;
                var row_index = $(this).parent().index();
                var col_index = $(this).index();
                //alert(gvNonAGRData);

                var index = parseInt(row_index) - 3;// - 1;

                if (gvNonAGRData > 0) {

                    var rbtnFull = document.getElementById('ContentPlaceHolder1_gvNonAGRData_rbtnFull_' + index);
                    var txtRSRSubDivExtent = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivExtent_' + index).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition_' + index).value;

                    if (rbtnFull.checked) {
                        document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition_' + index).value = txtRSRSubDivExtent;
                    }
                    else {
                        document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition_' + index).value = "";
                    }
                }
            });
        });

         

           

        function AssignValue() {
            //alert("Hi");
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvNonAGRData_rbtnFullF');
            var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtRSRSubDivExtent').value;
            if (rbtnFullF.checked) {
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition').value = txtRSRSubDivExtentF;
            }
            else {
                document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAreaunderRequisition').value = "";
            }
        }

    </script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {



            // Non AG Jqeury Grid Start  //

            $('.tblNonAGJdatatable').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,
                'autoWidth': false,
                //'aoColumns':  ,
                //'aoColumnDefs': [
                //    { 'bSortable': false, "aTargets": [0, 17] }

                //]
                "columnDefs": [{ "orderable": false, "targets": [0, 1] }]
                //        // Or using columns option.
                //        //"columns": [null, null, null, { "orderable": false}]

            });

            // Non AG End //


        });





    </script>
    <style>
        .tabbed.round ul li.app1b,
        .tabbed.round ul li.app1b:before,
        .tabbed.round ul li.app1b:after {
            background: #ed9841 !important;
        }
    </style>
    <script type="text/javascript">
        $('app1a').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
    </script>
</asp:Content>
