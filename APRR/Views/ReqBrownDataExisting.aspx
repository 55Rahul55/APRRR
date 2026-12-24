<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ReqBrownDataExisting.aspx.cs" Inherits="APRR.Views.ReqBrownDataExisting" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />

    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>

    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }
          .form-control:disabled {
            background-color: #e9ecef !important;
        }
        .f1 {
            width: 78%;
            float: left;
            margin-right: 10px;
        }

        .f2 {
            width: 69%;
            float: left;
            margin-right: 10px;
        }

        .btn-primary {
            padding: 5px 10px;
        }

        input#ContentPlaceHolder1_flFilledMap {
            line-height: 29px !important;
            border-radius: 5px !important;
            width: 100% !important;
        }

        #ContentPlaceHolder1_flFilledMap:focus {
            border-color: #00000042 !important;
        }

        label {
            font-weight: 600;
            font-size: 14px;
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

        #ContentPlaceHolder1_gvAGFinal thead tr th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvAGFinal tbody tr th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
            font-size: 12px;
            border: 0.2px solid #fff;
            text-align: center;
            vertical-align: middle;
        }

         #ContentPlaceHolder1_gvAGDataDD th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }
        #ContentPlaceHolder1_gvAGFinalDD thead tr th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvAGFinalDD tbody tr th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
            font-size: 12px;
            border: 0.2px solid #fff;
            text-align: center;
            vertical-align: middle;
        }

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGDataDD td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGDataDD tr:first-child {
            display: none;
        }

        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }
        }

        @media(max-width:990px) {
            .mb-p {
                padding: 10px 0px;
            }
        }

        span.select2-selection {
            height: 36px !important;
        }

        /*#select2-ContentPlaceHolder1_ddlbenid-container {
            line-height: 34px;
        }*/



        #ContentPlaceHolder1_gvNonAGRData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: small;
        }

        #ContentPlaceHolder1_gvNonAGRData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvNonAGRData tr:first-child {
            display: none;
        }

        .table-striped > tbody > tr:nth-of-type(odd) > * {
            /*--bs-table-accent-bg:var(--bs-table-striped-bg);
            color: var(--bs-table-striped-color);*/
            background-color: white !important;
        }
    </style>

    <style type="text/css">
        .nav-justified {
            background: #074a86 !important;
        }

            .nav-justified li a {
                color: #fff !important;
            }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        .nav-justified .nav-item, .nav-justified > .nav-link {
            border-right: 1px solid #fff !important;
        }
    </style>

    <style type="text/css">
        .nav-justified, .btn-group-justified a.btn-primary {
            /*background: #074a86 !important;*/
        }

        .btn-group-justified a.btn-primary, .btn-group-justified input {
            border-radius: 0px !important;
            border-color: transparent !important;
        }

            /*.btn-group-justified input {
            background-color: #216599;
            margin-right: 5px;
            border-top-left-radius: 4px !important;
            border-top-right-radius: 4px !important;
        }*/
            .btn-group-justified input[type="submit"] {
                background-color: #216599;
                margin-right: 0px;
                border-radius: 15px 15px 0px 0px !important;
                min-width: 200px;
                border: 0px solid #fff !important;
                outline: none !important;
            }

        #ContentPlaceHolder1_divDD,
        #ContentPlaceHolder1_divPN,
        #ContentPlaceHolder1_divAward {
            /*border: 2px solid #064372 !important;*/
            box-shadow: 0px 2px 7px #a39f9f;
            padding: 10px;
            border-radius: 4px !important;
            margin-bottom: 15px;
        }

        .btn-group-justified a.btn-primary.active {
            background: #0f63ad !important;
        }


        .nav-justified li a {
            color: #fff !important;
        }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        /*[type=button]:not(:disabled), [type=reset]:not(:disabled),*/ [type=submit]:not(:disabled) /*, button:not(:disabled)*/ {
            border: 1px solid #fff !important;
        }

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }
    </style>



    <script>
     
        function ValidateAGGridData(e) {

            debugger;
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation ")
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').focus();
                e.preventDefault();
                return false;
            }

            var ddlVillage = document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageF').value;
            if (ddlVillage == "" || ddlVillage == null) {
                alert("Please Select Village")
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageF').focus();
                e.preventDefault();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSurveyNo').value == "") {
                alert('Please enter RSR Survey No');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSurveyNo').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSurveyNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSurveyNo').value.charAt(0)) == false) {
                alert('RSR Survey No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSurveyNo').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRExtent').value == "") {
                alert('Please enter RSR Total Extent in Acres');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').value == "") {
                alert('Please enter RSR Sub Division');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').value.charAt(0)) == false) {
                alert('RSR Sub Division First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').value.charAt(0) == "0") {
            //    alert('Please enter valid RSR Sub Division');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision').focus();
            //    return false;
            //}
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value == "") {
                alert('Please enter RSR Sub Division Extent(acres)');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value.charAt(0) == "0") {
            //    alert('Please enter valid RSR Sub Division Extent(acres)');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').focus();
            //    return false;
            //}

            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandClassificationF').value == "") {
                alert('Please select Classification of Land');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandClassificationF').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandTypeF').value == "") {
                alert('Please select Land type');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandTypeF').focus();
                return false;
            }

            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').value=="") {
            //    alert("Please enter Aadhaar No");
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').focus();
            //    e.preventDefault();
            //    return false;

            //}

            var txtAadharNumber = document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').focus();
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
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').focus();
                    e.preventDefault();
                    return false;
                }

            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').value == "") {
                alert('Please enter Name of the Land Owner');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').value.charAt(0)) == false) {
                alert('Name of the Land Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').value.charAt(0) == ".") {
                alert('Name of the Land Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharName').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').value == "") {
                alert('Please enter Father/Husband Name');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').value.charAt(0)) == false) {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').value.charAt(0) == ".") {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtFatherName').focus();
                return false;
            }

            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').value == "") {
            //    alert('Please enter Phone No');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').focus();
            //    return false;
            //}
            var Mobile = document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').value;
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').value != "") {

                if (Number(Mobile.length) < 10) {
                    alert("Please enter valid Phone No");
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').focus();
                    return false;
                }

                if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                    alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').focus();
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtPhoneNo').value = "";
                    return false;
                }
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').value == "") {
                alert('Please Enter Owner Extent in Acres');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').focus();
                return false;
            }

            var ExtentSelectFull = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            var ExtentSelectPart = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPartF');

            debugger;
            if (ExtentSelectFull.checked == false && ExtentSelectPart.checked == false) {
                alert('Please Select Extent Selection');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value == "") {
                alert('Please Enter Area under requisition(in Acres)');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNorth').value == "") {
                alert('Please enter North');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtNorth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNorth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtNorth').value.charAt(0)) == false) {
                alert('North First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtNorth').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtEast').value == "") {
                alert('Please enter East');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtEast').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtEast').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtEast').value.charAt(0)) == false) {
                alert('East First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtEast').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtWest').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtWest').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtWest').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtWest').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtWest').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSouth').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSouth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSouth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSouth').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSouth').focus();
                return false;
            }

            //var ddlTypeF = document.getElementById('ContentPlaceHolder1_gvAGData_ddlTypeF').value;
            //if (ddlTypeF == "" || ddlTypeF == null) {
            //    alert("Please Select Type")
            //    document.getElementById('ContentPlaceHolder1_gvAGData_ddlTypeF').focus();
            //    e.preventDefault();
            //    return false;
            //}

            //var ddlSubTypeF = document.getElementById('ContentPlaceHolder1_gvAGData_ddlSubTypeF').value;
            //if (ddlSubTypeF == "" || ddlSubTypeF == null) {
            //    alert("Please Select Sub Type")
            //    document.getElementById('ContentPlaceHolder1_gvAGData_ddlSubTypeF').focus();
            //    e.preventDefault();
            //    return false;
            //}
            //var txtCount = document.getElementById('ContentPlaceHolder1_gvAGData_txtCount').value;
            //if (txtCount == "" || txtCount == null) {
            //    alert("Please Enter Count")
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtCount').focus();
            //    e.preventDefault();
            //    return false;
            //}


        }



        function ValidateAGData(e) {

            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null || ddlProjectName == "00") {
                alert("Please Select Name of the Project")
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            debugger;

            var AGorNonAG = $('#ContentPlaceHolder1_rbtnlstAGNonAG input:checked').val();
            //alert(AGorNonAG);
            //if (AGorNonAG == "1") {


            var gvAGFinal = document.getElementById('<%= gvAGFinal.ClientID %>'); //
            if (gvAGFinal == null) {
                alert("Please add atleast one row")

                e.preventDefault();
                return false;
            }
            else {
                var rows = gvAGFinal.getElementsByTagName("tr");
                if (gvAGFinal == null || rows.length <= 1) {
                    alert("Please add atleast one row")

                    e.preventDefault();
                    return false;
                }

            }

            if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                status = false
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value.charAt(0)) == false) {
                alert('Department letter No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtDate').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDate').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value != "") {
                var str1 = document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value;
                var validdec = /^\d+\.?\d*$/;
                if (!validdec.test(str1)) {
                    Message('Error', 'Please Enter Estimated cost is Valied Decimal Number. Like Ex: 10.00,1.25', 'error');
                    document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                    status = false
                    return false;
                }
            }


            var txtAGLandArea = document.getElementById('<%= txtAGLandArea.ClientID %>').value;
            if (txtAGLandArea == "" || txtAGLandArea == null) {
                alert("Please Enter Area of Agriculture Land(Extent in acres)")
                document.getElementById('<%= txtAGLandArea.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtAGReason = document.getElementById('<%= txtAGReason.ClientID %>').value;
            if (txtAGReason == "" || txtAGReason == null) {
                alert("Please Enter Reason for inclusion of agriculture & irrigated multi cropped land")
                document.getElementById('<%= txtAGReason.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('<%= txtAGReason.ClientID %>').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('<%= txtAGReason.ClientID %>').value.charAt(0)) == false) {
                alert('Reason for inclusion of agriculture & irrigated multi cropped land First Character Should not allow Special Characters');
                document.getElementById('<%= txtAGReason.ClientID %>').focus();
                return false;
            }


            var flFiledMap = document.getElementById('<%= flFiledMap.ClientID %>');//.value;


            if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0)) {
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

            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0)) {
                alert("Please Select Detailed Project Report (DPR)")
                document.getElementById('<%= flProjectReport.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flProjectReport != null && flProjectReport.files != null && flProjectReport.files.length > 0 && typeof (flProjectReport.files) != undefined) {

                if (flProjectReport.files[0].type != "application/pdf") {
                    alert("Detailed Project Report (DPR) File .pdf file only");
                    document.getElementById("<%=flProjectReport.ClientID %>").focus();
                    return false;
                }
            }
            //}


            ShowProgress();
        }

    </script>
    <script>

        function ValidateAGGridDataDD(e) {

            debugger;
            var ddlDistrict = document.getElementById('<%= ddlDistrictDD.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrictDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlMandalF').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation ")
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlMandalF').focus();
                e.preventDefault();
                return false;
            }

            var ddlVillage = document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlVillageF').value;
            if (ddlVillage == "" || ddlVillage == null) {
                alert("Please Select Village")
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlVillageF').focus();
                e.preventDefault();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSurveyNo').value == "") {
                alert('Please enter RSR Survey No');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSurveyNo').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSurveyNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSurveyNo').value.charAt(0)) == false) {
                alert('RSR Survey No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSurveyNo').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRExtent').value == "") {
                alert('Please enter RSR Total Extent in Acres');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').value == "") {
                alert('Please enter RSR Sub Division');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').value.charAt(0)) == false) {
                alert('RSR Sub Division First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').value.charAt(0) == "0") {
            //    alert('Please enter valid RSR Sub Division');
            //    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivision').focus();
            //    return false;
            //}
            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivExtent').value == "") {
                alert('Please enter RSR Sub Division Extent(acres)');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivExtent').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivExtent').value.charAt(0) == "0") {
            //    alert('Please enter valid RSR Sub Division Extent(acres)');
            //    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtRSRSubDivExtent').focus();
            //    return false;
            //}

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlLandClassificationF').value == "") {
                alert('Please select Classification of Land');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlLandClassificationF').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlLandTypeF').value == "") {
                alert('Please select Land type');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_ddlLandTypeF').focus();
                return false;
            }

            var txtAadharNumber = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAadharNo').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAadharNo').focus();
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
                    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAadharNo').focus();
                    e.preventDefault();
                    return false;
                }

            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').value == "") {
                alert('Please enter Name of the Land Owner');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').value.charAt(0)) == false) {
                alert('Name of the Land Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').value.charAt(0) == ".") {
                alert('Name of the Land Owner First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharName').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').value == "") {
                alert('Please enter Father/Husband Name');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').value.charAt(0)) == false) {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').value.charAt(0) == ".") {
                alert('Father/Husband Name First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtFatherName').focus();
                return false;
            }

            //if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').value == "") {
            //    alert('Please enter Phone No');
            //    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').focus();
            //    return false;
            //}
            var Mobile = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').value;
            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').value != "") {

                if (Number(Mobile.length) < 10) {
                    alert("Please enter valid Phone No");
                    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').focus();
                    return false;
                }

                if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                    alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').focus();
                    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPhoneNo').value = "";
                    return false;
                }
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').value == "") {
                alert('Please Enter Owner Extent in Acres');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').focus();
                return false;
            }

            var ExtentSelectFull = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnFullF');
            var ExtentSelectPart = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnPartF');

            debugger;
            if (ExtentSelectFull.checked == false && ExtentSelectPart.checked == false) {
                alert('Please Select Extent Selection');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value == "") {
                alert('Please Enter Area under requisition(in Acres)');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtNorth').value == "") {
                alert('Please enter North');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtNorth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtNorth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtNorth').value.charAt(0)) == false) {
                alert('North First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtNorth').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtEast').value == "") {
                alert('Please enter East');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtEast').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtEast').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtEast').value.charAt(0)) == false) {
                alert('East First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtEast').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtWest').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtWest').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtWest').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtWest').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtWest').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtSouth').value == "") {
                alert('Please enter South');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtSouth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtSouth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtSouth').value.charAt(0)) == false) {
                alert('South First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtSouth').focus();
                return false;
            }

           


        }

        function ValidateAGDataDD(e) {

            var ddlProjectName = document.getElementById('<%= ddlProjectNameDD.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null || ddlProjectName=="00") {
                alert("Please Select Name of the Project")
                document.getElementById('<%= ddlProjectNameDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDistrict = document.getElementById('<%= ddlDistrictDD.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrictDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            debugger;

            var AGorNonAG = $('#ContentPlaceHolder1_rbtnlstAGNonAGDD input:checked').val();
            //alert(AGorNonAG);
            //if (AGorNonAG == "1") {


            var gvAGFinal = document.getElementById('<%= gvAGFinalDD.ClientID %>'); //
            if (gvAGFinal == null) {
                alert("Please add atleast one row")

                e.preventDefault();
                return false;
            }
            else {
                var rows = gvAGFinal.getElementsByTagName("tr");
                if (gvAGFinal == null || rows.length <= 1) {
                    alert("Please add atleast one row")

                    e.preventDefault();
                    return false;
                }

            }

            if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNoDD').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNoDD').focus();
                status = false
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNoDD').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtDepartmentletterNoDD').value.charAt(0)) == false) {
                alert('Department letter No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNoDD').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtDateDD').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDateDD').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProjectDD').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProjectDD').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProjectDD').value != "") {
                var str1 = document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProjectDD').value;
                var validdec = /^\d+\.?\d*$/;
                if (!validdec.test(str1)) {
                    Message('Error', 'Please Enter Estimated cost is Valied Decimal Number. Like Ex: 10.00,1.25', 'error');
                    document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProjectDD').focus();
                    status = false
                    return false;
                }
            }


            var txtAGLandArea = document.getElementById('<%= txtAGLandAreaDD.ClientID %>').value;
            if (txtAGLandArea == "" || txtAGLandArea == null) {
                alert("Please Enter Area of Agriculture Land(Extent in acres)")
                document.getElementById('<%= txtAGLandAreaDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtAGReason = document.getElementById('<%= txtAGReasonDD.ClientID %>').value;
            if (txtAGReason == "" || txtAGReason == null) {
                alert("Please Enter Reason for inclusion of agriculture & irrigated multi cropped land")
                document.getElementById('<%= txtAGReasonDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('<%= txtAGReasonDD.ClientID %>').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('<%= txtAGReasonDD.ClientID %>').value.charAt(0)) == false) {
                alert('Reason for inclusion of agriculture & irrigated multi cropped land First Character Should not allow Special Characters');
                document.getElementById('<%= txtAGReasonDD.ClientID %>').focus();
                return false;
            }


            var flFiledMap = document.getElementById('<%= flFiledMapDD.ClientID %>');//.value;


            if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0)) {
                alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)")
                document.getElementById('<%= flFiledMapDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flFiledMap != null && flFiledMap.files != null && flFiledMap.files.length > 0 && typeof (flFiledMap.files) != undefined) {

                if (flFiledMap.files[0].type != "application/pdf") {
                    alert("Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch) File .pdf file only");
                    document.getElementById("<%=flFiledMapDD.ClientID %>").focus();
                    return false;
                }
                <%--var size = parseFloat(fileUpload.files[0].size / 1024).toFixed(2);
                if (size > maxFilesize) {
                    alert("Technical Sanctioning Authority File max size 5MB only");
                    document.getElementById("<%=flFiledMap.ClientID %>").focus();
                    return false;
                }--%>

            }

            var flProjectReport = document.getElementById('<%= flProjectReportDD.ClientID %>');//.value;

            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0)) {
                alert("Please Select Detailed Project Report (DPR)")
                document.getElementById('<%= flProjectReportDD.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flProjectReport != null && flProjectReport.files != null && flProjectReport.files.length > 0 && typeof (flProjectReport.files) != undefined) {

                if (flProjectReport.files[0].type != "application/pdf") {
                    alert("Detailed Project Report (DPR) File .pdf file only");
                    document.getElementById("<%=flProjectReportDD.ClientID %>").focus();
                    return false;
                }
            }
            //}
                if (document.getElementById('<%= txtform6date.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtform6date.ClientID %>').focus();
                return false;
            }
                 if (document.getElementById('<%= txtSummary.ClientID %>').value == "") {
                Message('Error', 'Please enter summary of social impact Assesment Report', 'error');
                document.getElementById('<%= txtSummary.ClientID %>').focus();
                return false;
            }
          
           
            
            if (document.getElementById('<%= txtTotalFamilies.ClientID %>').value == "") {
                Message('Error', 'Please enter Total No.of Families are likely to be displaced', 'error');
                document.getElementById('<%= txtTotalFamilies.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtReasons.ClientID %>').value == "") {
                Message('Error', 'Please enter Reasons for necessitating displacement', 'error');
                document.getElementById('<%= txtReasons.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtSectionsAct.ClientID %>').value == "") {
                Message('Error', 'Please enter Under Section-43(1) of the Act', 'error');
                document.getElementById('<%= txtSectionsAct.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtDate2.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtDate2.ClientID %>').focus();
                return false;
            }

            if ($('#ContentPlaceHolder1_radioLand').find('input:checked').length == 0) {
                Message('Error', 'Please Select Is lands be acquired under the provisions of Section 40 of the Act', 'error');
                $('#ContentPlaceHolder1_radioLand').focus();
                return false;
            }
            if ($("#<%=radioLand.ClientID%> input:checked").val() == '1') {

                if (document.getElementById('<%= txtSub.ClientID %>').value == "") {
                    Message('Error', 'Please enter Under Sub section(4)', 'error');
                    document.getElementById('<%= txtSub.ClientID %>').focus();
                    return false;
                }
            }
                 var file_LAO_Inspection = document.getElementById('<%= file_LAO_Inspection.ClientID %>');
                if (file_LAO_Inspection.value == "" || file_LAO_Inspection.value == null) {
                    Message('Error', 'Please Upload LAO Inspection Report', 'error');
                document.getElementById('<%= file_LAO_Inspection.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_LAO_Inspection != null && file_LAO_Inspection.files != null && file_LAO_Inspection.files.length > 0 && typeof (file_LAO_Inspection.files) != undefined) {
                    if (file_LAO_Inspection.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }

                var file_Field_Verification = document.getElementById('<%= file_Field_Verification.ClientID %>');
                if (file_Field_Verification.value == "" || file_Field_Verification.value == null) {
                    Message('Error', 'Please Upload Field Verification Report', 'error');
                document.getElementById('<%= file_Field_Verification.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_Field_Verification != null && file_Field_Verification.files != null && file_Field_Verification.files.length > 0 && typeof (file_Field_Verification.files) != undefined) {
                    if (file_Field_Verification.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }

                var file_Surveyors_Field_Verification = document.getElementById('<%= file_Surveyors_Field_Verification.ClientID %>');
                if (file_Surveyors_Field_Verification.value == "" || file_Surveyors_Field_Verification.value == null) {
                    Message('Error', 'Please Upload Surveyors Field Verification Report', 'error');
                document.getElementById('<%= file_Surveyors_Field_Verification.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_Surveyors_Field_Verification != null && file_Surveyors_Field_Verification.files != null && file_Surveyors_Field_Verification.files.length > 0 && typeof (file_Surveyors_Field_Verification.files) != undefined) {
                    if (file_Surveyors_Field_Verification.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }
                var file_Combined_Sketch = document.getElementById('<%= file_Combined_Sketch.ClientID %>');
                if (file_Combined_Sketch.value == "" || file_Combined_Sketch.value == null) {
                    Message('Error', 'Please Upload Combined Sketch', 'error');
                document.getElementById('<%= file_Combined_Sketch.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_Combined_Sketch != null && file_Combined_Sketch.files != null && file_Combined_Sketch.files.length > 0 && typeof (file_Combined_Sketch.files) != undefined) {
                    if (file_Combined_Sketch.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }
                var file_RSRFLR = document.getElementById('<%= file_RSRFLR.ClientID %>');
                if (file_RSRFLR.value == "" || file_RSRFLR.value == null) {
                    Message('Error', 'Please Upload RSR/FLR', 'error');
                document.getElementById('<%= file_RSRFLR.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_RSRFLR != null && file_RSRFLR.files != null && file_RSRFLR.files.length > 0 && typeof (file_RSRFLR.files) != undefined) {
                    if (file_RSRFLR.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }
                    if (document.getElementById('<%= txtothersupload.ClientID %>').value !== "") {
                        var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                        var other = document.getElementById('<%= txtothersupload.ClientID %>').value;
                        if (file_Others.value == "" || file_Others.value == null) {
                            Message('Error', 'Please Upload ' + other + '', 'error');
                            document.getElementById('<%= file_Others.ClientID %>').focus();
                            e.preventDefault();
                            return false;
                        }
                        else if (file_Others != null && file_Others.files != null && file_Others.files.length > 0 && typeof (file_Others.files) != undefined) {
                            if (file_Others.files[0].type != "application/pdf") {
                                Message('Error', 'Please Upload Document file .pdf file only', 'error');
                                e.preventDefault();
                                return false;
                            }
                        }
                    }
                    var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                    if (file_Others.value !== "") {
                       if (document.getElementById('<%= txtothersupload.ClientID %>').value == "") {
                         Message('Error', 'Please Enter if Others', 'error');
                            document.getElementById('<%= txtothersupload.ClientID %>').focus();
                         return false;
                         }
                    }
                  if (document.getElementById('<%= txtGazetteNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Gazette No', 'error');
                document.getElementById('<%= txtGazetteNo.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate2.ClientID %>').value == "") {
                //alert("Please Select Offical Gazette of Date of Publication");
                Message('Error', 'Please Select  Offical Gazette of Date of Publication', 'error');
                //$("#ContentPlaceHolder1_fileProof1").Message();
                <%--   document.getElementById('<%= txtPubDate2.ClientID %>').focus();--%>
               <%-- document.getElementById('<%= txtPubDate2.ClientID %>').scrollIntoView();--%>
                return false;
            }


            var hdnfilePf1 = $("#ContentPlaceHolder1_txtfileProof1").val();
            if (hdnfilePf1 == "" || hdnfilePf1 == undefined) {

                var filePf1 = document.getElementById('<%= fileProof1.ClientID %>');
                if (filePf1 == "" || filePf1 == null || filePf1 == undefined || filePf1.files.length == 0) {
                    Message('Error', 'Please Upload the  Offical Gazette of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof1").val("");

                    return false;
                }
                else if (filePf1 != null && filePf1.files != null && filePf1.files.length > 0 && typeof (filePf1.files) != undefined) {

                    if (filePf1.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload the  Offical Gazette of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof1").val("");
                        return false;
                    }

                }
            }


            if (document.getElementById('<%= ddlNewsPaper1.ClientID %>').value == "0" ) {
                Message('Error', 'Please Select Name of the News Paper-1', 'error');
                document.getElementById('<%= ddlNewsPaper1.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate3.ClientID %>').value == "") {
                Message('Error', 'Please Select  News Paper-1 of Date of Publication', 'error');
              <%--  document.getElementById('<%= txtPubDate3.ClientID %>').focus();--%>
                return false;
            }



            var hdnfilePf2 = $("#ContentPlaceHolder1_txtfileProof2").val();
            if (hdnfilePf2 == "" || hdnfilePf2 == undefined) {
                //var filePf3 = $("#ContentPlaceHolder1_fileProof3").val();
                var filePf2 = document.getElementById('<%= fileProof2.ClientID %>');
                if (filePf2 == "" || filePf2 == null || filePf2 == undefined || filePf2.files.length == 0) {
                    Message('Error', 'Please  Upload the  News Paper-1 of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof2").val("");

                    return false;
                }
                else if (filePf2 != null && filePf2.files != null && filePf2.files.length > 0 && typeof (filePf2.files) != undefined) {

                    if (filePf2.files[0].type != "application/pdf") {

                        Message('Error', 'Please  Upload the  News Paper-1 of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof2").val("");
                        return false;
                    }

                }
            }

             if (document.getElementById('<%= ddlNewsPaper2.ClientID %>').value == "0" ) {
                Message('Error', 'Please Select Name of the News Paper-2', 'error');
                document.getElementById('<%= ddlNewsPaper2.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPubDate4.ClientID %>').value == "") {
                Message('Error', 'Please Select News Paper-2 of Date of Publication', 'error');
                <%--document.getElementById('<%= txtPubDate4.ClientID %>').focus();--%>
                return false;
            }

            var hdnfilePf3 = $("#ContentPlaceHolder1_txtfileProof3").val();
            if (hdnfilePf3 == "" || hdnfilePf3 == undefined) {
                //var filePf3 = $("#ContentPlaceHolder1_fileProof3").val();
                var filePf3 = document.getElementById('<%= fileProof3.ClientID %>');
                if (filePf3 == "" || filePf3 == null || filePf3 == undefined || filePf3.files.length == 0) {
                    Message('Error', 'Please  Upload the News Paper-2 of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof3").val("");

                    return false;
                }
                else if (filePf3 != null && filePf3.files != null && filePf3.files.length > 0 && typeof (filePf3.files) != undefined) {

                    if (filePf3.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload the  News Paper-2 of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof3").val("");
                        return false;
                    }

                }
            }

            if (document.getElementById('<%= ddlLocality.ClientID %>').value == "0" || document.getElementById('<%= ddlLocality.ClientID %>').value == "") {
                Message('Error', 'Please Select Locality', 'error');
                document.getElementById('<%= ddlLocality.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate5.ClientID %>').value == "") {
                Message('Error', 'Please Select  Locality Of Date of Publication', 'error');
                <%--document.getElementById('<%= txtPubDate5.ClientID %>').focus();--%>
                return false;
            }



            var hdnfilePf4 = $("#ContentPlaceHolder1_txtfileProof4").val();
            if (hdnfilePf4 == "" || hdnfilePf4 == undefined) {
          
                var filePf4 = document.getElementById('<%= fileProof4.ClientID %>');
                if (filePf4 == "" || filePf4 == null || filePf4 == undefined || filePf4.files.length == 0) {
                    Message('Error', 'Please Upload the  Locality of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof4").val("");

                    return false;
                }
                else if (filePf4 != null && filePf4.files != null && filePf4.files.length > 0 && typeof (filePf4.files) != undefined) {

                    if (filePf4.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload the (c) Locality of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof4").val("");
                        return false;
                    }

                }
            }



            //} locality radio function close


            if ($('#ContentPlaceHolder1_rdWebsite').find('input:checked').length == 0) {
                Message('Error', 'Please Select  Website (uploaded on the website of the appropriate Government)', 'error');
                $('#ContentPlaceHolder1_rdWebsite').focus();
                return false;
            }

            if ($('#ContentPlaceHolder1_rdWebsite').find('input:checked').val() == "Y") {

                if (document.getElementById('<%= txtWebsite.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Name of the Website', 'error');
                    document.getElementById('<%= txtWebsite.ClientID %>').focus();
                    return false;
                }


                if (document.getElementById('<%= txtPubDate6.ClientID %>').value == "") {
                    Message('Error', 'Please Select  Website of Date of Publication', 'error');
                   <%-- document.getElementById('<%= txtPubDate6.ClientID %>').focus();--%>
                        return false;
                    }






                    var hdnfilePf5 = $("#ContentPlaceHolder1_txtfileProof5").val();
                    if (hdnfilePf5 == "" || hdnfilePf5 == undefined) {
                        //var filePf3 = $("#ContentPlaceHolder1_fileProof3").val();
                        var filePf5 = document.getElementById('<%= fileProof5.ClientID %>');
                        if (filePf5 == "" || filePf5 == null || filePf5 == undefined || filePf5.files.length == 0) {
                            Message('Error', 'Please Upload the Locality of Upload Supporting Proof', 'error');
                            $("#ContentPlaceHolder1_fileProof5").val("");

                            return false;
                        }
                        else if (filePf5 != null && filePf5.files != null && filePf5.files.length > 0 && typeof (filePf5.files) != undefined) {

                            if (filePf5.files[0].type != "application/pdf") {

                                Message('Error', 'Please Upload the Locality of Upload Supporting Proof (.pdf file only)', 'error');
                                $("#ContentPlaceHolder1_fileProof5").val("");
                                return false;
                            }

                        }
                    }







                }

                if ($('#ContentPlaceHolder1_rdAffectedarea').find('input:checked').length == 0) {
                    Message('Error', 'Please Select (e) Affected Areas (in the affected areas, in such manner as may be prescribed)', 'error');
                    $('#ContentPlaceHolder1_rdAffectedarea').focus();
                    return false;
                }

                if ($('#ContentPlaceHolder1_rdAffectedarea').find('input:checked').val() == "Y") {

                    if (document.getElementById('<%= txtPubManner.ClientID %>').value == "") {
                        Message('Error', 'Please Enter Published Manner', 'error');
                        document.getElementById('<%= txtPubManner.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtPubDate7.ClientID %>').value == "") {
                        Message('Error', 'Please Select Affected Area of Date of Publication', 'error');
                        <%--document.getElementById('<%= txtPubDate7.ClientID %>').focus();--%>
                    return false;
                }



                var hdnfilePf6 = $("#ContentPlaceHolder1_txtfileProof6").val();
                if (hdnfilePf6 == "" || hdnfilePf6 == undefined) {
                    //var filePf3 = $("#ContentPlaceHolder1_fileProof3").val();
                    var filePf6 = document.getElementById('<%= fileProof6.ClientID %>');
                    if (filePf6 == "" || filePf6 == null || filePf6 == undefined || filePf6.files.length == 0) {

                        Message('Error', 'Please Upload the Affected Area of Upload Supporting Proof', 'error');
                        $("#ContentPlaceHolder1_fileProof6").val("");

                        return false;
                    }
                    else if (filePf6 != null && filePf6.files != null && filePf6.files.length > 0 && typeof (filePf6.files) != undefined) {

                        if (filePf6.files[0].type != "application/pdf") {

                            Message('Error', 'Please Upload the Affected Area of Upload Supporting Proof (.pdf file only)', 'error');
                            $("#ContentPlaceHolder1_fileProof6").val("");
                            return false;
                        }

                    }
                }



            }

            ShowProgress();
        }

    </script>

    <script>
        function ValidateNonAGData(e) {

            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null || ddlProjectName == "00") {
                alert("Please Select Name of the Project")
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            debugger;

            var AGorNonAG = $('#ContentPlaceHolder1_rbtnlstAGNonAG input:checked').val();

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


            if (document.getElementById('ContentPlaceHolder1_txtNonAGLetterNo').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtNonAGLetterNo').focus();
                status = false
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtNonAGLetterNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNonAGLetterNo').value.charAt(0)) == false) {
                alert('Department letter No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_txtNonAGLetterNo').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtNonAGDate').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtNonAGDate').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtNonAGProjectCost').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtNonAGProjectCost').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtNonAGProjectCost').value != "") {
                var str1 = document.getElementById('ContentPlaceHolder1_txtNonAGProjectCost').value;
                var validdec = /^\d+\.?\d*$/;
                if (!validdec.test(str1)) {
                    Message('Error', 'Please Enter Estimated cost is Valied Decimal Number. Like Ex: 10.00,1.25', 'error');
                    document.getElementById('ContentPlaceHolder1_txtNonAGProjectCost').focus();
                    status = false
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


            if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0)) {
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

            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0)) {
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


            ShowProgress();
        }


    </script>


    <style>
        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }

        .tabbed.round ul li.app1a,
        .tabbed.round ul li.app1a:before,
        .tabbed.round ul li.app1a:after {
            background: #ed9841 !important;
        }
        .card-style1{
            padding:5px;
        }
    </style>
    <script type="text/javascript">

       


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
            $('#<%= radioLand.ClientID %> input').change(function () {
                if ($(this).val() === '1') {

                    $('#<%= pnlsub.ClientID %>').css("display", "block");
            }
            else {

                $('#<%= pnlsub.ClientID %>').css("display", "none");
            }


                  });


            $('#<%= rdWebsite.ClientID %> input').change(function () {
                if ($('#ContentPlaceHolder1_rdWebsite').find('input:checked').val() == "Y") {
                    $('#ContentPlaceHolder1_txtWebsite').attr("disabled", false);
                    $('#ContentPlaceHolder1_txtPubDate6').attr("disabled", false);
                    $('#ContentPlaceHolder1_fileProof5').attr("disabled", false);



                }
                else {

                    $('#ContentPlaceHolder1_txtWebsite').attr("disabled", true);
                    $('#ContentPlaceHolder1_txtWebsite').val("");
                    $('#ContentPlaceHolder1_txtPubDate6').attr("disabled", true);
                    $('#ContentPlaceHolder1_txtPubDate6').val("");
                    $('#ContentPlaceHolder1_fileProof5').attr("disabled", true);
                    $('#ContentPlaceHolder1_fileProof5').val("");


                }


            });


            //ContentPlaceHolder1_rdAffectedarea txtPubManner txtPubDate7 fileProof6
            $('#<%= rdAffectedarea.ClientID %> input').change(function () {
                if ($('#ContentPlaceHolder1_rdAffectedarea').find('input:checked').val() == "Y") {
                    $('#ContentPlaceHolder1_txtPubManner').attr("disabled", false);
                    $('#ContentPlaceHolder1_txtPubDate7').attr("disabled", false);
                    $('#ContentPlaceHolder1_fileProof6').attr("disabled", false);

                }
                else {

                    $('#ContentPlaceHolder1_txtPubManner').attr("disabled", true);
                    $('#ContentPlaceHolder1_txtPubManner').val("");
                    $('#ContentPlaceHolder1_txtPubDate7').attr("disabled", true);
                    $('#ContentPlaceHolder1_txtPubDate7').val("");
                    $('#ContentPlaceHolder1_fileProof6').attr("disabled", true);
                    $('#ContentPlaceHolder1_fileProof6').val("");

                }

            });
            // Check if the localstorage has values on page load, if yes, set the scroll left for the wrapper div

            var gridScrollPos = localStorage.getItem("GridScrollPosition"),

            $grid = $("#divAGData");

            gridScrollPos && $grid.scrollLeft(gridScrollPos);

            //Bind the Scroll event to the grid to capture the scroll position and store it in localstorage

            $grid.on('scroll', function () {

                localStorage.setItem("GridScrollPosition", $(this).scrollLeft());

            });

        });

        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
    </script>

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

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hfcreatedby" runat="server" />
    <div class="loading" align="center">
        Saving. Please wait.<br />
        <br />

        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
    </div>

    <section class="contact-box">
        <div class="container">
            <div class="card-style1" >
                <h5 class="formmainheading">Process of Brown Data  </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>
                <%-- <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>


                <div class="">
                    <div class="btn-group btn-group-justified d-block text-center">

                        <asp:Button ID="btnPN" class="btn btn-primary" runat="server" Text="Preliminary Notification" OnClick="btnPN_Click" />

                       <%-- <asp:Button ID="btnDD" class="btn btn-primary" runat="server" Text="Draft Declaration"   />
                        <asp:Button ID="btnAward" class="btn btn-primary" runat="server" Text="Award"  />--%>

                        <asp:Button ID="btnDD" class="btn btn-primary" runat="server" Text="Draft Declaration" OnClick="btnDD_Click" />
                        <asp:Button ID="btnAward" class="btn btn-primary" runat="server"  Enabled="false" Text="Award" OnClick="btnAward_Click" />

                    </div>
                </div>

                <div class="tab-pane" id="divPN" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;"> 
                    <h6 class="formmainheading">Enter Details for Preliminary Notification </h6>
                    <div class="row">
                        <div class="col-md-4">

                            <label>&nbsp;&nbsp;&nbsp;&nbsp; </label>
                            <br />
                            <%--<asp:RadioButtonList ID="rbtnlstAGNonAG" CssClass="form-control" runat="server" RepeatDirection="Horizontal" >
                            <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                            <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                        </asp:RadioButtonList>--%>
                            <asp:RadioButtonList ID="rbtnlstAGNonAG" CssClass="form-control" runat="server" Enabled="false" RepeatDirection="Horizontal" AutoPostBack="true"
                                OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged">
                                <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:Label ID="lblAutoID" runat="server" Visible="false"></asp:Label>
                            <asp:Label ID="lblApp1_LAO_ID" runat="server" Visible="false"></asp:Label>
                            <asp:Label ID="lblChildAutoIDEdit" runat="server" Visible="false"></asp:Label>

                            <asp:Label ID="lblApp1_Agri_Child_LAO_IDEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                        <div class="col-sm-4">
                            <label>Name of the Project <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" 
                                OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-4">
                            <label>District <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>


                    </div>

                    <div id="divdetails" runat="server">

                        <div id="divAG" runat="server">

                            <div class="row">


                                <div class="outer-wrapper" id="divAGData">

                                    <asp:GridView ID="gvAGData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                        Width="100%" EmptyDataText="No Records Found" ShowFooter="true" OnRowDataBound="gvAGData_RowDataBound">

                                        <Columns>
                                            <asp:TemplateField>

                                                <HeaderTemplate>
                                                    <tr>

                                                        <th rowspan="2">S.No.</th>
                                                        <%--<th rowspan="2">District <span style="color: red">*</span></th>--%>
                                                        <th rowspan="2">Mandal / Municipality / Municipal Corporation <span style="color: red">*</span></th>
                                                        <th rowspan="2">Village <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Survey No <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Total Extent in Acres <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division Extent(acres) <span style="color: red">*</span></th>
                                                        <th rowspan="2">Classification of Land <span style="color: red">*</span></th>
                                                        <th rowspan="2">Land type <span style="color: red">*</span></th>
                                                        <th rowspan="2">Khata No </th>
                                                        <th rowspan="2">Aadhaar No </th>
                                                        <th rowspan="2">Name of the Land Owner <span style="color: red">*</span></th>
                                                        <th rowspan="2">Father/Husband Name <span style="color: red">*</span></th>
                                                        <th rowspan="2">Phone No </th>
                                                        <th rowspan="2">Owner Extent in Acres <span style="color: red">*</span></th>
                                                        <th rowspan="2">Extent Selection <span style="color: red">*</span></th>
                                                        <th rowspan="2">Area under requisition(in Acres) <span style="color: red">*</span></th>
                                                        <th colspan="4">Boundaries of the area to be acquired <span style="color: red">*</span></th>
                                                        <th colspan="2">Details of Structures(Tanks,Tree,Wells,Buildings ect.) </th>
                                                        <th rowspan="2"></th>
                                                    </tr>
                                                    <tr>
                                                        <th>North</th>
                                                        <th>East</th>
                                                        <th>West</th>
                                                        <th>South</th>
                                                        <th>No. of Trees</th>
                                                        <th>No. of Structures</th>
                                                        <%--<th>Type & Sub Type</th>
                                                <th>Count</th>--%>
                                                    </tr>
                                                </HeaderTemplate>

                                                <ItemTemplate>
                                                </ItemTemplate>

                                                <FooterTemplate>


                                                    <td>1</td>
                                                    <%--<td>
                                                    <asp:DropDownList ID="ddlDistrictF" runat="server" Width="120" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrictF_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>--%>



                                                    <td>

                                                        <%--  <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                        <ContentTemplate>--%>

                                                        <asp:DropDownList ID="ddlMandalF" CssClass="form-control" Width="150" runat="server"
                                                            AutoPostBack="true" OnSelectedIndexChanged="ddlMandalF_SelectedIndexChanged">
                                                        </asp:DropDownList>
                                                        <%--  </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlDistrictF" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>

                                                    </td>
                                                    <td>

                                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                            <ContentTemplate>

                                                                <asp:DropDownList ID="ddlVillageF" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:AsyncPostBackTrigger ControlID="ddlMandalF" EventName="SelectedIndexChanged" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>




                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtRSRSurveyNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox></td>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox></td>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="120" MaxLength="50" runat="server"></asp:TextBox></td>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                            TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>




                                                        <asp:DropDownList ID="ddlLandClassificationF" CssClass="form-control" Width="120" runat="server">
                                                        </asp:DropDownList>
                                                    </td>

                                                    <td>
                                                        <asp:DropDownList ID="ddlLandTypeF" CssClass="form-control" Width="120" runat="server">
                                                        </asp:DropDownList>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtKhathaNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                                            TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtAadharNo" autocomplete="off" CssClass="form-control" Width="140" MaxLength="12" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender91" runat="server" Enabled="True"
                                                            TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtPattadharName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                            TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFatherName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                                            TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtPhoneNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="10" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                            TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" MaxLength="7" Width="120" 
                                                            runat="server" onblur="return CheckFooterValue1(event);"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                            TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td style="min-width:116px;">
                                                        <asp:RadioButton ID="rbtnFullF" runat="server"  onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Full" />
                                                        <asp:RadioButton ID="rbtnPartF" runat="server"  onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Part" />


                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtAreaunderRequisition" autocomplete="off" onblur="return CheckFooterValue(event);" 
                                                            CssClass="form-control" MaxLength="10" Width="120" runat="server"></asp:TextBox>

                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                            TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtNorth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtEast" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtWest" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtSouth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>


                                                        <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                            TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>

                                                    </td>


                                                    <td>
                                                        <asp:TextBox ID="txtCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender16" runat="server" Enabled="True"
                                                            TargetControlID="txtCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>

                                                        <asp:LinkButton ID="btnAddF" runat="server" Width="90" Text="Add Row" class="btn btn-primary" OnClientClick="return ValidateAGGridData(event);" OnClick="btnAddF_Click" />

                                                    </td>
                                                </FooterTemplate>

                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
                                </div>
                                <div class="outer-wrapper">




                                    <asp:GridView ID="gvAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false"
                                        CssClass="table table-bordered table-hover" EmptyDataText="No Records Found"
                                        Width="100%"  OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender">

                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--<asp:TemplateField HeaderText="District" ItemStyle-Width="200">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDistID" runat="server" Visible="false" Width="200" Text='<%#Eval("DistID") %>'></asp:Label>
                                                <asp:Label ID="lblDistName" runat="server" Width="200" Text='<%#Eval("DistName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="200">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="200" Text='<%#Eval("MandalID") %>'></asp:Label>
                                                    <asp:Label ID="lblMandalName" runat="server" Width="200" Text='<%#Eval("MandalName") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Village" ItemStyle-Width="200">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="200" Text='<%#Eval("VillageID") %>'></asp:Label>
                                                    <asp:Label ID="lblVillageName" runat="server" Width="200" Text='<%#Eval("VillageName") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Survey No" ItemStyle-Width="110">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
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
                                            <asp:TemplateField HeaderText="Classification<br> of Land" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                    <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Land Type" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                                    <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Khatha No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Name of the<br> Land Owner" ItemStyle-Width="150">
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
                                            <asp:TemplateField HeaderText="Owner Extent in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Area under requisition(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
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
                                            <asp:TemplateField HeaderText="No.of Trees" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblType" runat="server" Width="90px" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="No.of Structures" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="118px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCount" runat="server" Width="118px" Text='<%#Eval("Structure_Count") %>'></asp:Label>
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

                                    <asp:GridView ID="gvAGFinalNew" runat="server" AutoGenerateColumns="false" Visible="false"
                                        CssClass="table table-bordered table-hover" ShowHeaderWhenEmpty="true"
                                        Width="100%">

                                        <Columns>
                                            <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="100">

                                                <ItemTemplate>
                                                    <span>
                                                        <asp:Label ID="lblChildAutoID" runat="server" Visible="false" Text='<%# Eval("IDK")%>'></asp:Label>
                                                        <asp:Label ID="lblIsEdited" runat="server" Visible="false" Text='<%# Eval("IsEdited")%>'></asp:Label>

                                                        <asp:Label ID="lblApp1_Agri_Child_LAO_ID" runat="server" Visible="false" Text='<%#Eval("App1_Agri_Child_LAO_ID")%>'></asp:Label>

                                                        <asp:Label ID="lblFlag" runat="server" Visible="false" Text='<%# Eval("Flag")%>'></asp:Label>

                                                        <asp:Label ID="lblPattadarPassBookID" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookID")%>'></asp:Label>
                                                        <asp:Label ID="lblPattadarPassBookName" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookName")%>'></asp:Label>
                                                        <asp:Label ID="lblPattadarPassBook_FilePath" runat="server" Visible="false" Text='<%# Eval("PattadarPassBook_FilePath")%>'></asp:Label>

                                                        <asp:Label ID="lblOneBID" runat="server" Visible="false" Text='<%# Eval("OneBID")%>'></asp:Label>
                                                        <asp:Label ID="lblOneBName" runat="server" Visible="false" Text='<%# Eval("OneBName")%>'></asp:Label>
                                                        <asp:Label ID="lblOneB_FilePath" runat="server" Visible="false" Text='<%# Eval("OneB_FilePath")%>'></asp:Label>

                                                        <asp:Label ID="lblAdangalID" runat="server" Visible="false" Text='<%# Eval("AdangalID")%>'></asp:Label>
                                                        <asp:Label ID="lblAdangal_FilePath" runat="server" Visible="false" Text='<%# Eval("Adangal_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblAdangalName" runat="server" Visible="false" Text='<%# Eval("AdangalName")%>'></asp:Label>

                                                        <asp:Label ID="lblDFormPattaID" runat="server" Visible="false" Text='<%# Eval("DFormPattaID")%>'></asp:Label>
                                                        <asp:Label ID="lblDFormPatta_FilePath" runat="server" Visible="false" Text='<%# Eval("DFormPatta_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblDFormPattaName" runat="server" Visible="false" Text='<%# Eval("DFormPattaName")%>'></asp:Label>

                                                        <asp:Label ID="lblECID" runat="server" Visible="false" Text='<%# Eval("ECID")%>'></asp:Label>
                                                        <asp:Label ID="lblEC_FilePath" runat="server" Visible="false" Text='<%# Eval("EC_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblECName" runat="server" Visible="false" Text='<%# Eval("ECName")%>'></asp:Label>

                                                        <asp:Label ID="lblRegistrationDocumentID" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentID")%>'></asp:Label>
                                                        <asp:Label ID="lblRegistrationDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("RegistrationDocument_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblRegistrationDocumentName" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentName")%>'></asp:Label>

                                                        <asp:Label ID="lblLinkDocumentID" runat="server" Visible="false" Text='<%# Eval("LinkDocumentID")%>'></asp:Label>
                                                        <asp:Label ID="lblLinkDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("LinkDocument_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblLinkDocumentName" runat="server" Visible="false" Text='<%# Eval("LinkDocumentName")%>'></asp:Label>

                                                        <asp:Label ID="lblWillID" runat="server" Visible="false" Text='<%# Eval("WillID")%>'></asp:Label>
                                                        <asp:Label ID="lblWill_FilePath" runat="server" Visible="false" Text='<%# Eval("Will_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblWillName" runat="server" Visible="false" Text='<%# Eval("WillName")%>'></asp:Label>

                                                        <asp:Label ID="lblFamilyMemberCertificateID" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateID")%>'></asp:Label>
                                                        <asp:Label ID="lblFamilyMemberCertificate_FilePath" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificate_FilePath")%>'></asp:Label>
                                                        <asp:Label ID="lblFamilyMemberCertificateName" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateName")%>'></asp:Label>





                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="140">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="140" Text='<%#Eval("MandalID") %>'></asp:Label>
                                                    <asp:Label ID="lblMandalName" runat="server" Width="140" Text='<%#Eval("MandalName") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="140px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Village" ItemStyle-Width="140">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="140" Text='<%#Eval("VillageID") %>'></asp:Label>
                                                    <asp:Label ID="lblVillageName" runat="server" Width="140" Text='<%#Eval("VillageName") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="140px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Survey No" ItemStyle-Width="110">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="110px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="110">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRExtent" runat="server" Width="110" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Sub Division" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRSubDivision" runat="server" Width="120" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="120px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="120" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Classification of Land" ItemStyle-Width="110">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="110" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                    <asp:Label ID="lblLandClassification" runat="server" Width="110" Text='<%#Eval("Description") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="110px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Land Type" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                                    <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="120px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Khatha No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="100px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Aadhar No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="100px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Father/Husband Name" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Phone No" ItemStyle-Width="90">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPhoneNo" runat="server" Width="90" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="90px"></ItemStyle>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Owner Extent in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="120px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Area under requisition(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="North" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="East" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="West" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="South" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                                </ItemTemplate>

                                                <ItemStyle Width="150px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="No.of Trees" ItemStyle-Width="90">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblType" runat="server" Width="90" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="90px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="No.of Structures" ItemStyle-Width="118">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCount" runat="server" Width="118" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                                </ItemTemplate>

                                                <ItemStyle Width="118px"></ItemStyle>
                                            </asp:TemplateField>


                                        <%--    <asp:TemplateField>

                                                <ItemTemplate>
                                                    <asp:Button ID="btnEdit" runat="server" class="btn btn-primary" OnClientClick="return CheckValueEdit(event)"
                                                        Text="Edit" OnClick="btnEdit_Click"></asp:Button>
                                                </ItemTemplate>

                                            </asp:TemplateField>--%>
                                        </Columns>
                                    </asp:GridView>


                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-4">
                                    <label>Department letter No <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtDepartmentletterNo" placeholder="" runat="server"></asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtDate" runat="server"
                                        AutoComplete="off" onkeypress="return false;"> </asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Estimated Project cost(in Rs.) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtEstimatedcostofProject" placeholder="Ex: 0.00" onblur="return CheckZeroSeries();" Style="margin-bottom: 10px" runat="server" CssClass="decimal form-control" onkeypress="javascript:return isNumber(event)"></asp:TextBox>
                                </div>

                            </div>


                            <div class="row">
                                <div class="col-sm-7">
                                    <label>Area of Agriculture Land(Extent in acres) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtAGLandArea" runat="server" ReadOnly="true" MaxLength="5" CssClass="form-control"> </asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                        TargetControlID="txtAGLandArea" ValidChars="0123456789.">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                <div class="col-sm-5">
                                    <label>Reason for inclusion of agriculture & irrigated multi cropped land  <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtAGReason" TextMode="MultiLine" MaxLength="50" Rows="1" runat="server" CssClass="form-control" Style="margin-bottom: 0px"> </asp:TextBox>
                                </div>

                            </div>




                            <div class="row">
                                <div class="col-sm-7">
                                    <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flFiledMap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>

                                </div>
                                <div class="col-sm-5">
                                    <label>Detailed Project Report (DPR)(.pdf only) <span style="color: red">*</span>:</label><br />
                                    <asp:FileUpload ID="flProjectReport" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>

                                </div>

                            </div>





                            <div class="row">
                                <div class="float-end mb-p">

                                    <asp:Button ID="btnDraftSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnDraftSave_Click"   />
                                    <asp:Button ID="btnAGSave" runat="server" CssClass="btn btn-primary" Text="Submit" OnClientClick="return ValidateAGData(event);" OnClick="btnAGSave_Click" />


                                </div>
                            </div>

                        </div>

                        <div id="divNonAG" runat="server">


                            <h6>Non Agriculture : </h6>

                            <div class="row">


                                <div class="outer-wrapper mr-bottom">



                                    <asp:GridView ID="gvNonAGRData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                        Width="100%" EmptyDataText="No Records Found" OnRowDataBound="gvNonAGRData_RowDataBound">

                                        <Columns>

                                            <asp:TemplateField>
                                                <HeaderTemplate>


                                                    <tr>

                                                        <th rowspan="2">S.No.</th>
                                                        <%--<th rowspan="2">District <span style="color: red">*</span></th>--%>
                                                        <th rowspan="2">Mandal / Municipality / Municipal Corporation <span style="color: red">*</span></th>
                                                        <th rowspan="2">Village <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Survey No <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Total Extent in Acres <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division Extent(acres) <span style="color: red">*</span></th>
                                                        <th rowspan="2">Classification of Land <span style="color: red">*</span></th>
                                                        <th rowspan="2">TP No <span style="color: red">*</span></th>
                                                        <th rowspan="2">House No / Plot No <span style="color: red">*</span></th>
                                                        <th rowspan="2">Aadhar No </th>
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


                                                    <td style="text-align: center;">
                                                        <span>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </td>
                                                    <%-- <td>
                                                    <asp:DropDownList ID="ddlDistrictGrd" runat="server" Width="120" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrictGrd_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>--%>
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
                                                        <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Width="110" MaxLength="7" Style="text-align: right"
                                                            runat="server" Text='<%# Eval("RSR_TotalExtent")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                            TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>


                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="110" runat="server" Text='<%# Eval("RSR_SubDivision")%>'></asp:TextBox>

                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" Style="text-align: right" runat="server" Text='<%# Eval("RSR_SubDivisionExtent")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                            TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>



                                                    <td>
                                                        <asp:Label ID="lblLandClassificationID" CssClass="form-control" Width="150" Visible="false" runat="server" Text='<%# Eval("LandClassificationID")%>'></asp:Label>

                                                        <asp:DropDownList ID="ddlLandClassification" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>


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
                                                        <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" MaxLength="7" Width="120" Style="text-align: right" runat="server" Text='<%# Eval("PattadharExtent")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                            TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>



                                                    <td>

                                                        <asp:Label ID="lblExtentSelection" Width="70" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                                        <asp:RadioButton ID="rbtnFull" runat="server" Width="70" GroupName="A" Text="&nbsp;Full" AutoPostBack="true" OnCheckedChanged="rbtnFull_CheckedChanged" /><br />
                                                        <asp:RadioButton ID="rbtnPart" runat="server" Width="70" GroupName="A" Text="&nbsp;Part" AutoPostBack="true" OnCheckedChanged="rbtnPart_CheckedChanged" />



                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtAreaunderRequisition" autocomplete="off" CssClass="form-control" Width="150" runat="server"
                                                            Style="text-align: right" onblur="CheckValue(this)" Text='<%# Eval("AreaUnderRequisition")%>'></asp:TextBox>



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


                                                        <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="150" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                            TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>


                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtCount" runat="server" autocomplete="off" CssClass="form-control" MaxLength="4" Width="150" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                            TargetControlID="txtCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td class="tdchkNonAG">


                                                        <asp:UpdatePanel ID="upAdd" runat="server">
                                                            <ContentTemplate>


                                                                <asp:Button ID="btnNonAGAddBody" runat="server" Text="Add Row" OnClick="btnNonAGAddBody_Click" class="btn btn-primary" />
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="btnNonAGAddBody" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>

                                                    </td>

                                                </ItemTemplate>



                                            </asp:TemplateField>


                                        </Columns>
                                    </asp:GridView>


                                </div>
                                <br />
                                <div class="outer-wrapper">




                                    <asp:GridView ID="gvNonAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                        Width="100%" OnRowDataBound="gvNonAGFinal_RowDataBound" OnPreRender="gvNonAGFinal_PreRender">

                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--<asp:TemplateField HeaderText="District" ItemStyle-Width="200">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDistID" runat="server" Visible="false" Width="200" Text='<%#Eval("DistID") %>'></asp:Label>
                                                <asp:Label ID="lblDistName" runat="server" Width="200" Text='<%#Eval("DistName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="140">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="140" Text='<%#Eval("MandalID") %>'></asp:Label>
                                                    <asp:Label ID="lblMandalName" runat="server" Width="140" Text='<%#Eval("MandalName") %>'></asp:Label>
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
                                                    <asp:Label ID="lblLandClassificationID" runat="server" Width="120" Visible="false" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                    <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>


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

                                            <asp:TemplateField HeaderText="Structures Count" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCount" runat="server" Width="90" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField>

                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="NonAGDeleteDetails" class="btn btn-danger"
                                                        Text="Delete"></asp:LinkButton>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>


                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4">
                                    <label>Department letter No <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtNonAGLetterNo" placeholder="" runat="server"></asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtNonAGDate" runat="server"
                                        AutoComplete="off" onkeypress="return false;"> </asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Estimated Project cost(in Rs.) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtNonAGProjectCost" placeholder="Ex: 0.00" onblur="return CheckZeroSeries();" Style="margin-bottom: 10px" runat="server" CssClass="decimal form-control" onkeypress="javascript:return isNumber(event)"></asp:TextBox>
                                </div>

                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <label>Area of Non-Agriculture Land(Extent in/Sq. Yards) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtNonAGLandArea" MaxLength="5" runat="server" CssClass="form-control" ReadOnly="true"> </asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" Enabled="True"
                                        TargetControlID="txtNonAGLandArea" ValidChars="0123456789.">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                <div class="col-sm-7">
                                    <label>Reasons for the inclusion of religious building,graveyard or tomb ect. for acquisition if any <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtNonAGReason" TextMode="MultiLine" MaxLength="50" Rows="1" runat="server" CssClass="form-control"> </asp:TextBox>
                                </div>

                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <label>Detailed Project Report (DRP)(.pdf only) <span style="color: red">*</span>:</label><br />
                                    <asp:FileUpload ID="flNonAGProjectReport" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>



                                </div>
                                <div class="col-sm-7">
                                    <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flNonAGFiledMap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>

                                </div>


                            </div>




                            <div class="row">
                                <div class="float-end">



                                    <asp:Button ID="btnNonAGSave" runat="server" CssClass="btn btn-primary" Text="Save"
                                        OnClientClick="return ValidateNonAGData(event);" OnClick="btnNonAGSave_Click" />



                                </div>
                            </div>



                        </div>



                    </div>


                </div>
                <div class="tab-pane" id="divDD" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;">
                   
                    <br />
                    <h6 class="formmainheading">Enter Details for Draft Decleration </h6>
                    <div class="row">
                        <div class="col-md-4">

                            <label>&nbsp;&nbsp;&nbsp;&nbsp; </label>
                            <br />
                            <%--<asp:RadioButtonList ID="rbtnlstAGNonAG" CssClass="form-control" runat="server" RepeatDirection="Horizontal" >
                            <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                            <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                        </asp:RadioButtonList>--%>
                            <asp:RadioButtonList ID="rbtnlstAGNonAGDD" CssClass="form-control" runat="server" Enabled="false" RepeatDirection="Horizontal" AutoPostBack="true"
                                OnSelectedIndexChanged="rbtnlstAGNonAGDD_SelectedIndexChanged">
                                <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:Label ID="lblAutoIDDD" runat="server" Visible="false"></asp:Label>
                            <asp:Label ID="lblApp1_LAO_IDDD" runat="server" Visible="false"></asp:Label>
                            <asp:Label ID="lblChildAutoIDEditDD" runat="server" Visible="false"></asp:Label>

                            <asp:Label ID="lblApp1_Agri_Child_LAO_IDEditDD" runat="server" Visible="false"></asp:Label>
                        </div>
                        <div class="col-sm-4">
                            <label>Name of the Project <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlProjectNameDD" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectNameDD_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-4">
                            <label>District <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlDistrictDD" runat="server" CssClass="form-control" AutoPostBack="true" 
                                OnSelectedIndexChanged="ddlDistrictDD_SelectedIndexChanged">
                            </asp:DropDownList>
                        </div>


                    </div>

                    <div id="divdetailsDD" runat="server">

                        <div id="divAGDD" runat="server">

                            <div class="row">


                                <div class="outer-wrapper" id="divAGDataDD">

                                    <asp:GridView ID="gvAGDataDD" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                        Width="100%" EmptyDataText="No Records Found" ShowFooter="true" OnRowDataBound="gvAGDataDD_RowDataBound">

                                        <Columns>
                                            <asp:TemplateField>

                                                <HeaderTemplate>
                                                    <tr>

                                                        <th rowspan="2">S.No.</th>
                                                        <%--<th rowspan="2">District <span style="color: red">*</span></th>--%>
                                                        <th rowspan="2">Mandal / Municipality / Municipal Corporation <span style="color: red">*</span></th>
                                                        <th rowspan="2">Village <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Survey No <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Total Extent in Acres <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division <span style="color: red">*</span></th>
                                                        <th rowspan="2">RSR Sub Division Extent(acres) <span style="color: red">*</span></th>
                                                        <th rowspan="2">Classification of Land <span style="color: red">*</span></th>
                                                        <th rowspan="2">Land type <span style="color: red">*</span></th>
                                                        <th rowspan="2">Khata No </th>
                                                        <th rowspan="2">Aadhaar No </th>
                                                        <th rowspan="2">Name of the Land Owner <span style="color: red">*</span></th>
                                                        <th rowspan="2">Father/Husband Name <span style="color: red">*</span></th>
                                                        <th rowspan="2">Phone No </th>
                                                        <th rowspan="2">Owner Extent in Acres <span style="color: red">*</span></th>
                                                        <th rowspan="2">Extent Selection <span style="color: red">*</span></th>
                                                        <th rowspan="2">Area under requisition(in Acres) <span style="color: red">*</span></th>
                                                        <th colspan="4">Boundaries of the area to be acquired <span style="color: red">*</span></th>
                                                        <th colspan="2">Details of Structures(Tanks,Tree,Wells,Buildings ect.) </th>
                                                        <th rowspan="2"></th>
                                                    </tr>
                                                    <tr>
                                                        <th>North</th>
                                                        <th>East</th>
                                                        <th>West</th>
                                                        <th>South</th>
                                                        <th>No. of Trees</th>
                                                        <th>No. of Structures</th>
                                                        <%--<th>Type & Sub Type</th>
                                                <th>Count</th>--%>
                                                    </tr>
                                                </HeaderTemplate>

                                                <ItemTemplate>
                                                </ItemTemplate>

                                                <FooterTemplate>


                                                    <td>1</td>
                                                    <%--<td>
                                                    <asp:DropDownList ID="ddlDistrictF" runat="server" Width="120" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrictF_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </td>--%>



                                                    <td>

                                                        <%--  <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                        <ContentTemplate>--%>

                                                        <asp:DropDownList ID="ddlMandalFDD" CssClass="form-control" Width="150" runat="server"
                                                            AutoPostBack="true" OnSelectedIndexChanged="ddlMandalFDD_SelectedIndexChanged">
                                                        </asp:DropDownList>
                                                        <%--  </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlDistrictF" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>

                                                    </td>
                                                    <td>

                                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                            <ContentTemplate>

                                                                <asp:DropDownList ID="ddlVillageFDD" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:AsyncPostBackTrigger ControlID="ddlMandalFDD" EventName="SelectedIndexChanged" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>




                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtRSRSurveyNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox></td>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox></td>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="120" MaxLength="50" runat="server"></asp:TextBox></td>
                                                    <td>
                                                        <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                            TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>




                                                        <asp:DropDownList ID="ddlLandClassificationF" CssClass="form-control" Width="120" runat="server">
                                                        </asp:DropDownList>
                                                    </td>

                                                    <td>
                                                        <asp:DropDownList ID="ddlLandTypeF" CssClass="form-control" Width="120" runat="server">
                                                        </asp:DropDownList>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtKhathaNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                                            TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtAadharNo" autocomplete="off" CssClass="form-control" Width="140" MaxLength="12" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender91" runat="server" Enabled="True"
                                                            TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtPattadharName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                            TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtFatherName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                                            TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtPhoneNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="10" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                            TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" 
                                                            onblur="return CheckFooterValueDD1(event);"  MaxLength="7" Width="120" runat="server"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                            TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>

                                                    <td style="min-width:116px;">
                                                        <asp:RadioButton ID="rbtnFullF" runat="server"  onchange="return AssignValueDD();" GroupName="AF" Text="&nbsp;Full" />
                                                        <asp:RadioButton ID="rbtnPartF" runat="server"  onchange="return AssignValueDD();" GroupName="AF" Text="&nbsp;Part" />


                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtAreaunderRequisition" autocomplete="off" onblur="return CheckFooterValueDD(event);" CssClass="form-control" MaxLength="10" Width="120" runat="server"></asp:TextBox>

                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                            TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtNorth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtEast" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>
                                                        <asp:TextBox ID="txtWest" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>

                                                    <td>
                                                        <asp:TextBox ID="txtSouth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                                    </td>
                                                    <td>


                                                        <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                            TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>

                                                    </td>


                                                    <td>
                                                        <asp:TextBox ID="txtCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200"></asp:TextBox>
                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender16" runat="server" Enabled="True"
                                                            TargetControlID="txtCount" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </td>
                                                    <td>

                                                        <asp:LinkButton ID="btnAddFDD" runat="server" Width="90" Text="Add Row" class="btn btn-primary" OnClientClick="return ValidateAGGridDataDD(event);" OnClick="btnAddFDD_Click" />

                                                    </td>
                                                </FooterTemplate>

                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>
                                </div>
                                <div class="outer-wrapper">




                                    <asp:GridView ID="gvAGFinalDD" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false"
                                        CssClass="table table-bordered table-hover"
                                        Width="100%"  OnRowDataBound="gvAGFinalDD_RowDataBound" 
                                        OnPreRender="gvAGFinalDD_PreRender">

                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--<asp:TemplateField HeaderText="District" ItemStyle-Width="200">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDistID" runat="server" Visible="false" Width="200" Text='<%#Eval("DistID") %>'></asp:Label>
                                                <asp:Label ID="lblDistName" runat="server" Width="200" Text='<%#Eval("DistName") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="200">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="200" Text='<%#Eval("MandalID") %>'></asp:Label>
                                                    <asp:Label ID="lblMandalName" runat="server" Width="200" Text='<%#Eval("MandalName") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Village" ItemStyle-Width="200">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="200" Text='<%#Eval("VillageID") %>'></asp:Label>
                                                    <asp:Label ID="lblVillageName" runat="server" Width="200" Text='<%#Eval("VillageName") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Survey No" ItemStyle-Width="110">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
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
                                            <asp:TemplateField HeaderText="Classification<br> of Land" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                    <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Land Type" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                                    <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Khatha No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="100">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Name of the<br> Land Owner" ItemStyle-Width="150">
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
                                            <asp:TemplateField HeaderText="Owner Extent in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Area under requisition(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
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
                                            <asp:TemplateField HeaderText="No.of Trees" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblType" runat="server" Width="90px" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="No.of Structures" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="118px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblCount" runat="server" Width="118px" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField>

                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="DeleteDetailsDD" class="btn btn-danger"
                                                        Text="Delete"></asp:LinkButton>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>

                                    


                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-4">
                                    <label>Department letter No <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtDepartmentletterNoDD" placeholder="" runat="server"></asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox CssClass="form-control" ID="txtDateDD" runat="server"
                                        AutoComplete="off" onkeypress="return false;"> </asp:TextBox>
                                </div>
                                <div class="col-sm-4">
                                    <label>Estimated Project cost(in Rs.) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtEstimatedcostofProjectDD" placeholder="Ex: 0.00" onblur="return CheckZeroSeries();" Style="margin-bottom: 10px" runat="server" CssClass="decimal form-control" onkeypress="javascript:return isNumber(event)"></asp:TextBox>
                                </div>

                            </div>


                            <div class="row">
                                <div class="col-sm-7">
                                    <label>Area of Agriculture Land(Extent in acres) <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtAGLandAreaDD" runat="server" ReadOnly="true" MaxLength="5" CssClass="form-control"> </asp:TextBox>
                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                        TargetControlID="txtAGLandAreaDD" ValidChars="0123456789.">
                                    </ajax:FilteredTextBoxExtender>
                                </div>
                                <div class="col-sm-5">
                                    <label>Reason for inclusion of agriculture & irrigated multi cropped land  <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtAGReasonDD" TextMode="MultiLine" MaxLength="50" Rows="1" runat="server" CssClass="form-control" Style="margin-bottom: 0px"> </asp:TextBox>
                                </div>

                            </div>




                            <div class="row">
                                <div class="col-sm-7">
                                    <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="flFiledMapDD" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>

                                </div>
                                <div class="col-sm-5">
                                    <label>Detailed Project Report (DPR)(.pdf only) <span style="color: red">*</span>:</label><br />
                                    <asp:FileUpload ID="flProjectReportDD" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>

                                </div>

                            </div>
                            <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Date </strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>
                            <div class="col-sm-6">
                                 <asp:TextBox ID="txtform6date" runat="server"  Style="margin: 0px;"
                                        CssClass="form-control" AutoComplete="off" onkeypress="return false;"></asp:TextBox>
                            </div>
                        </div>
                            <br />
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Summary of the Social Impact Assessment report</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>
                            <div class="col-sm-6">
                                <asp:TextBox ID="txtSummary" runat="server" CssClass="form-control"
                                    Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Total number of families are likely to be displaced due to land acquisition</strong><span style="color: red">* </span>:</label>
                            </div>
                            <div class="col-sm-6">
                                <asp:TextBox ID="txtTotalFamilies" runat="server" CssClass="form-control" MaxLength="4"
                                    Autocomplete="off" onkeypress="javascript:return OnlyNumber(event)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Reasons for necessitating displacement</strong>
                                    <span style="color: red">* </span>:
                                </label>
                            </div>

                            <div class="col-sm-6">
                                <asp:TextBox ID="txtReasons" runat="server" CssClass="form-control" MaxLength="500"
                                    Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Under Section-43(1) of the Act, the Joint Collector is appointed as Administrator vide Notification issued
                                        in G.O.Ms.No. </strong>
                                    <span style="color: red">* </span>:
                                </label>
                            </div>
                            <div class="col-sm-2">
                                <asp:TextBox ID="txtSectionsAct" runat="server" CssClass="form-control"
                                    Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                            <div class="col-sm-1">
                                <span class="input-group-text" style="display:inline-block">
                                <label><strong >Date</strong><span style="color: red">* </span>:</label>
                                    </span>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtDate2" runat="server" CssClass="form-control"
                                    onkeypress="return false;" autocomplete="off"></asp:TextBox>
                                <%-- <ajax:CalendarExtender ID="CalendarExtender5" runat="server" Format="dd/MM/yyyy"
                                    OnClientDateSelectionChanged="CheckDate2"
                                    TargetControlID="txtDate2">
                                </ajax:CalendarExtender>--%>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Is lands be acquired under the provisions of Section 40 of the Act</strong>
                                    <span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-6">
                                <%-- <div class="apply">--%>
                                <asp:RadioButtonList ID="radioLand" runat="server"
                                    RepeatDirection="Horizontal" CssClass="form-control" >
                                    <asp:ListItem Value="1" style="margin-right: 25px;">Yes</asp:ListItem>
                                    <asp:ListItem Value="2" style="margin-right: 25px;">No</asp:ListItem>
                                </asp:RadioButtonList>
                                <%--</div>--%>
                            </div>
                        </div>
                        <asp:Panel ID="pnlsub" runat="server" style="display:none" >
                           <div class="row">
                               <div class="col-sm-6">
                            <strong>
                                <label id="lblSection" >
                                    <asp:CheckBox ID="checkOne" runat="server" Style="font-size: 15px;" />
                                    Under Sub section (4) of Section 40 of the said Act, the District Collector -----<asp:Label ID="lblDistrict" runat="server"></asp:Label> Andhra Pradesh State hereby directs that the Social Impact Assessment Study under section 4 of the Act shall be exempted <span style="color: red">* </span>:</label>
                            </strong>

                        </div>

                              <div id="divSub" class="col-sm-6" >
                            <asp:TextBox ID="txtSub" runat="server" CssClass="form-control" Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>

                        </div>
                                      
                                 </div>
                       </asp:Panel>   
 
                                                        
                            <div class="row" style="margin-top: 10px">
                                <div class="col-md-4">
                                    <div class="form-group viewbtn">
                                        <label class="formlabel">LAO Inspection Report<span style="color: red">*</span>:</label>
                                        <asp:HyperLink ID="hyLAO_Inspection" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                        <asp:FileUpload ID="file_LAO_Inspection" runat="server" CssClass="form-control" />

                                    </div>

                                </div>
                                <div class="col-md-4">
                                    <div class="form-group viewbtn">
                                        <label class="formlabel">Field Verification Report<span style="color: red">*</span>:</label>
                                        <asp:HyperLink ID="hyField_Verification" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                        <asp:FileUpload ID="file_Field_Verification" runat="server" CssClass="form-control" />
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group viewbtn">
                                        <label class="formlabel">Surveyors Field Verification Report<span style="color: red">*</span>:</label>
                                        <asp:HyperLink ID="hySurveyors_Field_Verification" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                        <asp:FileUpload ID="file_Surveyors_Field_Verification" runat="server" CssClass="form-control" />
                                    </div>
                                </div>
                            </div>
                                           
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group viewbtn">
                                        <label class="formlabel">Combined Sketch<span style="color: red">*</span>:</label>
                                        <asp:HyperLink ID="hyCombined_Sketch" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                        <asp:FileUpload ID="file_Combined_Sketch" runat="server" CssClass="form-control" />
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group viewbtn">
                                        <label class="formlabel">RSR/FLR<span style="color: red">*</span>:</label>
                                        <asp:HyperLink ID="hyRSRFLR" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                        <asp:FileUpload ID="file_RSRFLR" runat="server" CssClass="form-control" />
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group viewbtn">
                                            <label class="formlabel">Any Other Documents</label>
                                            <asp:HyperLink ID="hyother" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" Autocomplete="off">View / Download</asp:HyperLink>
                                            <asp:TextBox ID="txtothersupload" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label class="formlabel" style="visibility: hidden;">If Others</label>

                                            <asp:FileUpload ID="file_Others" runat="server" CssClass="form-control" />
                                        </div>
                                    </div>
                                </div>

                            </div>
                             <asp:Panel ID="pnlform" runat="server" CssClass="">



                    <div class="row" style="margin: 0px;">

                        <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; color: #fff;font-size:16px; border-radius: 20px;">Publication of Preliminary Notification is published in the following manner (U/s 11 of the RFCT in LAR&R ACT, 2013) </h5>

                    </div>
                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-2">
                            <label><b>(a) Official Gazette</b> <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-3">
                  
                        </div>
                    </div>
                    <div class="row" style="margin-top: 10px">
                        <div class="col-sm-3">
                            <label>Gazette No<span style="color: red">*</span>:</label>
                          
                            <asp:TextBox ID="txtGazetteNo" runat="server" CssClass="form-control" onkeypress="validateGazette()" onkeyup="return AllowSlashes(this.id)" MaxLength="20"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate2" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                            <asp:HiddenField ID="hdnDate2" runat="server" />
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof<span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof1" CssClass="form-control" runat="server"></asp:FileUpload>
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof1" runat="server" />
                            <asp:HyperLink ID="h1fileProof1view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>

                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-9">
                            <label><b>(b) News Paper</b> (in two daily newspapers being circulated in the locality, of such area of which one shall be in the regional language)  <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-3">
                         
                        </div>
                    </div>

                    <div class="row" style="margin-top: 10px">
                        <%--   <div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <%--onkeypress="return Valtxtfirstchar_alphanumericdot(event,this);"   onkeypress="validateAlphabets()"  --%>
                            <label>Name of the News Paper-1:<span style="color: red">*</span>:</label>
                          <%--  <asp:TextBox ID="txtnameofnewpapper1" runat="server" MaxLength="75" CssClass="form-control" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>--%>
                            <asp:DropDownList ID="ddlNewsPaper1" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication:<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate3" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof :<span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof2" CssClass="form-control" runat="server"></asp:FileUpload>
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof2" runat="server" />
                            <asp:HyperLink ID="h1fileProof2view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>
                    <div class="row">
                        <%--   <div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <label>Name of the News Paper-2:<span style="color: red">*</span>:</label>
                           <%-- <asp:TextBox ID="txtnameofnewpapper2" runat="server" MaxLength="75" CssClass="form-control" onkeyup="return AllowSpace(this.id)" onkeypress="validateAlphabets()"></asp:TextBox>--%>
                            <asp:DropDownList ID="ddlNewsPaper2" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication:<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate4" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof :<span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof3" CssClass="form-control" runat="server"></asp:FileUpload>
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof3" runat="server" />
                            <asp:HyperLink ID="h1fileProof3view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>

                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-10">
                            <label><b>(c) Locality Publication</b> (in the local language in the Panchayat, Municipality or Municipal Corporation, as the case may be, and in the offices of the District Collector, the Sub-Divisional Magistrate and the Tehsil )   <span style="color: red">*</span>:</label>
                        </div>
                        <%--<div class="col-sm-2">
                            <asp:RadioButtonList ID="rdLocality" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>--%>
                    </div>
                    <div class="row" style="margin-top: 10px">
                        <%--<div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <label>Locality <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlLocality" runat="server" CssClass="form-control">
                                <%-- <asp:ListItem Value="0">Select</asp:ListItem>
                                <asp:ListItem Value="1">Panchayat</asp:ListItem>
                                <asp:ListItem Value="2">Municipality</asp:ListItem>
                                <asp:ListItem Value="3">Municipal Corporation</asp:ListItem>
                                <asp:ListItem Value="4">Office of the District Collector</asp:ListItem>
                                <asp:ListItem Value="5">Office of the Sub-Divisional Magistrate and the Tehsil</asp:ListItem>--%>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication:<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate5" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof :<span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof4" CssClass="form-control" runat="server"></asp:FileUpload>
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof4" runat="server" />
                            <asp:HyperLink ID="h1fileProof4view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>

                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-5">
                            <label><b>(d) Website</b> (uploaded on the website of the appropriate Government) <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-2">
                            <asp:RadioButtonList ID="rdWebsite" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>
                    </div>
                    <div class="row" style="margin-top: 10px">
                        <div class="col-sm-3">
                            <%--Valtxtfirstchar_alphanumericspecial onkeypress="return Valtxtfirstchar_alphanumericots(event,this);"--%>
                            <label>Name of the Web site <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" MaxLength="75" onkeyup="return AllowSpace(this.id)" AutoComplete="off" onkeypress="validateAlphabets()" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate6" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof5" runat="server" CssClass="form-control" />
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof5" runat="server" />
                            <asp:HyperLink ID="h1fileProof5view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>

                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-6">
                            <label><b>(e) Affected Areas</b> (in the affected areas, in such manner as may be prescribed) <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-3">
                            <asp:RadioButtonList ID="rdAffectedarea" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>
                    </div>
                    <div class="row" style="margin-top: 10px">
                        <div class="col-sm-3">
                            <label>Published Manner <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubManner" runat="server" CssClass="form-control" onkeyup="return AllowSpace(this.id)" MaxLength="75" onkeypress="validateAlphabets()" AutoComplete="off" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate7" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof6" runat="server" CssClass="form-control" />
                        </div>
                        <div class="col-sm-3">
                            <asp:HiddenField ID="txtfileProof6" runat="server" />
                            <asp:HyperLink ID="h1fileProof6view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>
             

                </asp:Panel>         
                                   
                                                 
                                    
                                                 
                                                       
                                                 
                                                  



                            <div class="row">
                                <div class="float-end mb-p">

                                     <asp:Button ID="btnDDDraftSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClick="btnDDDraftSave_Click"   />


                                    <asp:Button ID="btnAGSaveDD" runat="server" CssClass="btn btn-primary" Text="Submit DD"
                                        
                                         OnClientClick="return ValidateAGDataDD(event);" OnClick="btnAGSaveDD_Click" />


                                </div>
                            </div>

                        </div>

                        



                    </div>



                </div>
                <div class="tab-pane" id="divAward" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;">

                    <h4>Award</h4>






                    <div class="row">
                        <div>

                            <span style="float: right;">
                                <asp:Button ID="btnSubmitAW" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit" />

                            </span>


                        </div>

                    </div>
                </div>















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
            var gridView = document.getElementById('<%= gvAGData.ClientID %>'); //gvDocs
            //var rows = gridView.getElementsByTagName("tr");
            if (gridView != null) {

                for (var i = 0; i < gridView.rows.length - 1; i++) {

                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent_' + i).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + i).value;
                    if (txtPattadharExtent != "" && enteredValue != "" && txtAreaunderRequisition == enteredValue) {
                        if (parseFloat(txtPattadharExtent) <= parseFloat(enteredValue)) {
                            Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                            document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + i).value = "";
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
           

            $('#ContentPlaceHolder1_gvAGData .tdbd').click(function () {
                debugger;
                //alert('Hi');
                var gvAGData = $("#ContentPlaceHolder1_gvAGData .tdbd").length;
                var row_index = $(this).parent().index();
                var col_index = $(this).index();
                //alert(gvAGData);

                var index = parseInt(row_index) - 3;// - 1;

                if (gvAGData > 0) {
                    //txtPattadharExtent
                    var rbtnFull = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFull_' + index);
                    var rbtnPart = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPart_' + index);

                    //var txtRSRSubDivExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + index).value;
                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent_' + index).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value;
                    //var hdnAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index);
                    var txt = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index);
                    txt.readOnly = false;
                    if (rbtnFull.checked) {

                        document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index).value = txtPattadharExtent;
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = txtPattadharExtent;
                        //hdnAreaunderRequisition.value = txtPattadharExtent;
                        txt.readOnly = true;
                    }
                    else if (rbtnPart.checked) {
                        document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index).value = "";
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = "";

                        //document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).innerHTML = "";

                        //hdnAreaunderRequisition.value = txtAreaunderRequisition;
                    }

                }
            });
        });

        function AssignValue() {
            //alert("Hi");
            debugger;

            //var index = parseInt(row_index) + 3 ;// - 1;
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            // var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').value;
            var txt = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition');
            txt.readOnly = false;
            if (rbtnFullF.checked) {
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = txtPattadharExtent;
                txt.readOnly = true;
            }
            else {
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = "";
            }
        }

        function CheckFooterValue(e) {

            debugger;

            //var index = parseInt(row_index) + 3 ;// - 1;
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            // var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value;

            if (rbtnFullF.checked == false && txtPattadharExtent != "" && txtAreaunderRequisition != "") {
                if (parseFloat(txtPattadharExtent) <= parseFloat(txtAreaunderRequisition)) {
                    Message('Error', 'Area under requisition(in Acres) is less than or equal to Owner Extent in Acres', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = "";
                    txtAreaunderRequisition.focus();
                    e.preventDefault();
                    return false;
                }

            }

            

        }

        function CheckFooterValue1(e) {

            debugger;

           
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            var rbtnPartF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPartF');
            
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value;
            if(txtPattadharExtent!="")
            {
                rbtnFullF.checked = false;
                rbtnPartF.checked = false
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value="";
            }
            
                    

        }



        


    </script>

    <script>

        function CheckValueDD(e) {
            debugger;
            var row = e.parentNode.parentNode;
            //var premiumMonthly = row.cells[15].innerHTML;
            //var xx = row.find("td:eq(15)");
            var enteredValue = e.value;

            //var controls = row.getElementsByTagName("*");
            var gridView = document.getElementById('<%= gvAGDataDD.ClientID %>'); //gvDocs
            //var rows = gridView.getElementsByTagName("tr");
            if (gridView != null) {

                for (var i = 0; i < gridView.rows.length - 1; i++) {

                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent_' + i).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + i).value;
                    if (txtPattadharExtent != "" && enteredValue != "" && txtAreaunderRequisition == enteredValue) {
                        if (parseFloat(txtPattadharExtent) <= parseFloat(enteredValue)) {
                            Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                            document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + i).value = "";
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
              

            $('#ContentPlaceHolder1_gvAGDataDD .tdbd').click(function () {
                debugger;
                //alert('Hi');
                var gvAGData = $("#ContentPlaceHolder1_gvAGDataDD .tdbd").length;
                var row_index = $(this).parent().index();
                var col_index = $(this).index();
                //alert(gvAGData);

                var index = parseInt(row_index) - 3;// - 1;

                if (gvAGData > 0) {
                    //txtPattadharExtent
                    var rbtnFull = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnFull_' + index);
                    var rbtnPart = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnPart_' + index);

                    //var txtRSRSubDivExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + index).value;
                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent_' + index).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + index).value;
                    //var hdnAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index);
                    var txt = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + index);
                    txt.readOnly = false;
                    if (rbtnFull.checked) {

                        document.getElementById('ContentPlaceHolder1_gvAGDataDD_hdnAreaunderRequisition_' + index).value = txtPattadharExtent;
                        document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + index).value = txtPattadharExtent;
                        //hdnAreaunderRequisition.value = txtPattadharExtent;
                        txt.readOnly = true;
                    }
                    else if (rbtnPart.checked) {
                        document.getElementById('ContentPlaceHolder1_gvAGDataDD_hdnAreaunderRequisition_' + index).value = "";
                        document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition_' + index).value = "";

                        //document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).innerHTML = "";

                        //hdnAreaunderRequisition.value = txtAreaunderRequisition;
                    }

                }
            });
        });

        function AssignValueDD() {
            //alert("Hi");
            debugger;

            //var index = parseInt(row_index) + 3 ;// - 1;
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnFullF');
            // var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').value;

            if (rbtnFullF.checked) {
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value = txtPattadharExtent;

            }
            else {
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value = "";
            }
        }

        function CheckFooterValueDD(e) {

            debugger;

            //var index = parseInt(row_index) + 3 ;// - 1;
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnFullF');
            // var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value;

            if (rbtnFullF.checked == false && txtPattadharExtent != "" && txtAreaunderRequisition != "") {
                if (parseFloat(txtPattadharExtent) <= parseFloat(txtAreaunderRequisition)) {
                    Message('Error', 'Area under requisition(in Acres) is less than or equal to Owner Extent in Acres', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value = "";
                    txtAreaunderRequisition.focus();
                    e.preventDefault();
                    return false;
                }

            }

        }

        function CheckFooterValueDD1(e) {

            debugger;


            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnFullF');
            var rbtnPartF = document.getElementById('ContentPlaceHolder1_gvAGDataDD_rbtnPartF');

            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value;
            if (txtPattadharExtent != "") {
                rbtnFullF.checked = false;
                rbtnPartF.checked = false
                document.getElementById('ContentPlaceHolder1_gvAGDataDD_txtAreaunderRequisition').value = "";
            }



        }

    </script>


    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            // AG Jqeury Grid Start  //

            //$('.tbldatatable').dataTable({
            //    "oLanguage": {
            //        "sEmptyTable": "No Records Found"
            //    },
            //    bPaginate: true,

            //});
           

            $('.tblJdatatable').dataTable({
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

            // AG End //

         


        });





    </script>

    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtDate]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });
        $('[id*=txtform6date]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });
        $('[id*=txtDate2]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });
        
        $('[id*=txtNonAGDate]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });

        $('[id*=txtDateDD]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });
        var date = new Date();
        var currentDate = date.getDate();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "today",
            //maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            maxDate: 0

        });
        var date = new Date();
        var current = date.getDate();
        var currentDate = date.getDate();
        var Cmonth = date.getMonth();
        var Cdate = date.getDate();
        var Cyear = date.getFullYear();
        $('.dtpNews').datepicker({
            //changeMonth: true,
            //changeYear: true,
            //startdate: "today",
            //enddate: "currentDate",
            endDate: "today",
            //startDate: "currentDate",
            //minDate: 0,
            //minDate: date,
            //minDate: new Date(Cyear, Cmonth, Cdate), ////Past Dates Not Allowed Future Dates Allowed
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            maxDate: 0
            // maxDate: new Date(currentYear, currentMonth, currentDate)
        });
    </script>
    <script type="text/javascript">
     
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
        function OnlyNumber(e) {
            var regex = new RegExp("^[0-9]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        function allowAlphaNumericSpace(e) {

            ////((code>=32 && code<=32)||)
            var regex = /^[0-9a-zA-Z]+$/;
            //var regex = new RegExp("/^(?=\d)[a-zA-Z0-9-]+$/");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            else {
                //alert("Please Enter at least one Number");
                e.preventDefault();
                return false;
            }
        }
        function OnlyAlphNumaric(e) {
            var regex = new RegExp("/^(?=\d)[a-zA-Z0-9-]+$/");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {

                return true;
            }
            else {
                alert("Please Enter at least one Number");
                e.preventDefault();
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



    </script>


    <style>
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(1) th,
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(2) th,
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(3) th {
            font-weight: 100 !important;
            font-size: 12px !important;
        }

        #ContentPlaceHolder1_gvAGDataDD tbody tr:nth-child(1) th,
        #ContentPlaceHolder1_gvAGDataDD tbody tr:nth-child(2) th,
        #ContentPlaceHolder1_gvAGDataDD tbody tr:nth-child(3) th {
            font-weight: 100 !important;
            font-size: 12px !important;
        }
    </style>
</asp:Content>
