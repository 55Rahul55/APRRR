<%@ Page Title="" Language="C#" MasterPageFile="~/Views/AppendixLAO.Master" AutoEventWireup="true" CodeBehind="Appendix1ALAO.aspx.cs" Inherits="APRR.Views.Appendix1ALAO" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }
         input#ContentPlaceHolder1_flDoc {
            line-height: 29px;
            border-radius: 5px;
            width: 100%;
        }
        #ContentPlaceHolder1_flDoc:focus{
            border-color:#00000042;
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

        #ContentPlaceHolder1_gvAGData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }

            /*.copyright {
                position: absolute !important;
                bottom: 0px !important;
            }*/

            .contact-box{
                min-height:68vh;
            }

    </style>
    <script>

        function ValidateAGGridData(e) {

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
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value == "") {
                alert('Please enter RSR Sub Division Extent(acres)');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandClassification').value == "") {
                alert('Please select Classification of Land');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandClassification').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandType').value == "") {
                alert('Please select Land type');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlLandType').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').value != "" &&
            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').value.charAt(0)) == false) {
            //    alert('Classification of Land First Character Should not allow Special Characters');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtLandClassification').focus();
            //    return false;
            //}
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').value == "") {
                alert('Please enter Khatha no');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtKhathaNo').focus();
                return false;
            }
            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtAadharNo').value == "") {
            //    alert('Please enter Aadhar No');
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

                    alert("Please enter valid Aadhar No");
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
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value == "") {
                alert('Please Enter Area under requisition(in Acres)');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').focus();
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
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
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
            }

            debugger;
            var gridView = document.getElementById('<%= gvAGFinal.ClientID %>'); //
            var rows = gridView.getElementsByTagName("tr");
            if (gridView == null || rows.length <= 1) {
                alert("Please add atleast one row")

                e.preventDefault();
                return false;
            }
            else {
                //var gridView = document.getElementById('<%= gvAGFinal.ClientID %>');
                for (var i = 1; i < rows.length; i++) {
                    debugger;
                    var index = i - 1;
                    var flSupportingDoc = document.getElementById('ContentPlaceHolder1_gvAGFinal_flSupportingDoc_' + index);//.value.toString();
                    var flLAOProceedings = document.getElementById('ContentPlaceHolder1_gvAGFinal_flLAOProceedings_' + index);//.value.toString();
                    var flSurveyMap = document.getElementById('ContentPlaceHolder1_gvAGFinal_flSurveyMap_' + index);//.value.toString();

                    var inputs = rows[i].getElementsByTagName('input');
                    if (inputs != null) {
                        if (inputs[0].type == "checkbox") {
                            if (inputs[0].checked) {
                                //isValid = true;

                                if (flSupportingDoc.value == "") {
                                    alert("Please Select Supporting Document");
                                    //document.getElementById('ContentPlaceHolder1_gvAGFinal_flSupportingDoc_' + index).focus();
                                    e.preventDefault();
                                    return false;
                                }
                                else if (flSupportingDoc != null && flSupportingDoc.files != null && flSupportingDoc.files.length > 0 && typeof (flSupportingDoc.files) != undefined) {
                                    if (flSupportingDoc.files[0].type != "application/pdf") {
                                        alert("Supporting Document file .pdf file only");
                                        e.preventDefault();
                                        return false;
                                    }
                                    <%--var size = parseFloat(fileUpload.files[0].size / 1024).toFixed(2);
                                if (size > maxFilesize) {
                                    alert("Administrative Approval File max size is 5MB only");
                                    document.getElementById("<%=fupEstimate.ClientID %>").focus();
                                    return false;
                                }--%>


                                }


                                if (flLAOProceedings.value == "") {
                                    alert("Please Select LAO Proceedings");
                                    document.getElementById('ContentPlaceHolder1_gvAGFinal_flSupportingDoc_' + index).focus();
                                    e.preventDefault();
                                    return false;
                                }
                                else if (flLAOProceedings != null && flLAOProceedings.files != null && flLAOProceedings.files.length > 0 && typeof (flLAOProceedings.files) != undefined) {
                                    if (flLAOProceedings.files[0].type != "application/pdf") {
                                        alert("LAO Proceedings file .pdf file only");
                                        e.preventDefault();
                                        return false;
                                    }

                                }
                                if (flSurveyMap.value == "") {
                                    alert("Please Select Survey Map");
                                    document.getElementById('ContentPlaceHolder1_gvAGFinal_flSupportingDoc_' + index).focus();
                                    e.preventDefault();
                                    return false;
                                }
                                else if (flSurveyMap != null && flSurveyMap.files != null && flSurveyMap.files.length > 0 && typeof (flSurveyMap.files) != undefined) {
                                    if (flSurveyMap.files[0].type != "application/pdf") {
                                        alert("Survey Map file .pdf file only");
                                        e.preventDefault();
                                        return false;
                                    }

                                }
                            }
                        }
                    }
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
            var txtCombinedFilepath = document.getElementById('<%= txtCombinedFilepath.ClientID %>');
            //txtCombinedFilepath

            if ((flFiledMap == "" || flFiledMap == null) && (txtCombinedFilepath == "" || txtCombinedFilepath == null)) {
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
            var txtDPRFilepath = document.getElementById('<%= txtDPRFilepath.ClientID %>');
            if ((flProjectReport == "" || flProjectReport == null) && (txtDPRFilepath == "" || txtDPRFilepath == null)) {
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
            var txtDigitalmapFilepath = document.getElementById('<%= txtDigitalmapFilepath.ClientID %>');
            if ((flDigitalmap == "" || flDigitalmap == null) && (txtDigitalmapFilepath == "" || txtDigitalmapFilepath == null)) {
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
        }

    </script>

    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
      <asp:HiddenField ID="hfappid" runat="server" />
    <section class="contact-box" style="background: #e5e5e5;">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix - IA ( Agriculture Lands ) </h5>

                <%--<asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>



                        <div class="row">
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                               <%-- <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control"
                                     OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>--%>
                                 <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control"
                                     >
                                </asp:DropDownList>
                                <asp:Label ID="lblAutoID" runat="server" Visible="false"></asp:Label>
                            </div>
                            <div class="col-sm-4">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" 
                                    OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" 
                                    OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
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
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" 
                                    OnSelectedIndexChanged="ddlVillage_SelectedIndexChanged" AutoPostBack="true">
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
                                <asp:DropDownList ID="ddlRSRSurveyNo" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>RSR Sub Division <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRSRSubDivision" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                        </div>

                   <%-- </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />

                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />

                    </Triggers>
                </asp:UpdatePanel>--%>


                <div id="divDetails" runat="server">

                <h6>Agriculture : </h6>

                <div class="row">


                    <div class="outer-wrapper">
                       
                        <asp:GridView ID="gvAGData" runat="server" AutoGenerateColumns="false" class="table table-bordered table-striped"
                            Width="100%" EmptyDataText="No Records Found" ShowFooter="true" OnRowDataBound="gvAGData_RowDataBound">

                            <Columns>
                                <asp:TemplateField>

                                    <HeaderTemplate>
                                        <tr>
                                            <th rowspan="2"></th>
                                            <%--<th rowspan="2"></th>--%>
                                            <th rowspan="2">S.No.</th>
                                            <th rowspan="2">Mandal / Municipality / Municipal Corporation</th>
                                            <th rowspan="2">Village</th>
                                            <th rowspan="2">RSR Survey No</th>
                                            <th rowspan="2">RSR Total Extent in Acres</th>
                                            <th rowspan="2">RSR Sub Division</th>
                                            <th rowspan="2">RSR Sub Division Extent(acres)</th>
                                            <th rowspan="2">Classification of Land</th>
                                            <th rowspan="2">Land type</th>
                                            <th rowspan="2">Khatha No</th>
                                            <th rowspan="2">Aadhar No</th>
                                            <th rowspan="2">Name of the Land Owner</th>
                                            <th rowspan="2">Father/Husband Name</th>
                                            <th rowspan="2">Phone No</th>
                                            <th rowspan="2">Owner Extent in Acres</th>
                                            <th rowspan="2">Extent Selection</th>
                                            <th rowspan="2">Area under requisition(in Acres)</th>
                                            <th colspan="4">Boundaries of the area to be acquired</th>

                                            <%--<th rowspan="2">Supporting Document<br />(.pdf only)</th>
                                            <th rowspan="2">LAO Proceedings<br />(.pdf only)</th>
                                            <th rowspan="2">Survey Map<br />(.pdf only)</th>--%>
                                        </tr>
                                        <tr>
                                            <th>East</th>
                                            <th>West</th>
                                            <th>North</th>
                                            <th>South</th>
                                        </tr>
                                    </HeaderTemplate>

                                    <ItemTemplate>
                                        <td class="tdchk">
                                            <asp:UpdatePanel ID="upAdd" runat="server">
                                                <ContentTemplate>
                                                    <asp:Button ID="btnAddBody" runat="server" Text="Add Row" OnClick="btnAddBody_Click" class="btn btn-primary" />
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:PostBackTrigger ControlID="btnAddBody" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </td>
                                       <%-- <td> <asp:CheckBox ID="chkAG" runat="server" /> </td>--%>
                                        <td>
                                            <%--<asp:Label ID="lblSno" runat="server" Text='<%# Eval("Sno")%>'></asp:Label>--%>
                                            <%# Container.DataItemIndex+1 %>
                                        </td>
                                        <td>
                                            <asp:DropDownList ID="ddlMandalGrd" CssClass="form-control" Width="180" runat="server">
                                            </asp:DropDownList>
                                            <%--//IDK,IsEdited--%>
                                             <%--<asp:Label ID="lblChildAutoID" runat="server" Visible="false"  Text='<%# Eval("IDK")%>'></asp:Label>
                                             <asp:Label ID="lblIsEdited" runat="server" Visible="false"  Text='<%# Eval("IsEdited")%>'></asp:Label>--%>
                                        </td>
                                        <td>
                                            <asp:DropDownList ID="ddlVillageGrd" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>


                                        </td>

                                        <td>
                                            <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSR_SurveyNo")%>'></asp:TextBox>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtRSRExtent" CssClass="form-control" Width="120" MaxLength="3" runat="server" Text='<%# Eval("RSR_TotalExtent")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>


                                        <td>
                                            <asp:TextBox ID="txtRSRSubDivision" CssClass="form-control" Width="120" runat="server" Text='<%# Eval("RSR_SubDivision")%>'></asp:TextBox>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtRSRSubDivExtent" CssClass="form-control" Width="120" MaxLength="3" runat="server" Text='<%# Eval("RSR_SubDivisionExtent")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>



                                        <td>

                                            <asp:Label ID="lblLandClassificationID" CssClass="form-control" Width="120" Visible="false" 
                                                runat="server" Text='<%# Eval("LandClassificationID")%>'></asp:Label>
                                            <%--<asp:Label ID="lblLandClassificationID" CssClass="form-control" Width="120" Visible="false" 
                                                runat="server" Text='<%# Eval("ClasificationLand")%>'></asp:Label>--%>

                                            <asp:DropDownList ID="ddlLandClassification" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>


                                        </td>
                                        <td>

                                            <asp:Label ID="lblLandTypeID" CssClass="form-control" Width="120" Visible="false" runat="server" Text='<%# Eval("LandTypeID")%>'></asp:Label>

                                            <asp:DropDownList ID="ddlLandType" CssClass="form-control" Width="120" runat="server"></asp:DropDownList>


                                        </td>

                                        <td>
                                            <asp:TextBox ID="txtKhathaNo" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("KhataNo")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>


                                        <td>
                                            <asp:TextBox ID="txtAadharNo" CssClass="form-control" Width="140" MaxLength="12" runat="server" Text='<%# Eval("AadharNo")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                                TargetControlID="txtAadharNo" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>

                                        <td>
                                            <asp:TextBox ID="txtPattadharName" CssClass="form-control" Width="150" MaxLength="50" runat="server" Text='<%# Eval("NameOfPattadhar")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" Enabled="True"
                                                TargetControlID="txtPattadharName" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789. ">
                                            </ajax:FilteredTextBoxExtender>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtFatherName" CssClass="form-control" Width="150" MaxLength="50" runat="server" Text='<%# Eval("Father_HusbandName")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                TargetControlID="txtFatherName" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789 .">
                                            </ajax:FilteredTextBoxExtender>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtPhoneNo" CssClass="form-control" Width="120" MaxLength="10" runat="server" Text='<%# Eval("Mobile_Number")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                                TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>

                                        <td>
                                            <asp:TextBox ID="txtPattadharExtent" CssClass="form-control" Width="120" runat="server" Text='<%# Eval("PattadharExtent")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                                TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>

                                        <td class="tdbd">
                                            <asp:Label ID="lblExtentSelection" Width="150" runat="server" Visible="false" Text='<%# Eval("ExtentSelection")%>'></asp:Label>

                                            <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" /><br />
                                            <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" />



                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control" Width="150" runat="server" Text='<%# Eval("AreaUnderRequisition")%>'></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                                TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </td>

                                        <td>
                                            <asp:TextBox ID="txtEast" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("East")%>'></asp:TextBox>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtWest" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("West")%>'></asp:TextBox>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtNorth" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("North")%>'></asp:TextBox>

                                        </td>
                                        <td>
                                            <asp:TextBox ID="txtSouth" runat="server" CssClass="form-control" MaxLength="50" Width="150" Text='<%# Eval("South")%>'></asp:TextBox>

                                        </td>
                                       <%-- <td>
                                            <asp:FileUpload ID="flSupportingDoc" Width="205" runat="server"></asp:FileUpload>
                                        </td>
                                        <td>
                                            <asp:FileUpload ID="flLAOProceedings" Width="205" runat="server"></asp:FileUpload>
                                        </td>
                                        <td>
                                            <asp:FileUpload ID="flSurveyMap" Width="205" runat="server"></asp:FileUpload>
                                        </td>--%>

                                    </ItemTemplate>

                                    <FooterTemplate>
                                        <td class="gvFooter">

                                            <asp:LinkButton ID="btnAddF" runat="server" Text="Add Row" class="btn btn-primary" OnClientClick="return ValidateAGGridData(event);" OnClick="btnAddF_Click" />

                                        </td>

                                        <%--<td class="gvFooter"></td>--%>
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
                                            <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" Width="120" MaxLength="15" runat="server"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtRSRExtent" CssClass="form-control" Width="120" MaxLength="3" runat="server"></asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                            TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                        </ajax:FilteredTextBoxExtender>
                                        </td>
                                        
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtRSRSubDivision" CssClass="form-control" Width="120" MaxLength="50" runat="server"></asp:TextBox>

                                        </td>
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
                                            <asp:DropDownList ID="ddlLandTypeF" CssClass="form-control" Width="120" runat="server">
                                                
                                            </asp:DropDownList>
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
                                            <asp:TextBox ID="txtPattadharName" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtFatherName" CssClass="form-control" MaxLength="50" Width="150" runat="server"></asp:TextBox>

                                        </td>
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
                                            <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control" MaxLength="50" Width="120" runat="server"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtEast" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtWest" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtNorth" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                        </td>
                                        <td class="gvFooter">
                                            <asp:TextBox ID="txtSouth" runat="server" CssClass="form-control" MaxLength="50" Width="150"></asp:TextBox>

                                        </td>
                                       <%--<td class="gvFooter">
                                            <asp:FileUpload ID="flSupportingDocF" Width="205" runat="server"></asp:FileUpload>
                                        </td>
                                       <td class="gvFooter">
                                            <asp:FileUpload ID="flLAOProceedingsF" Width="205" runat="server"></asp:FileUpload>
                                        </td>
                                       <td class="gvFooter">
                                            <asp:FileUpload ID="flSurveyMapF" Width="205" runat="server"></asp:FileUpload>
                                        </td>--%>

                                    </FooterTemplate>

                                </asp:TemplateField>

                            </Columns>
                        </asp:GridView>

                        <br />

                        <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblJdatatable"
                            Width="100%" EmptyDataText="No Records Found" OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender">

                            <Columns>
                                <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                    <ItemTemplate>
                                        <span>
                                            <asp:CheckBox ID="chkAG" runat="server"  ></asp:CheckBox>
                                            <asp:Label ID="lblChildAutoID" runat="server" Visible="false"  Text='<%# Eval("IDK")%>'></asp:Label>
                                             <asp:Label ID="lblIsEdited" runat="server" Visible="false"  Text='<%# Eval("IsEdited")%>'></asp:Label>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                    <ItemTemplate>
                                        <span>
                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                            <%# Container.DataItemIndex+1 %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation">
                                    <ItemTemplate>
                                        <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="180" Text='<%#Eval("MandalID") %>'></asp:Label>
                                        <asp:Label ID="lblMandalName" runat="server" Width="180" Text='<%#Eval("MandalName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Village">
                                    <ItemTemplate>
                                        <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="150" Text='<%#Eval("VillageID") %>'></asp:Label>
                                        <asp:Label ID="lblVillageName" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="RSR Survey No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRExtent" runat="server" Width="170" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="RSR Sub Division">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRSubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <%--,[ClasificationLand],B.[Description]--%>
                                <asp:TemplateField HeaderText="Classification<br> of Land">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                        <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Land Type">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                        <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Khatha No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblKhathaNo" runat="server" Width="120" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Aadhar No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAadharNo" runat="server" Width="140" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Father/Husband Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Phone No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPhoneNo" runat="server" Width="120" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                    </ItemTemplate>

                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Owner Extent in Acres">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Extent Selection">
                                    <ItemTemplate>
                                        <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Area under requisition(in Acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="East">
                                    <ItemTemplate>
                                        <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="West">
                                    <ItemTemplate>
                                        <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="North">
                                    <ItemTemplate>
                                        <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="South">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Supporting Document<br />(.pdf only)">
                                    <ItemTemplate>
                                        <asp:FileUpload ID="flSupportingDoc" Width="205" runat="server"></asp:FileUpload>

                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="LAO Proceedings<br />(.pdf only)">
                                    <ItemTemplate>
                                        <asp:FileUpload ID="flLAOProceedings" Width="205" runat="server"></asp:FileUpload>

                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Survey Map<br />(.pdf only)">
                                    <ItemTemplate>
                                        <asp:FileUpload ID="flSurveyMap" Width="205" runat="server"></asp:FileUpload>

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField>

                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="DeleteDetails" class="btn btn-primary"
                                            Text="Delete"></asp:LinkButton>
                                    </ItemTemplate>

                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>


                    </div>
                </div>
                <br />
                <div class="row">
                    <div class="col-sm-6">
                        <label>Area of Agriculture Land(Extent in acres) <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtAGLandArea" runat="server" MaxLength="5" CssClass="form-control">
                                    
                        </asp:TextBox>
                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                            TargetControlID="txtAGLandArea" ValidChars="0123456789.">
                        </ajax:FilteredTextBoxExtender>
                    </div>
                    <div class="col-sm-6">
                        <label>Reason for inclusion of agriculture & irrigated multi cropped land  <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtAGReason" TextMode="MultiLine" MaxLength="50" runat="server" CssClass="form-control">
                                    
                        </asp:TextBox>
                    </div>

                </div>



                <div class="row">
                    <div class="col-sm-6">
                        <label>Accurate extent of the Land proposed for acquisition in each Survey No(Combined Sketch)(.pdf only) <span style="color: red">*</span>:</label>
                        <asp:FileUpload ID="flFiledMap" runat="server"></asp:FileUpload>
                        <asp:TextBox ID="txtCombinedFilepath" Visible="false" MaxLength="50" runat="server">
                                    
                        </asp:TextBox>
                        <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                    </div>
                    <div class="col-sm-6">
                        <label>Detailed Project Report (DRP)(.pdf only) <span style="color: red">*</span>:</label><br />
                        <asp:FileUpload ID="flProjectReport" runat="server"></asp:FileUpload>
                        <asp:TextBox ID="txtDPRFilepath" Visible="false" MaxLength="50" runat="server">
                                    
                        </asp:TextBox>
                        <asp:HyperLink ID="hlAppendix1DPR" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                    </div>

                </div>
                <br />
                <div class="row">
                    <div class="col-sm-6">
                        <label>Upload Digital Map of Combined Sketch(.pdf only) <span style="color: red">*</span>:</label>
                        <asp:FileUpload ID="flDigitalmap" runat="server"></asp:FileUpload>
                        <asp:TextBox ID="txtDigitalmapFilepath" Visible="false" MaxLength="50" runat="server">
                                    
                        </asp:TextBox>
                        <asp:HyperLink ID="hlAppendix1DigitalMap" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                    </div>
                    <div class="col-sm-6">
                    </div>

                </div>

                <br />
                <br />
                <div class="row">
                    <div class="float-end">
                        <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button>--%>

                        <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Save & Continue" OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click" />

                        <asp:Button ID="btnNext" runat="server" class="btn btn-primary" Text="Next" OnClick="btnNext_Click" />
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
        $(document).ready(function () {

            // AG Start //

            $('#ContentPlaceHolder1_gvAGData .tdbd').click(function () {
                debugger;
                //alert('Hi');
                var gvAGData = $("#ContentPlaceHolder1_gvAGData .tdbd").length;
                var row_index = $(this).parent().index();
                var col_index = $(this).index();
                //alert(gvAGData);

                var index = parseInt(row_index)-3;// - 1;

                if (gvAGData > 0) {

                    var rbtnFull = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFull_' + index);
                    var txtRSRSubDivExtent = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + index).value;
                    var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value;

                    if (rbtnFull.checked) {
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = txtRSRSubDivExtent;
                    }
                    else {
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition_' + index).value = "";
                    }
                }
            });
        });

        function AssignValue() {
            //alert("Hi");
            var rbtnFullF = document.getElementById('ContentPlaceHolder1_gvAGData_rbtnFullF');
            var txtRSRSubDivExtentF = document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent').value;
            if (rbtnFullF.checked) {
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = txtRSRSubDivExtentF;
            }
            else {
                document.getElementById('ContentPlaceHolder1_gvAGData_txtAreaunderRequisition').value = "";
            }
        }

    </script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            // AG Jqeury Grid Start  //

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
                "columnDefs": [{ "orderable": false, "targets": [0, 1,25] }]
                //        // Or using columns option.
                //        //"columns": [null, null, null, { "orderable": false}]

            });

            // AG End //




        });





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
        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
    </script>


</asp:Content>
