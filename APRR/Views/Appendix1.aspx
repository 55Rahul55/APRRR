<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="Appendix1.aspx.cs" Inherits="APRR.Views.Appendix1" %>--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="Appendix1.aspx.cs" Inherits="APRR.Views.Appendix1" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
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
        #ContentPlaceHolder1_gvAGFinal thead tr  th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
        }
         #ContentPlaceHolder1_gvAGFinal tbody tr  th {
            background: #2c587e !important;
            color: #fff;
            font-weight: normal;
            font-size:12px;
            border:0.2px solid #fff;
            text-align: center;
            vertical-align: middle;
        }
         /*#ContentPlaceHolder1_gvAGFinal tbody th {
            text-align: center !important;
            vertical-align: middle !important;
            background-color: #2c587e !important;
            color: white !important;
            font-weight: normal !important;
        }*/
          /*#ContentPlaceHolder1_gvAGFinal tbody tr  th {
            text-align: center !important;
            vertical-align: middle !important;
            background-color: #2c587e !important;
            color: white !important;
            font-weight: normal !important;
        }*/

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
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
    </style>
    <script>
        function CheckAdharNo(obj) {


        }

        function ValidateWebland(e) {
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation")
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
            }
            var ddlRSRSurveyNo = document.getElementById('<%= ddlRSRSurveyNo.ClientID %>').value;
            if (ddlRSRSurveyNo == "00" || ddlRSRSurveyNo == null) {
                alert("Please Select RSR Survey No")
                document.getElementById('<%= ddlRSRSurveyNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

        }
        function ValidateAGGridData(e) {

            debugger;
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            //var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').value;
            if (ddlMandal == "" || ddlMandal == null) {
                alert("Please Select Mandal / Municipality / Municipal Corporation ")
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').focus();
                e.preventDefault();
                return false;
            }
            //var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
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
            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').value != "" &&
            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').value.charAt(0)) == false) {
            //    alert('Classification of Land First Character Should not allow Special Characters');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').value == "") {
            //    alert('Please enter Khata no');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').focus();
            //    return false;
            //}
            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').value.charAt(0) == "0") {
            //    alert('Please enter valid Khata no');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').focus();
            //    return false;
            //}


            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').value == "") {
            //    alert('Please enter Aadhaar No');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').focus();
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
                var aadhaarresult = Aadharvalidate(txtAadharNumber);
                if (aadhaarresult == false) {
                    alert("Please enter valid Aadhaar No");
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

        function ClearData(e) {
            // alert('Hi');
            debugger;


            $("#ContentPlaceHolder1_gvAGData_txtRSRSurveyNo").val("");
            $("#ContentPlaceHolder1_gvAGData_txtRSRExtent").val("");
            $("#ContentPlaceHolder1_gvAGData_txtRSRSubDivision").val("");
            $("#ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent").val("");
            $("#ContentPlaceHolder1_gvAGData_txtLandClassification").val("");
            $("#ContentPlaceHolder1_gvAGData_txtKhathaNo").val("");
            $("#ContentPlaceHolder1_gvAGData_txtAadharNo").val("");
            $("#ContentPlaceHolder1_gvAGData_txtPattadharName").val("");
            $("#ContentPlaceHolder1_gvAGData_txtFatherName").val("");
            $("#ContentPlaceHolder1_gvAGData_txtPattadharExtent").val("");
            $("#ContentPlaceHolder1_gvAGData_txtExtentSelection").val("");
            $("#ContentPlaceHolder1_gvAGData_txtAreaunderRequisition").val("");
            $("#ContentPlaceHolder1_gvAGData_txtEast").val("");
            $("#ContentPlaceHolder1_gvAGData_txtWest").val("");
            $("#ContentPlaceHolder1_gvAGData_txtNorth").val("");
            $("#ContentPlaceHolder1_gvAGData_txtSouth").val("");
        }

        function ValidateAGData(e) {
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            <%--var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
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

            debugger;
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
            var txtCombinedFilepath = document.getElementById('<%= txtCombinedFilepath1.ClientID %>').value;
            //txtCombinedFilepath

            if ((flFiledMap == "" || flFiledMap == null || flFiledMap.files.length == 0) && (txtCombinedFilepath == "" || txtCombinedFilepath == null)) {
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
            if ((flProjectReport == "" || flProjectReport == null || flProjectReport.files.length == 0) && (txtDPRFilepath == "" || txtDPRFilepath == null)) {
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
            var flDigitalmap = document.getElementById('<%= flDigitalmap.ClientID %>');//.value;
            var txtDigitalmapFilepath = document.getElementById('<%= txtDigitalmapFilepath1.ClientID %>').value;
            if ((flDigitalmap == "" || flDigitalmap == null || flDigitalmap.files.length == 0) && (txtDigitalmapFilepath == "" || txtDigitalmapFilepath == null)) {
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
    </style>
    <script type="text/javascript">

        function SelectSingleRadiobutton(rdbtnid) {
            debugger;

            var rdBtn = document.getElementById(rdbtnid);
            var rdBtnList = document.getElementsByTagName("input");
            for (i = 0; i < rdBtnList.length; i++) {
                if (rdBtnList[i].type == "radio" && rdBtnList[i].id == rdBtn.id) {

                    //alert(rdBtnList[i].id);

                    //alert(rdBtnList[i].value);

                    //rdBtnList[i].checked = false;

                    var ch = rdBtnList[i].id;
                    var index = ch.slice(-1);

                    var rbtnFull = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFull_' + index);
                    var rbtnPart = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPart_' + index);


                    var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent_' + index).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value;

                    var txt = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index);
                    txt.readOnly = false;
                    if (rbtnFull.checked) {


                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = txtPattadharExtent;

                        txt.readOnly = true;
                    }
                    else if (rbtnPart.checked) {

                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = "";


                    }


                }
            }
        }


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

        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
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
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>

    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading">Appendix - IA ( Agriculture Lands ) </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>
                <%-- <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>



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
                    <div class="col-sm-4">
                        <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <%--<div class="col-sm-4">
                                <label>Revenue Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRevVillage" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>
                    <div class="col-sm-4">
                        <label>Village <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlVillage_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <%--<div class="col-sm-4">
                                <label>Habitation / Ward <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlHabitation" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="1">Test Habitaion</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>

                    <div class="col-sm-4">
                        <label>RSR Survey No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlRSRSurveyNo" runat="server" CssClass="form-control select2"
                            AutoPostBack="true" OnSelectedIndexChanged="ddlRSRSurveyNo_SelectedIndexChanged1">
                            <asp:ListItem>Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-4">

                        <%-- <asp:Button ID="btngetdetails" runat="server" Text="Get Data from WebLand" CssClass="btn btn-primary"
                            OnClientClick="return ValidateWebland(event);" OnClick="btngetdetails_Click" Style="margin-top: 20px" />--%>
                    </div>

                </div>

                <div id="divdetails" runat="server">

                    <div class="row">

                        <%--<div class="table-responsive" id="divGrievanceDe" runat="server" style="
                overflow: scroll; min-height: 400px; max-height: 650px; margin-top:5px;" onscroll="javascript:setScroll();">--%>
                        <div class="outer-wrapper" id="divAGData">

                            <asp:GridView ID="gvAGData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                Width="100%" EmptyDataText="No Records Found" ShowFooter="true" OnRowDataBound="gvAGData_RowDataBound">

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
                                                <th rowspan="2">Land type <span style="color: red">*</span></th>
                                                <th rowspan="2">Khata No </th>
                                                <th rowspan="2">Aadhaar No <%--<span style="color: red">*</span>--%></th>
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

                                            <td>
                                                <%--<asp:Label ID="lblSno" runat="server" Text='<%# Eval("SNo")%>'></asp:Label>--%>
                                                <span>
                                                    <%# Container.DataItemIndex+1 %>
                                                </span>

                                            </td>
                                            <td>


                                                <asp:DropDownList ID="ddlMandalGrd" CssClass="form-control" Width="180" Enabled="false" runat="server">
                                                </asp:DropDownList>

                                            </td>
                                            <td>



                                                <asp:DropDownList ID="ddlVillageGrd" CssClass="form-control" Width="120" Enabled="false" runat="server"></asp:DropDownList>


                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtRSRSurveyNo" autocomplete="off" CssClass="form-control" ReadOnly="true" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSR_SurveyNo")%>'></asp:TextBox>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Style="text-align: right" Width="120" ReadOnly="true" MaxLength="7" runat="server" Text='<%# Eval("RSR_TotalExtent")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                    TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>


                                            <td>
                                                <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="120" ReadOnly="true" runat="server" Text='<%# Eval("RSR_SubDivision")%>'></asp:TextBox>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" Style="text-align: right" ReadOnly="true" MaxLength="7" runat="server" Text='<%# Eval("RSR_SubDivisionExtent")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" Enabled="True"
                                                    TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>



                                            <td>

                                                <asp:Label ID="lblLandClassificationID" CssClass="form-control" Width="120" Visible="false" runat="server" Text='<%# Eval("LandClassificationID")%>'></asp:Label>

                                                <%--<asp:DropDownList ID="ddlLandClassification" CssClass="form-control" Enabled="false" Width="120" runat="server"></asp:DropDownList>--%>

                                                <asp:TextBox ID="ddlLandClassification" CssClass="form-control" ReadOnly="true" Width="120" runat="server"></asp:TextBox>


                                            </td>
                                            <td>

                                                <asp:Label ID="lblLandTypeID" CssClass="form-control" Width="120" Visible="false" runat="server" Text='<%# Eval("LandTypeID")%>'></asp:Label>

                                                <%--  <asp:DropDownList ID="ddlLandType" CssClass="form-control" Width="120" Enabled="false" runat="server"></asp:DropDownList>--%>

                                                <asp:TextBox ID="ddlLandType" CssClass="form-control" Width="120" ReadOnly="true" runat="server"></asp:TextBox>
                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtKhathaNo" CssClass="form-control" Width="120" MaxLength="15" ReadOnly="true" runat="server" Text='<%# Eval("KhataNo")%>'></asp:TextBox>

                                            </td>


                                            <td>
                                                <asp:TextBox ID="txtAadharNo" autocomplete="off" CssClass="form-control" Width="140" MaxLength="12" runat="server" onblur="return CheckAdharNo(this);" Text='<%# Eval("AadharNo")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                    TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtPattadharName" autocomplete="off" CssClass="form-control" Width="150" ReadOnly="true" MaxLength="50" runat="server" Text='<%# Eval("NameOfPattadhar")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                    TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtFatherName" autocomplete="off" CssClass="form-control" Width="150" MaxLength="50" ReadOnly="true" runat="server" Text='<%# Eval("Father_HusbandName")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                    TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtPhoneNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="10" runat="server" Text='<%# Eval("Mobile_Number")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                                    TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" Style="text-align: right" Width="120" ReadOnly="true" runat="server" Text='<%# Eval("PattadharExtent")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender14" runat="server" Enabled="True"
                                                    TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <%--<td class="tdbd">
                                                <asp:Label ID="lblExtentSelection" Width="150" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                                <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" /><br />
                                                <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" />
                                                <asp:HiddenField ID="hdnext" runat="server" Value='<%# Eval("PattadharExtent")%>' />
                                               

                                            </td>--%>

                                            <td>



                                                <asp:Label ID="lblExtentSelection" Width="150" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                                <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" AutoPostBack="true" OnCheckedChanged="rbtnFull_CheckedChanged" /><br />
                                                <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" AutoPostBack="true" OnCheckedChanged="rbtnPart_CheckedChanged" />



                                            </td>

                                            <%--OnClick="javascript:SelectSingleRadiobutton(this.id)"--%>


                                            <td>
                                                <%--<asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control clsarea" Width="150" runat="server" 
                                                    Text='<%# Eval("AreaUnderRequisition")%>'></asp:TextBox>--%>
                                                <%-- <asp:UpdatePanel ID="upFP" runat="server">
                                                    <ContentTemplate>--%>
                                                <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control tdArea" Width="150" runat="server" Style="text-align: right"
                                                    Text='<%# Eval("AreaUnderRequisition")%>' onblur="CheckValue(this)"></asp:TextBox>

                                                <%-- <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control" Width="150" runat="server" Style="text-align: right"
                                                    Text='<%# Eval("AreaUnderRequisition")%>' AutoPostBack="true" OnTextChanged="txtAreaunderRequisition_TextChanged" ></asp:TextBox>--%>

                                                <asp:HiddenField runat="server" ID="hdnAreaunderRequisition" Value='<%# Eval("PattadharExtent")%>' />

                                                <asp:Label ID="lblAreaUnderRequisition" runat="server"></asp:Label>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender15" runat="server" Enabled="True"
                                                    TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>

                                                <%-- </ContentTemplate>

                                                    <Triggers>
                                                      
                                                        
                                                    </Triggers>

                                                </asp:UpdatePanel>--%>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtNorth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("North")%>'></asp:TextBox>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtEast" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("East")%>'></asp:TextBox>

                                            </td>
                                            <td>
                                                <asp:TextBox ID="txtWest" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("West")%>'></asp:TextBox>

                                            </td>
                                            
                                            <td>
                                                <asp:TextBox ID="txtSouth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("South")%>'></asp:TextBox>

                                            </td>
                                            <td>
                                                <%-- <asp:Label ID="lblType" runat="server" CssClass="form-control" Visible="false" Width="300" Text='<%# Eval("Structure_Type")%>'></asp:Label>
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

                                                <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                    TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>

                                            </td>

                                            <td>
                                                <asp:TextBox ID="txtCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender16" runat="server" Enabled="True"
                                                    TargetControlID="txtCount" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="tdchk">
                                                <asp:UpdatePanel ID="upAdd" runat="server">
                                                    <ContentTemplate>
                                                        <asp:Button ID="btnAddBody" runat="server" OnClientClick="return addrow();" Text="Add Row" OnClick="btnAddBody_Click" class="btn btn-primary" />

                                                        <%--<asp:Button ID="btnAddBody" runat="server" Text="Add Row" OnClick="btnAddBody_Click" class="btn btn-primary" />--%>
                                                    </ContentTemplate>
                                                    <Triggers>
                                                        <asp:PostBackTrigger ControlID="btnAddBody" />
                                                    </Triggers>
                                                </asp:UpdatePanel>
                                            </td>
                                        </ItemTemplate>

                                        <FooterTemplate>


                                            <td class="gvFooter"></td>

                                            <td class="gvFooter">



                                                <asp:DropDownList ID="ddlMandalF" CssClass="form-control" Width="120" runat="server"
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
                                                <asp:TextBox ID="txtRSRSurveyNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox></td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtRSRExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox></td>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtRSRSubDivision" autocomplete="off" CssClass="form-control" Width="120" MaxLength="50" runat="server"></asp:TextBox></td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtRSRSubDivExtent" autocomplete="off" CssClass="form-control" Width="120" MaxLength="7" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                    TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td class="gvFooter">




                                                <asp:DropDownList ID="ddlLandClassificationF" CssClass="form-control" Width="120" runat="server">
                                                    <%--<asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="1">Govt. Land</asp:ListItem>
                                                        <asp:ListItem Value="2">Patta</asp:ListItem>
                                                        <asp:ListItem Value="3">Endowment Sites</asp:ListItem>
                                                        <asp:ListItem Value="4">Wakf</asp:ListItem>

                                                        <asp:ListItem Value="5">Assigned</asp:ListItem>
                                                        <asp:ListItem Value="6">Forest Assigned</asp:ListItem>
                                                        <asp:ListItem Value="7">Lanka Assigned</asp:ListItem>--%>
                                                </asp:DropDownList>
                                            </td>

                                            <td class="gvFooter">
                                                <asp:DropDownList ID="ddlLandTypeF" CssClass="form-control" Width="120" runat="server">
                                                    <%--<asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="1">Dry</asp:ListItem>
                                                        <asp:ListItem Value="2">Wet Land</asp:ListItem>--%>
                                                </asp:DropDownList>
                                            </td>

                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtKhathaNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                                    TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtAadharNo" autocomplete="off" CssClass="form-control" Width="140" MaxLength="12" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender91" runat="server" Enabled="True"
                                                    TargetControlID="txtAadharNo" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtPattadharName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                                    TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtFatherName" autocomplete="off" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                                    TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtPhoneNo" autocomplete="off" CssClass="form-control" Width="120" MaxLength="10" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                    TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="gvFooter"> 
                                                <asp:TextBox ID="txtPattadharExtent" autocomplete="off" CssClass="form-control" onblur="return CheckFooterValue1(event);" MaxLength="7" Width="120" runat="server"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                                    TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>

                                            <td class="gvFooter">
                                                <asp:RadioButton ID="rbtnFullF" runat="server" ForeColor="White" onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Full" /><br />
                                                <asp:RadioButton ID="rbtnPartF" runat="server" ForeColor="White" onchange="return AssignValue();" GroupName="AF" Text="&nbsp;Part" />


                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtAreaunderRequisition" autocomplete="off" onblur="return CheckFooterValue(event);" CssClass="form-control" MaxLength="10" Width="120" runat="server"></asp:TextBox>

                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                    TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtNorth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtEast" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                            </td>
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtWest" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                            </td>
                                            
                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtSouth" autocomplete="off" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                            </td>
                                            <td class="gvFooter">

                                                <%--<asp:DropDownList ID="ddlTypeF" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTypeF_SelectedIndexChanged"
                                                        Width="200" Height="35">
                                                    </asp:DropDownList>

                                                    <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                        <ContentTemplate>

                                                             <asp:DropDownList ID="ddlSubTypeF" runat="server" Height="35" Width="200"></asp:DropDownList>
                                                        </ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlTypeF" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>
                                                <asp:TextBox ID="txtTreesCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200" Style="text-align: right" Text='<%# Eval("Structure_Count")%>'></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                    TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>

                                            </td>


                                            <td class="gvFooter">
                                                <asp:TextBox ID="txtCount" autocomplete="off" runat="server" CssClass="form-control" MaxLength="4" Width="200"></asp:TextBox>
                                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender16" runat="server" Enabled="True"
                                                    TargetControlID="txtCount" ValidChars="0123456789">
                                                </ajax:FilteredTextBoxExtender>
                                            </td>
                                            <td class="gvFooter">

                                                <asp:LinkButton ID="btnAddF" runat="server" Text="Add Row" class="btn btn-primary" OnClientClick="return ValidateAGGridData(event);" OnClick="btnAddF_Click" />

                                            </td>
                                        </FooterTemplate>

                                    </asp:TemplateField>

                                </Columns>
                            </asp:GridView>
                        </div>
                        <div class="outer-wrapper">


                            <%--MandalName	VillageName	MandalID	VillageID--%>

                            <asp:GridView ID="gvAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false"
                                CssClass="table table-bordered table-hover tblJdatatable"
                                Width="100%" EmptyDataText="No Records Found" OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender">

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                        <ItemTemplate>
                                            <span>
                                                <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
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
                                            <asp:Label ID="lblWebland_Flag" Visible="false" runat="server" Width="110" Text='<%#Eval("Webland_Flag") %>'></asp:Label>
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
                                        <%--<FooterTemplate>
                                        <asp:Label ID="lblTotalAreaunderRequisition"  Text='<%#Eval("AreaUnderRequisition") %>' runat="server" Visible="false" Width="150" ></asp:Label>
                                    </FooterTemplate>--%>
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
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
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


                        </div>
                    </div>

                    <div class="row">
                        <div class="col-sm-7">
                            <label>Area of Agriculture Land(Extent in acres) <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtAGLandArea" runat="server" ReadOnly="true" MaxLength="5" CssClass="form-control">
                                    
                            </asp:TextBox>
                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                TargetControlID="txtAGLandArea" ValidChars="0123456789.">
                            </ajax:FilteredTextBoxExtender>
                        </div>
                        <div class="col-sm-5">
                            <label>Reason for inclusion of agriculture & irrigated multi cropped land  <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtAGReason" TextMode="MultiLine" MaxLength="50" Rows="1" runat="server" CssClass="form-control" Style="margin-bottom: 0px">
                                    
                            </asp:TextBox>
                        </div>

                    </div>

                    <%-- </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />

                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlVillage" EventName="SelectedIndexChanged"/>
                        <asp:AsyncPostBackTrigger ControlID="btngetdetails" EventName="Click" />
                    </Triggers>
                </asp:UpdatePanel>--%>
                    <h6>Agriculture : </h6>




                    <div class="row">
                        <div class="col-sm-7">
                            <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="flFiledMap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                            <%--<asp:TextBox ID="txtCombinedFilepath"  MaxLength="100" runat="server">
                                    
                        </asp:TextBox>--%>
                            <asp:HiddenField ID="txtCombinedFilepath1" runat="server" />

                            <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                        <div class="col-sm-5">
                            <label>Detailed Project Report (DPR)(.pdf only) <span style="color: red">*</span>:</label><br />
                            <asp:FileUpload ID="flProjectReport" runat="server" CssClass="form-control f2" Style="width: 100%;"></asp:FileUpload>
                            <%-- <asp:TextBox ID="txtDPRFilepath"  MaxLength="100" runat="server">
                                    
                        </asp:TextBox>--%>
                            <asp:HiddenField ID="txtDPRFilepath1" runat="server" />
                            <asp:HyperLink ID="hlAppendix1DPR" Target="_blank" CssClass="btn btn-primary" runat="server" 
                                Visible="false">View / Download</asp:HyperLink>
                        </div>

                    </div>
                    <br />
                    <div class="row">
                        <div class="col-sm-7">
                            <label>Upload Digital Map of Combined Sketch(.pdf only) <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="flDigitalmap" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                            <asp:HiddenField ID="txtDigitalmapFilepath1" runat="server" />


                            <asp:HyperLink ID="hlAppendix1DigitalMap" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false" Style="float: left">View / Download</asp:HyperLink>
                        </div>
                        <div class="col-sm-5">
                        </div>

                    </div>


                    <div class="row">
                        <div class="float-end mb-p">
                            <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button>--%>

                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save" OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click" />

                            <asp:Button ID="btnNextNew" runat="server" class="btn btn-primary" Text="Next" OnClick="btnNextNew_Click" />
                        </div>
                    </div>
                </div>
                <%--</ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />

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

            //$('#ContentPlaceHolder1_gvAGData .tdArea').blur(function () {
            //    var row = e.parentNode.parentNode;
            //    var row_index = $(this).parent().index();
            //    var col_index = $(this).index();
            //    debugger;
            //    alert("Hi");

            //});



            $('.clsarea').bind('change', function () {
                $(this).parents('tr').find('.clsarea input[type="hidden"]').val($(this).val());
                //calculate amount
                //var row_index = $(this).parent().index();
                //var col_index = $(this).index();
                //var index = parseInt(row_index) - 3;// - 1;
                //document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index).value = $(this).val();


            });
            // AG Start //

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
            //gth; // gvFooter rbtnFullF


            //alert(gvAGData);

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

            //var index = parseInt(row_index) + 3 ;// - 1;
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            var rbtnPartF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPartF');
            // var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value;

            if (txtPattadharExtent != "") {
               
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = "";
                    rbtnFullF.checked = false;
                    rbtnPartF.checked = false;
                    e.preventDefault();
                    return false;
                

            }

        }

        //btnAddBody
        //function addrow(){
        //    debugger;
        //    //alert('Hi');
        //    var gvAGData = $("#ContentPlaceHolder1_gvAGData .tdbd").length;
        //    var row_index = $('#ContentPlaceHolder1_gvAGData .tdbd').parent().index();
        //    var col_index = $('#ContentPlaceHolder1_gvAGData .tdbd').index();
        //    //alert(gvAGData);

        //    var index = parseInt(row_index) - 3;// - 1;
        //    var index1 = index;//+ 1;




        //    if (gvAGData > 0) {
        //        //txtPattadharExtent
        //        var btnaddrow = document.getElementById('ContentPlaceHolder1_gvAGData_btnAddBody_' + index1);
        //        var rbtnFull = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFull_' + index1);
        //        var rbtnPart = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnPart_' + index1);
        //        //var txtRSRSubDivExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + index).value;
        //        var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtPattadharExtent_' + index1).value;
        //        var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index1).value;
        //        var hdnAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_hdnAreaunderRequisition_' + index1);
        //        var txt = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index1);
        //        //txt.readOnly = false;
        //        if (rbtnFull.checked) {
        //            document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index1).value = txtPattadharExtent;
        //            hdnAreaunderRequisition = txtPattadharExtent;
        //            //txt.readOnly = true;
        //        }
        //        else if (rbtnPart.checked) {
        //          //  document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index1).value = "";
        //            hdnAreaunderRequisition = txtAreaunderRequisition;
        //        }
        //        else {

        //        }
        //    }
        //}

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
    <style>
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(1) th,
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(2) th,
        #ContentPlaceHolder1_gvAGData tbody tr:nth-child(3) th {
            font-weight: 100 !important;
            font-size: 12px !important;
        }
    </style>
</asp:Content>
