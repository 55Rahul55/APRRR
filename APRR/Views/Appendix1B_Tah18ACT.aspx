<%@ Page Title="" Language="C#" MasterPageFile="~/Views/AppendixLAO18ACT.Master" AutoEventWireup="true" CodeBehind="Appendix1B_Tah18ACT.aspx.cs" Inherits="APRR.Views.Appendix1B_Tah18ACT" %>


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

        #ContentPlaceHolder1_gvNonAGRData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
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

        .contact-box {
            min-height: 75vh;
        }
    </style>

    <script>



        function ValidateAGData(e) {

            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                alert("Please Select District")
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var lblIsEdit = document.getElementById('<%= hdnIsEdit.ClientID %>').value;//.text();

            debugger;
            if (lblIsEdit == "0") {

                var isValid = false;
                var gridView = document.getElementById('<%= gvNonAGFinal.ClientID %>');
                for (var i = 1; i < gridView.rows.length; i++) {
                    var inputs = gridView.rows[i].getElementsByTagName('input');
                    if (inputs != null) {
                        if (inputs[0].type == "checkbox") {
                            if (inputs[0].checked) {
                                isValid = true;

                            }
                        }
                    }
                }

                if (isValid == false) {
                    //alert("Please select atleast one checkbox");
                    Message('Error', 'Please Select atleast one record', 'error');
                    //document.getElementById('MainContent_gvProjectDetails_chkProjectDetails_' + 0).focus();
                    e.preventDefault();
                    return false;
                }

            }

            else if (lblIsEdit == "1") {
                var ddlMandal = document.getElementById('<%= ddlMandalNew.ClientID %>').value;
                if (ddlMandal == "" || ddlMandal == null) {
                    alert("Please Select Mandal / Municipality / Municipal Corporation ")
                    document.getElementById('<%= ddlMandalNew.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                var ddlVillage = document.getElementById('<%= ddlVillageNew.ClientID %>').value;
                if (ddlVillage == "" || ddlVillage == null) {
                    alert("Please Select Village")
                    document.getElementById('<%= ddlVillageNew.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }


                if (document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value == "") {
                    alert('Please enter RSR Survey No');
                    document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value.charAt(0)) == false) {
                    alert('RSR Survey No First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtRSRExtent').value == "") {
                    alert('Please enter RSR Total Extent in Acres');
                    document.getElementById('ContentPlaceHolder1_txtRSRExtent').focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value == "") {
                    alert('Please enter RSR Sub Division');
                    document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value.charAt(0)) == false) {
                    alert('RSR Sub Division First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivExtent').value == "") {
                    alert('Please enter RSR Sub Division Extent(acres)');
                    document.getElementById('ContentPlaceHolder1_txtRSRSubDivExtent').focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_ddlLandClassification').value == "") {
                    alert('Please select Classification of Land');
                    document.getElementById('ContentPlaceHolder1_ddlLandClassification').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtTPNo').value == "") {
                    alert('Please Enter TP No');
                    document.getElementById('ContentPlaceHolder1_txtTPNo').focus();
                    return false;
                }
                //else if (document.getElementById('ContentPlaceHolder1_txtLandClassification').value != "" &&
                ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtLandClassification').value.charAt(0)) == false) {
                //    alert('Classification of Land First Character Should not allow Special Characters');
                //    document.getElementById('ContentPlaceHolder1_txtLandClassification').focus();
                //    return false;
                //}
                if (document.getElementById('ContentPlaceHolder1_txtHouseNo').value == "") {
                    alert('Please enter House No/Plot No');
                    document.getElementById('ContentPlaceHolder1_txtHouseNo').focus();
                    return false;
                }
                //if (document.getElementById('ContentPlaceHolder1_txtAadharNo').value == "") {
                //    alert('Please enter Aadhar No');
                //    document.getElementById('ContentPlaceHolder1_txtAadharNo').focus();
                //    return false;
                //}
                var txtAadharNumber = document.getElementById('ContentPlaceHolder1_txtAadharNo').value;
                if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                    alert("Please enter valid Aadhaar No");
                    document.getElementById('ContentPlaceHolder1_txtAadharNo').focus();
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
                        document.getElementById('ContentPlaceHolder1_txtAadharNo').focus();
                        e.preventDefault();
                        return false;
                    }

                }

                if (document.getElementById('ContentPlaceHolder1_txtPattadharName').value == "") {
                    alert('Please enter Name of the Land Owner');
                    document.getElementById('ContentPlaceHolder1_txtPattadharName').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtPattadharName').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtPattadharName').value.charAt(0)) == false) {
                    alert('Name of the Land Owner First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtPattadharName').focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_txtFatherName').value == "") {
                    alert('Please enter Father/Husband Name');
                    document.getElementById('ContentPlaceHolder1_txtFatherName').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtFatherName').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtFatherName').value.charAt(0)) == false) {
                    alert('Father/Husband Name First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtFatherName').focus();
                    return false;
                }

                var Mobile = document.getElementById('ContentPlaceHolder1_txtPhoneNo').value;
                if (document.getElementById('ContentPlaceHolder1_txtPhoneNo').value != "") {

                    if (Number(Mobile.length) < 10) {
                        alert("Please enter valid Phone No");
                        document.getElementById('ContentPlaceHolder1_txtPhoneNo').focus();
                        return false;
                    }

                    if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                        alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                        document.getElementById('ContentPlaceHolder1_txtPhoneNo').focus();
                        document.getElementById('ContentPlaceHolder1_txtPhoneNo').value = "";
                        return false;
                    }
                }

                if (document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value == "") {
                    alert('Please Enter Owner Extent in Acres');
                    document.getElementById('ContentPlaceHolder1_txtPattadharExtent').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value == "") {
                    alert('Please Enter Area under requisition(in Acres)');
                    document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').focus();
                    return false;
                }
                var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
                var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value;
                var rbtnPart = document.getElementById('ContentPlaceHolder1_rbtnPart');
                if (txtPattadharExtent != "" && txtAreaunderRequisition != "") {
                    if (rbtnPart.checked==true && parseFloat(txtPattadharExtent) <= parseFloat(txtAreaunderRequisition)) {
                        //Message('Error', 'Part Extent (Area under requisition in Acres) is less than or equal to Full Extent (Owner Extent in Acres)', 'error');
                        alert('Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)');
                        document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = "";
                        document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').focus();
                        return false;
                    }
                }
                if (document.getElementById('ContentPlaceHolder1_txtNorth').value == "") {
                    alert('Please enter North');
                    document.getElementById('ContentPlaceHolder1_txtNorth').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtNorth').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNorth').value.charAt(0)) == false) {
                    alert('North First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtNorth').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtEast').value == "") {
                    alert('Please enter East');
                    document.getElementById('ContentPlaceHolder1_txtEast').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtEast').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtEast').value.charAt(0)) == false) {
                    alert('East First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtEast').focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_txtWest').value == "") {
                    alert('Please enter South');
                    document.getElementById('ContentPlaceHolder1_txtWest').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtWest').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtWest').value.charAt(0)) == false) {
                    alert('South First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtWest').focus();
                    return false;
                }
                
                if (document.getElementById('ContentPlaceHolder1_txtSouth').value == "") {
                    alert('Please enter South');
                    document.getElementById('ContentPlaceHolder1_txtSouth').focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_txtSouth').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSouth').value.charAt(0)) == false) {
                    alert('South First Character Should not allow Special Characters');
                    document.getElementById('ContentPlaceHolder1_txtSouth').focus();
                    return false;
                }

                //if (document.getElementById('ContentPlaceHolder1_ddlTypeEdit').value == "") {
                //    alert('Please Select Type');
                //    document.getElementById('ContentPlaceHolder1_ddlTypeEdit').focus();
                //    return false;
                //}
                //if (document.getElementById('ContentPlaceHolder1_ddlSubTypeEdit').value == "") {
                //    alert('Please Select Sub Type');
                //    document.getElementById('ContentPlaceHolder1_ddlSubTypeEdit').focus();
                //    return false;
                //}
                //if (document.getElementById('ContentPlaceHolder1_txtCount').value == "") {
                //    alert('Please enter Count');
                //    document.getElementById('ContentPlaceHolder1_txtCount').focus();
                //    return false;
                //}





                debugger;
                <%--var gridView = document.getElementById('<%= gvDocs.ClientID %>'); //gvDocs
            //var rows = gridView.getElementsByTagName("tr");
            if (gridView == null) {
                alert("Please add atleast one Document")

                e.preventDefault();
                return false;
            }--%>
            }
            ShowProgress();
        }



        function CheckValue(e) {
            debugger;
            var row = e.parentNode.parentNode;
            var enteredValue = e.value;
            var gridView = document.getElementById('<%= gvNonAGFinal.ClientID %>'); //gvDocs
            var checkvalue = false;
            if (gridView != null) {

                for (var i = 0; i < gridView.rows.length - 1; i++) {

                    var chkAG = document.getElementById('ContentPlaceHolder1_gvNonAGFinal_chkAG_' + i)
                    if (chkAG.checked==true)
                    {
                        checkvalue = true;
                    }

                }

            }

            if(checkvalue==true)
            {
                document.getElementById('ContentPlaceHolder1_hdnIsEdit').value = "0";
            }

        }

        function CheckValueEdit(e) {

            document.getElementById('ContentPlaceHolder1_hdnIsEdit').value = "1";

            var gridView = document.getElementById('<%= gvNonAGFinal.ClientID %>'); //gvDocs
            if (gridView != null) {

                for (var i = 0; i < gridView.rows.length - 1; i++) {

                    var chkAG = document.getElementById('ContentPlaceHolder1_gvNonAGFinal_chkAG_' + i)
                    chkAG.checked = false;

                }

            }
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
            //    alert('Please enter Aadhar No');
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

                    alert("Please enter valid Aadhar No");
                    document.getElementById('ContentPlaceHolder1_gvNonAGRData_txtAadharNo').focus();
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
        function ValidateDoc(e)
        {
            var ddlSelecrDocName = document.getElementById('<%= ddlSelecrDocName.ClientID %>').value;
            if (ddlSelecrDocName == "" || ddlSelecrDocName == null) {
                alert("Please Select Document Type")
                document.getElementById('<%= ddlSelecrDocName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flDoc = document.getElementById('<%= flDoc.ClientID %>');
            if (flDoc.value == "" || flDoc.value == null) {
                alert("Please Select Document")
                document.getElementById('<%= flDoc.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flDoc != null && flDoc.files != null && flDoc.files.length > 0 && typeof (flDoc.files) != undefined) {
                if (flDoc.files[0].type != "application/pdf") {
                    alert("Document file .pdf file only");
                    e.preventDefault();
                    return false;
                }

            }

        }
    </script>

    <script>
        function CheckValueExtent(e) {
            debugger;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value;
            var rbtnPart = document.getElementById('ContentPlaceHolder1_rbtnPart');
            if (rbtnPart.checked==true && parseFloat(txtPattadharExtent) < parseFloat(txtAreaunderRequisition)) {
                Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = "";
                //txtAreaunderRequisition.focus();
                e.preventDefault();
                return false;
            }
        }
    </script>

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
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappid" runat="server" />
    <div class="loading" align="center">
        Saving. Please wait.<br />
        <br />
        <img src="../assets/images/loader.gif" />
    </div>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix - IB ( Non Agriculture Lands ) </h5>
                <asp:Label ID="lblAutoID" runat="server" Visible="false"></asp:Label>
                <%--<asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>
                 <asp:HiddenField ID="hdnIsEdit"  runat="server"></asp:HiddenField>

                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                        </asp:DropDownList>



                    </div>
                    <div class="col-sm-4">
                        <label>District <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" >
                        </asp:DropDownList>
                    </div>
                    <%--<div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" 
                                    OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>--%>
                    <%--<div class="col-sm-4">
                                <label>Revenue Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRevVillage" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>
                    <%--<div class="col-sm-4">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlVillage_SelectedIndexChanged">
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

                <%-- </ContentTemplate>

                    <Triggers>

                        <asp:PostBackTrigger ControlID="gvNonAGFinal" />
                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />

                    </Triggers>
                </asp:UpdatePanel>--%>

                <div id="divDetails" runat="server">

                    <h6>Non Agriculture : </h6>

                    <div class="row">


                        <div class="outer-wrapper">

                            <asp:GridView ID="gvNonAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblNonAGJdatatable"
                                Width="100%"  OnRowDataBound="gvNonAGFinal_RowDataBound" OnPreRender="gvNonAGFinal_PreRender">

                                <Columns>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <span>
                                                <%--<asp:CheckBox ID="chkAG" runat="server" AutoPostBack="true" OnCheckedChanged="chkAG_CheckedChanged"></asp:CheckBox>--%>
                                                <asp:CheckBox ID="chkAG" runat="server" onclick="CheckValue(this)"></asp:CheckBox>
                                                <asp:Label ID="lblChildAutoID" runat="server" Visible="false" Text='<%# Eval("IDK")%>'></asp:Label>
                                                <asp:Label ID="lblIsEdited" runat="server" Visible="false" Text='<%# Eval("IsEdited")%>'></asp:Label>
                                                 <asp:Label ID="lblApp1_Agri_Child_LAO_ID" runat="server" Visible="false" Text='<%#Eval("App1_NonAgri_Child_LAO_ID")%>'></asp:Label>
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
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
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
                                    <asp:TemplateField HeaderText="RSR Total Extent <br>(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="120" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="120" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division <br>Extent(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="120" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Classification of Land" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>

                                            <%--<asp:Label ID="Label1" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                <asp:Label ID="Label2" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="TP No" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTPNo" runat="server" Width="120" Text='<%#Eval("TPNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="House No/ <br>Plot No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Aadhar No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="140" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/ <br>Husband Name" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="140" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                    <asp:TemplateField HeaderText="Phone No" ItemStyle-Width="90">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPhoneNo" runat="server" Width="90" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Owner Extent <br>(in Sq. Yards)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Area under requisition<br>(in Sq. Yards)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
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
                                    <asp:TemplateField HeaderText="No.of Trees" ItemStyle-Width="90">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="90" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No.of Structures" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                   <asp:TemplateField>

                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit" runat="server" class="btn btn-primary" OnClientClick="return CheckValueEdit(event)"
                                                Text="Edit" OnClick="btnEdit_Click"></asp:Button>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>
                    <br />

                    <div id="divDeatilsEdit" runat="server">

                        <div class="row">
                            <div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>

                                <asp:DropDownList ID="ddlMandalNew" Enabled="false" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandalNew_SelectedIndexChanged">
                                </asp:DropDownList>

                                <asp:Label ID="lblChildAutoID" runat="server"></asp:Label>
                                <asp:Label ID="lblIsEdited" runat="server" Visible="false"></asp:Label>

                                 <asp:Label ID="lblApp1_Agri_Child_LAO_IDEdit" runat="server" Visible="false"></asp:Label>
                                <asp:Label ID="lblFlagEdit" runat="server" ></asp:Label>

                            </div>
                            <div class="col-sm-4">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillageNew" Enabled="false" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>RSR Survey No. <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSurveyNo" ReadOnly="true" CssClass="form-control" MaxLength="15" runat="server"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>RSR Total Extent in Acres <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRExtent" ReadOnly="true" CssClass="form-control" MaxLength="3" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender14" runat="server" Enabled="True"
                                    TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>RSR Sub Division <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSubDivisionNew" ReadOnly="true" CssClass="form-control" runat="server"></asp:TextBox>
                            </div>

                            <div class="col-sm-4">
                                <label>RSR Sub Division Extent(acres) <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSubDivExtent" ReadOnly="true" CssClass="form-control" MaxLength="3" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                    TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>

                            <div class="col-sm-4">
                                <label>Classification of Land <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlLandClassification" Enabled="false" CssClass="form-control" runat="server"></asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>TP No <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtTPNo" ReadOnly="true" CssClass="form-control" runat="server"></asp:TextBox>
                            </div>
                            

                            <div class="col-sm-4">
                                <label>House No/Plot No <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtHouseNo" ReadOnly="true" CssClass="form-control" MaxLength="15" runat="server"></asp:TextBox>
                                <%--<ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                    TargetControlID="txtKhathaNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>--%>
                            </div>
                            <div class="col-sm-4">
                                <label>Aadhar No <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtAadharNo" CssClass="form-control" ReadOnly="true" MaxLength="12" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                    TargetControlID="txtAadharNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Name of the Land Owner <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtPattadharName" CssClass="form-control" ReadOnly="true" MaxLength="50" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                    TargetControlID="txtPattadharName" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789. ">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Father/Husband Name <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtFatherName" CssClass="form-control" ReadOnly="true" MaxLength="50" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                    TargetControlID="txtFatherName" ValidChars="qwertyuiopasdfghjklzxcvbnmQWERTYUIOPASDFGHJKLZXCVBNM0123456789 .">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Phone No :</label>
                                <asp:TextBox ID="txtPhoneNo" CssClass="form-control" ReadOnly="true" MaxLength="10" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                    TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Owner Extent in Acres <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtPattadharExtent"  CssClass="form-control" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                    TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Extent Selection <span style="color: red">*</span>:</label><br />
                                <asp:RadioButton ID="rbtnFull" runat="server"  GroupName="A" Text="&nbsp;Full" AutoPostBack="true" OnCheckedChanged="rbtnFull_CheckedChanged"/>
                                &nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:RadioButton ID="rbtnPart" runat="server"  GroupName="A" Text="&nbsp;Part" AutoPostBack="true" OnCheckedChanged="rbtnPart_CheckedChanged"/>
                            </div>
                            <div class="col-sm-4">
                                <label>Area under requisition(in Acres) <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtAreaunderRequisition"  CssClass="form-control" onblur="CheckValueExtent(event)" MaxLength="7" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                    TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>North <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtNorth" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>East <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtEast" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>West <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtWest" runat="server"  CssClass="form-control" MaxLength="50"></asp:TextBox>
                            </div>
                            
                            <div class="col-sm-4">
                                <label>South <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtSouth" runat="server"  CssClass="form-control" MaxLength="50"></asp:TextBox>
                            </div>

                            <div class="col-sm-4">
                                <label>No. of Trees :</label>
                                <asp:TextBox ID="txtTreesCount" runat="server" CssClass="form-control" MaxLength="5"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                    TargetControlID="txtTreesCount" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                                <%--<asp:DropDownList ID="ddlTypeEdit" runat="server"  CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTypeEdit_SelectedIndexChanged"
                                     >
                                </asp:DropDownList>--%>
                            </div>
                            <%--<div class="col-sm-4">
                                <label>Sub Type <span style="color: red">*</span>:</label>
                                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                    <ContentTemplate>

                                        <asp:DropDownList ID="ddlSubTypeEdit"  runat="server" CssClass="form-control" ></asp:DropDownList>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:AsyncPostBackTrigger ControlID="ddlTypeEdit" EventName="SelectedIndexChanged" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </div>--%>
                            <div class="col-sm-4">
                                <label>No. of Structures :</label>
                                <asp:TextBox ID="txtCount" runat="server"  CssClass="form-control" MaxLength="5"  ></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                    TargetControlID="txtCount" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>

                                <asp:TextBox ID="txtAGLandArea" runat="server" ReadOnly="true" Visible="false" MaxLength="5" CssClass="form-control">
                                    
                            </asp:TextBox>

                            </div>


                            
                        </div>

                    </div>


                  

                    <div class="row" id="divDocs" runat="server">
                        <div class="col-sm-4">
                            <label>Select Document Type :</label>

                            <asp:DropDownList ID="ddlSelecrDocName" runat="server" CssClass="form-control">



                            </asp:DropDownList>

                           

                        </div>
                        <div class="col-sm-4">
                            <label> &nbsp;&nbsp;&nbsp;&nbsp;</label><br />
                            <asp:FileUpload ID="flDoc" runat="server"></asp:FileUpload>
                        </div>
                        <div class="col-sm-4">
                            <label> &nbsp;&nbsp;&nbsp;&nbsp; </label><br />
                            <asp:Button ID="btnUpload" runat="server" class="btn btn-primary" Text="Upload" OnClick="btnUpload_Click" OnClientClick="return ValidateDoc(event);"  />
                        </div>

                        <div class="mb-grid btn-font">
                         <asp:GridView ID="gvDocs" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                Width="100%" OnRowDataBound="gvDocs_RowDataBound"  >
                               
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-Width="100" HeaderStyle-VerticalAlign="Middle" HeaderStyle-HorizontalAlign="Center" HeaderStyle-BackColor="#003f6f" HeaderStyle-ForeColor="White" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <span>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Document Name" HeaderStyle-VerticalAlign="Middle" HeaderStyle-HorizontalAlign="Center" HeaderStyle-BackColor="#003f6f" HeaderStyle-ForeColor="White">
                                        
                                        <ItemTemplate>
                                            <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("DocName") %>'></asp:Label>
                                            <asp:Label ID="lblDocID" Visible="false" runat="server" Text='<%#Eval("DocID") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField  ItemStyle-Width="250" HeaderStyle-BackColor="#003f6f">
                                       
                                        <ItemTemplate>

                                             <asp:Label ID="lblDocPath" Visible="false" runat="server" Text='<%#Eval("DocPath") %>'></asp:Label>

                                            <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField ItemStyle-Width="150" HeaderStyle-BackColor="#003f6f">
                                   
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this Document?');"  OnClick="DeleteDocDetails" CssClass="btn btn-danger" 
                                                Text="Delete"></asp:LinkButton>
                                        </ItemTemplate>
                                        
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                            </div>

                    </div>

                   
                    <div class="row">
                        <div class="float-end">
                            <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button>--%>
                            <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />

                            

                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success" Text="Forward to LAO"
                                OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click" />

                            

                           <%-- <asp:Button ID="btnForward" runat="server" class="btn btn-primary" Text="Forward to Deputy Tahsildar"  />
                             &nbsp;&nbsp;&nbsp;&nbsp;--%>

                            <asp:Button ID="btnNext" runat="server" class="btn btn-primary" Text="Next" OnClick="btnNext_Click" Visible="false" />

                        </div>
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
                aLengthMenu: [50, 100]
                //'aoColumns':  ,
                //'aoColumnDefs': [
                //    { 'bSortable': false, "aTargets": [0, 17] }

                //]
                //"columnDefs": [{ "orderable": false, "targets": [0, 1] }]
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
    <style>
             #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(2) {
            min-width: 30px !important;
        }
        #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(3) {
            min-width: 130px !important;
        }
        #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(4) {
            min-width: 130px !important;
        }
        #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(5) {
            min-width: 100px !important;
        }
        #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(6) {
            min-width: 110px !important;
        }
        #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(7) {
            min-width: 110px !important;
        }
         #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(8) {
            min-width: 110px !important;
        }
          #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(9) {
            min-width: 110px !important;
        }
           #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(10) {
            min-width: 110px !important;
        }
            #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(11) {
            min-width: 100px !important;
        }
             #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(12) {
            min-width: 100px !important;
        }
              #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(13) {
            min-width: 140px !important;
        }
               #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(14) {
            min-width: 140px !important;
        }
                #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(15) {
            min-width: 90px !important;
        }
                 #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(16) {
            min-width: 110px !important;
        }
                  #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(17) {
            min-width: 110px !important;
        }
                   #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(18) {
            min-width: 140px !important;
        }
                    #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(19) {
            min-width: 120px !important;
        }
                     #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(20) {
            min-width: 120px !important;
        }
                      #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(21) {
            min-width: 120px !important;
        }
                       #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(22) {
            min-width: 120px !important;
        }
                       #ContentPlaceHolder1_gvNonAGFinal thead tr:first-child th:nth-child(23) {
            min-width: 50px !important;
        }

    </style>
</asp:Content>
