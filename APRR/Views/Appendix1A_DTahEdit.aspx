<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix1COEdit.Master"  EnableEventValidation="true" AutoEventWireup="true" CodeBehind="Appendix1A_DTahEdit.aspx.cs" Inherits="APRR.Views.Appendix1A_DTahEdit" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <%-- <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

    <style>
        .add_divs {
            font-weight: bold;
            padding: 3px;
            height: 35px;
            margin-bottom: 10px;
            vertical-align: middle;
            width: 100%;
            text-align: center;
            color: #fff;
            background: #2c587e;
        }

            .add_divs label {
                margin-left: 5px;
            }

        .form-control {
            margin-bottom: 20px;
        }

        .card-style1 {
            padding-top: 10px !important;
        }

        input#ContentPlaceHolder1_flDoc {
            line-height: 29px;
            border-radius: 5px;
            width: 100%;
        }

        #ContentPlaceHolder1_flDoc:focus {
            border-color: #00000042;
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
         #ContentPlaceHolder1_gvTreeStructCorpDetails th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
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

        .contact-box {
            min-height: 68vh;
        }

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvParty th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvPartyDoc th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvSIParty th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }

        #ContentPlaceHolder1_gvSIPartyDoc th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }

        .table td .form-control {
            margin-bottom: 0px !important;
        }
    </style>

    <script>

        function ValidateAGData(e) {
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                //alert("Please Select District");
                Message('Error', 'Please Select District', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlPNID = document.getElementById('<%= ddlPNID.ClientID %>').value;
            if (ddlPNID == "" || ddlPNID == null) {
                //alert("Please Select District")
                Message('Error', 'Please Select PNID', 'error');
                document.getElementById('<%= ddlPNID.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandalNew.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                //alert("Please Select Mandal / Municipality / Municipal Corporation ");
                Message('Error', 'Please Select Mandal / Municipality / Municipal Corporation', 'error');
                document.getElementById('<%= ddlMandalNew.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillageNew.ClientID %>').value;
            if (ddlVillage == "" || ddlVillage == null) {
                //alert("Please Select Village");
                Message('Error', 'Please Select Village', 'error');
                document.getElementById('<%= ddlVillageNew.ClientID %>').focus();
                e.preventDefault();
                return false;
            }


            if (document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value == "") {
                //alert('Please enter RSR Survey No');
                Message('Error', 'Please enter RSR Survey No', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').value.charAt(0)) == false) {
                //alert('RSR Survey No First Character Should not allow Special Characters');
                Message('Error', 'RSR Survey No First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRSurveyNo').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtRSRExtent').value == "") {
                //alert('Please enter RSR Total Extent in Acres');
                Message('Error', 'Please enter RSR Total Extent in Acres', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value == "") {
                //alert('Please enter RSR Sub Division');
                Message('Error', 'Please enter RSR Sub Division', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').value.charAt(0)) == false) {
                //alert('RSR Sub Division First Character Should not allow Special Characters');
                Message('Error', 'RSR Sub Division First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRSubDivisionNew').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtRSRSubDivExtent').value == "") {
                //alert('Please enter RSR Sub Division Extent(acres)');
                Message('Error', 'Please enter RSR Sub Division Extent(in acres)', 'error');
                document.getElementById('ContentPlaceHolder1_txtRSRSubDivExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtLandClassification').value == "") {
                //alert('Please select Classification of Land');
                Message('Error', 'Please enter Classification of Land', 'error');
                document.getElementById('ContentPlaceHolder1_txtLandClassification').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtLandType').value == "") {
                //alert('Please select Land type');
                Message('Error', 'Please enter Land type', 'error');
                document.getElementById('ContentPlaceHolder1_txtLandType').focus();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_txtLandClassification').value != "" &&
            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtLandClassification').value.charAt(0)) == false) {
            //    alert('Classification of Land First Character Should not allow Special Characters');
            //    document.getElementById('ContentPlaceHolder1_txtLandClassification').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_txtKhathaNo').value == "") {
            //    //alert('Please enter Khatha no');
            //    Message('Error', 'Please enter Khatha No', 'error');
            //    document.getElementById('ContentPlaceHolder1_txtKhathaNo').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_txtAadharNo').value == "") {
            //    //alert('Please enter Aadhar No');
            //    Message('Error', 'Please enter Aadhaar No', 'error');
            //    document.getElementById('ContentPlaceHolder1_txtAadharNo').focus();
            //    return false;
            //}
            var txtAadharNumber = document.getElementById('ContentPlaceHolder1_txtAadharNo').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                //alert("Please enter valid Aadhaar No");
                Message('Error', 'Please enter valid Aadhaar No', 'error');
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

                    //alert("Please enter valid Aadhar No");
                    Message('Error', 'Please enter valid Aadhaar No', 'error');
                    document.getElementById('ContentPlaceHolder1_txtAadharNo').focus();
                    e.preventDefault();
                    return false;
                }
                var aadhaarresult = Aadharvalidate(txtAadharNumber);
                if (aadhaarresult == false) {
                    Message('Error', 'Please enter valid Aadhaar No', 'error');
                    e.preventDefault();
                    return false;
                }

            }

            if (document.getElementById('ContentPlaceHolder1_txtPattadharName').value == "") {
                //alert('Please enter Name of the Land Owner');
                Message('Error', 'Please enter Name of the Land Owner', 'error');
                document.getElementById('ContentPlaceHolder1_txtPattadharName').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtPattadharName').value != "" &&
                document.getElementById('ContentPlaceHolder1_txtPattadharName').value.charAt(0) == '.') {
                Message('Error', 'Name of the Land Owner First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtPattadharName').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtFatherName').value == "") {
                //alert('Please enter Father/Husband Name');
                Message('Error', 'Please enter Father/Husband Name', 'error');
                document.getElementById('ContentPlaceHolder1_txtFatherName').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtFatherName').value != "" &&
                document.getElementById('ContentPlaceHolder1_txtFatherName').value.charAt(0) == '.') {
                Message('Error', 'Father/Husband Name First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtFatherName').focus();
                e.preventDefault();
                return false;
            }
            //else if (document.getElementById('ContentPlaceHolder1_txtFatherName').value != "" &&
            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtFatherName').value.charAt(0)) == false) {
            //    alert('Father/Husband Name First Character Should not allow Special Characters');
            //    document.getElementById('ContentPlaceHolder1_txtFatherName').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_txtPhoneNo').value == "") {
            //    //alert('Please enter Phone No');
            //    Message('Error', 'Please enter Phone No', 'error');
            //    document.getElementById('ContentPlaceHolder1_txtPhoneNo').focus();
            //    return false;
            //}
            var Mobile = document.getElementById('ContentPlaceHolder1_txtPhoneNo').value;
            if (document.getElementById('ContentPlaceHolder1_txtPhoneNo').value != "") {

                if (Number(Mobile.length) < 10) {
                    //alert("Please enter valid Phone No");
                    Message('Error', 'Please enter Phone No', 'error');
                    document.getElementById('ContentPlaceHolder1_txtPhoneNo').focus();
                    e.preventDefault();
                    return false;
                }

                if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                    //alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                    Message('Error', 'Please enter Phone No', 'error');
                    document.getElementById('ContentPlaceHolder1_txtPhoneNo').focus();
                    document.getElementById('ContentPlaceHolder1_txtPhoneNo').value = "";
                    e.preventDefault();
                    return false;
                }
            }

            if (document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value == "") {
                //alert('Please Enter Owner Extent in Acres');
                Message('Error', 'Please enter Phone No', 'error');
                document.getElementById('ContentPlaceHolder1_txtPattadharExtent').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value == "") {
                //alert('Please Enter Area under requisition(in Acres)');
                Message('Error', 'Please enter Phone No', 'error');
                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').focus();
                e.preventDefault();
                return false;
            }
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value;
            var rbtnPart = document.getElementById('ContentPlaceHolder1_rbtnPart');
            if (txtPattadharExtent != "" && txtAreaunderRequisition != "") {
                if (rbtnPart.checked == true && parseFloat(txtPattadharExtent) <= parseFloat(txtAreaunderRequisition)) {
                    Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                    //alert('Part Extent (Area under requisition in Acres) is less than or equal to Full Extent (Owner Extent in Acres)');
                    document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = "";
                    document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').focus();
                    e.preventDefault();
                    return false;
                }
            }
            if (document.getElementById('ContentPlaceHolder1_txtNorth').value == "") {
                //alert('Please enter North');
                Message('Error', 'Please enter North', 'error');
                document.getElementById('ContentPlaceHolder1_txtNorth').focus();
                e.preventDefault();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtNorth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNorth').value.charAt(0)) == false) {
                //alert('North First Character Should not allow Special Characters');
                Message('Error', 'North First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtNorth').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEast').value == "") {
                //alert('Please enter East');
                Message('Error', 'Please enter Phone No', 'error');
                document.getElementById('ContentPlaceHolder1_txtEast').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtEast').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtEast').value.charAt(0)) == false) {
                //alert('East First Character Should not allow Special Characters');
                Message('Error', 'Please enter Phone No', 'error');
                document.getElementById('ContentPlaceHolder1_txtEast').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtWest').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please enter South', 'error');
                document.getElementById('ContentPlaceHolder1_txtWest').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtWest').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtWest').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'South First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtWest').focus();
                return false;
            }
           
            if (document.getElementById('ContentPlaceHolder1_txtSouth').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please enter South', 'error');
                document.getElementById('ContentPlaceHolder1_txtSouth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSouth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSouth').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'South First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSouth').focus();
                return false;
            }

            //if (document.getElementById('ContentPlaceHolder1_ddlTypeEdit').value == "") {
            //    //alert('Please Select Type');
            //    Message('Error', 'Please Select Type', 'error');
            //    document.getElementById('ContentPlaceHolder1_ddlTypeEdit').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_ddlSubTypeEdit').value == "") {
            //    //alert('Please Select Sub Type');
            //    Message('Error', 'Please Select Sub Type', 'error');
            //    document.getElementById('ContentPlaceHolder1_ddlSubTypeEdit').focus();
            //    return false;
            //}
            //if (document.getElementById('ContentPlaceHolder1_txtCount').value == "") {
            //    //alert('Please enter Count');
            //    Message('Error', 'Please enter Count', 'error');
            //    document.getElementById('ContentPlaceHolder1_txtCount').focus();
            //    return false;
            //}



            debugger;
            var gvAGFinalT = document.getElementById('<%= gvTreeStructCorpDetails.ClientID %>'); //
            if (gvAGFinalT != null) {
                var gridrows = document.getElementById('<%=gvTreeStructCorpDetails.ClientID%>').rows.length;
                for (var index = 1; index < gridrows; index++) {
                    var idx = index - 1;
                    //var chkSelect = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_chkSelect_' + idx);
                    //if (chkSelect.checked == true) {
                        var txtTreesCount = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).value;
                        if (txtTreesCount == "" || txtTreesCount == null) {
                            Message('Error', 'Please Enter No. of Trees / Structures / Crops', 'error');
                            //document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).focus();
                            e.preventDefault();
                            return false;
                        }
                        //else if (txtTreesCount != "" && parseInt(txtTreesCount)==0)
                        //{
                        //    Message('Error', 'Please Enter valid No. of Trees / Structures / Crops', 'error');
                        //    //document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).focus();
                        //    e.preventDefault();
                        //    return false;
                        //}
                        //var txtremarks = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtRemarks_' + idx).value;
                        //if (txtremarks == "" || txtremarks == null) {
                        //    Message('Error', 'Please Enter Trees / Structures / Crops Remarks', 'error');
                        //    //document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtremarks_' + idx).focus();
                        //    e.preventDefault();
                        //    return false;
                        //}
                    //}


                }

            }





            debugger;
            var gridView = document.getElementById('<%= gvDocs.ClientID %>'); //gvDocs
            //var rows = gridView.getElementsByTagName("tr");
            if (gridView == null) {
                alert("Please add atleast one Document")

                e.preventDefault();
                return false;
            }
            else if (gridView != null && gridView.rows.length <= 1) {
                Message('Error', 'Please add atleast one Document', 'error');
                e.preventDefault();
                return false;
            }


            // Sub Div Start
            var rbtnlstSubDivY = document.getElementById('ContentPlaceHolder1_rbtnlstSubDiv_0');
            var rbtnlstSubDivN = document.getElementById('ContentPlaceHolder1_rbtnlstSubDiv_1');
            if (rbtnlstSubDivY.checked == true) {

                var txtSubDivNo = document.getElementById('<%= txtSubDivNo.ClientID %>').value;
                if (txtSubDivNo == "" || txtSubDivNo == null) {
                    Message('Error', 'Please Enter Sub Division No', 'error');
                    document.getElementById('<%= txtSubDivNo.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                var txtExtent = document.getElementById('<%= txtExtent.ClientID %>').value;
                if (txtExtent == "" || txtExtent == null) {
                    Message('Error', 'Please Enter Extent', 'error');
                    document.getElementById('<%= txtExtent.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtNorthB').value == "") {
                    //alert('Please enter North');
                    Message('Error', 'Please Enter North', 'error');
                    document.getElementById('ContentPlaceHolder1_txtNorthB').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtNorthB').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNorthB').value.charAt(0)) == false) {
                    //alert('North First Character Should not allow Special Characters');
                    Message('Error', 'North First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_txtNorthB').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtEastB').value == "") {
                    //alert('Please enter East');
                    Message('Error', 'Please Enter East', 'error');
                    document.getElementById('ContentPlaceHolder1_txtEastB').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtEastB').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtEastB').value.charAt(0)) == false) {
                    //alert('East First Character Should not allow Special Characters');
                    Message('Error', 'East First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_txtEastB').focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_txtWestB').value == "") {
                    //alert('Please enter South');
                    Message('Error', 'Please Enter West', 'error');
                    document.getElementById('ContentPlaceHolder1_txtWestB').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtWestB').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtWest').value.charAt(0)) == false) {
                    //alert('South First Character Should not allow Special Characters');
                    Message('Error', 'East First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_txtWestB').focus();
                    return false;
                }
                
                if (document.getElementById('ContentPlaceHolder1_txtSouthB').value == "") {
                    //alert('Please enter South');
                    Message('Error', 'Please Enter South', 'error');
                    document.getElementById('ContentPlaceHolder1_txtSouthB').focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_txtSouthB').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSouthB').value.charAt(0)) == false) {
                    //alert('South First Character Should not allow Special Characters');
                    Message('Error', 'South First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_txtSouthB').focus();
                    return false;
                }

                var flSuddivrecord = document.getElementById('<%= flSuddivrecord.ClientID %>');//.value;
                var txtSuddivrecord = document.getElementById('<%= txtSuddivrecord.ClientID %>').value;
                if ((flSuddivrecord == "" || flSuddivrecord == null || flSuddivrecord.files.length == 0) && (txtSuddivrecord == "" || txtSuddivrecord == null)) {
                    //alert("Please Select Upload Sub Division Record")
                    Message('Error', 'Please Select Upload Sub Division Record', 'error');
                    document.getElementById('<%= flSuddivrecord.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flSuddivrecord != null && flSuddivrecord.files != null && flSuddivrecord.files.length > 0 && typeof (flSuddivrecord.files) != undefined) {

                    if (flSuddivrecord.files[0].type != "application/pdf") {
                        //alert("Upload Sub Division Record File .pdf file only");
                        Message('Error', 'Upload Sub Division Record File .pdf file only', 'error');
                        document.getElementById("<%=flSuddivrecord.ClientID %>").focus();
                        return false;
                    }
                }

            }

            // Sub Division End

            // Interested Pary Start
            var rbtnlstIntPartyY = document.getElementById('ContentPlaceHolder1_rbtnlstIntParty_0');
            var rbtnlstIntPartyN = document.getElementById('ContentPlaceHolder1_rbtnlstIntParty_1');
            if (rbtnlstIntPartyY.checked == true) {

                var gridView = document.getElementById('<%= gvParty.ClientID %>'); //gvDocs
                //var rows = gridView.getElementsByTagName("tr");
                if (gridView == null) {
                    //alert("Please add atleast one Document")
                    Message('Error', 'Please add atleast one Interested Party', 'error');
                    e.preventDefault();
                    return false;
                }
                else if (gridView != null && gridView.rows.length <= 2) {
                    if (gridView.rows[1].cells[0].innerText.trim() == "No Records Found") {
                        Message('Error', 'Please add atleast one Interested Party', 'error');
                        e.preventDefault();
                        return false;
                    }
                }

            }
            // Interested Pary End
            

            // Sub Division & Claimant Start
            var rbtnlstSubdivIntPartyY = document.getElementById('ContentPlaceHolder1_rbtnlstSubdivIntParty_0');
            var rbtnlstSubdivIntPartyN = document.getElementById('ContentPlaceHolder1_rbtnlstSubdivIntParty_1');
            if (rbtnlstSubdivIntPartyY.checked == true) {

                var gridView = document.getElementById('<%= gvSIParty.ClientID %>'); //gvDocs
                //var rows = gridView.getElementsByTagName("tr");
                if (gridView == null) {
                    //alert("Please add atleast one Document")
                    Message('Error', 'Please add atleast one Sub Division & Claimant', 'error');
                    e.preventDefault();
                    return false;
                }
                else if (gridView != null && gridView.rows.length <= 2) {
                    if (gridView.rows[1].cells[0].innerText.trim() == "No Records Found") {
                        Message('Error', 'Please add atleast one Sub Division & Claimant', 'error');
                        e.preventDefault();
                        return false;
                    }
                }

            }
            // Sub Division & Claimant End


            ShowProgress();

        }









    </script>

    <script>
        function ValidateDoc(e) {
            var ddlSelecrDocName = document.getElementById('<%= ddlSelecrDocName.ClientID %>').value;
            if (ddlSelecrDocName == "" || ddlSelecrDocName == null) {
                alert("Please Select Document Type")
                document.getElementById('<%= ddlSelecrDocName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtDocNo = document.getElementById('<%= txtDocNo.ClientID %>').value;
            if (txtDocNo == "" || txtDocNo == null) {
                //alert("Please Select Document Type")
                Message('Error', 'Please enter Doc.No', 'error');
                document.getElementById('<%= txtDocNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtDocDate = document.getElementById('<%= txtDocDate.ClientID %>').value;
            if (txtDocDate == "" || txtDocDate == null) {
                //alert("Please Select Document Type")
                Message('Error', 'Please Select Doc.Date', 'error');
                //document.getElementById('<%= txtDocDate.ClientID %>').focus();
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
        function ValidateSubDiv(e) {
            var txtSubDivNo = document.getElementById('<%= txtSubDivNo.ClientID %>').value;
            if (txtSubDivNo == "" || txtSubDivNo == null) {
                Message('Error', 'Please Enter Sub Division No', 'error');
                document.getElementById('<%= txtSubDivNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtExtent = document.getElementById('<%= txtExtent.ClientID %>').value;
            if (txtExtent == "" || txtExtent == null) {
                Message('Error', 'Please Enter Extent', 'error');
                document.getElementById('<%= txtExtent.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtNorthB').value == "") {
                //alert('Please enter North');
                Message('Error', 'Please Enter North', 'error');
                document.getElementById('ContentPlaceHolder1_txtNorthB').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtNorthB').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNorthB').value.charAt(0)) == false) {
                //alert('North First Character Should not allow Special Characters');
                Message('Error', 'North First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtNorthB').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEastB').value == "") {
                //alert('Please enter East');
                Message('Error', 'Please Enter East', 'error');
                document.getElementById('ContentPlaceHolder1_txtEastB').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtEastB').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtEastB').value.charAt(0)) == false) {
                //alert('East First Character Should not allow Special Characters');
                Message('Error', 'East First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtEastB').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtWestB').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please Enter West', 'error');
                document.getElementById('ContentPlaceHolder1_txtWestB').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtWestB').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtWest').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'East First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtWestB').focus();
                return false;
            }
            
            if (document.getElementById('ContentPlaceHolder1_txtSouthB').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please Enter South', 'error');
                document.getElementById('ContentPlaceHolder1_txtSouthB').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSouthB').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSouthB').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'South First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSouthB').focus();
                return false;
            }


        }


        function ValidateParty(e) {
            var ddlCategoryP = document.getElementById('<%= ddlCategoryP.ClientID %>').value;
            if (ddlCategoryP == "" || ddlCategoryP == null) {
                Message('Error', 'Please Select Category', 'error');
                document.getElementById('<%= ddlCategoryP.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (ddlCategoryP != "" && ddlCategoryP == "99") {
                var txtOther = document.getElementById('<%= txtOther.ClientID %>').value;
                if (txtOther == "" || txtOther == null) {
                    Message('Error', 'Please enter Other Category', 'error');
                    document.getElementById('<%= txtOther.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
            }

        if (document.getElementById('ContentPlaceHolder1_txtNameP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Name', 'error');
            document.getElementById('ContentPlaceHolder1_txtNameP').focus();
            return false;
        }
        else if (document.getElementById('ContentPlaceHolder1_txtNameP').value != "" &&
        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtNameP').value.charAt(0)) == false) {
            //alert('South First Character Should not allow Special Characters');
            Message('Error', 'Name First Character Should not allow Special Characters', 'error');
            document.getElementById('ContentPlaceHolder1_txtNameP').focus();
            return false;
        }
        if (document.getElementById('ContentPlaceHolder1_txtFatherNameP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Father Name', 'error');
            document.getElementById('ContentPlaceHolder1_txtFatherNameP').focus();
            return false;
        }
        else if (document.getElementById('ContentPlaceHolder1_txtFatherNameP').value != "" &&
        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtFatherNameP').value.charAt(0)) == false) {
            //alert('South First Character Should not allow Special Characters');
            Message('Error', 'Father Name First Character Should not allow Special Characters', 'error');
            document.getElementById('ContentPlaceHolder1_txtFatherNameP').focus();
            return false;
        }

        //var txtAadharNumber = document.getElementById('ContentPlaceHolder1_txtAadharNoP').value;
        //if (document.getElementById('ContentPlaceHolder1_txtAadharNoP').value == "") {
        //    //alert('Please enter South');
        //    Message('Error', 'Please Enter Aadhaar No', 'error');
        //    document.getElementById('ContentPlaceHolder1_txtAadharNoP').focus();
        //    return false;
        //}
        //else if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
        //    alert("Please enter valid Aadhaar No");
        //    document.getElementById('ContentPlaceHolder1_txtAadharNoP').focus();
        //    e.preventDefault();
        //    return false;

        //}
        //else if (Number(txtAadharNumber.length) == 12) {

        //    if (txtAadharNumber.trim() == "000000000000" || txtAadharNumber.trim() == "111111111111" ||
        //        txtAadharNumber.trim() == "222222222222" || txtAadharNumber.trim() == "333333333333" ||
        //        txtAadharNumber.trim() == "444444444444" || txtAadharNumber.trim() == "555555555555" ||
        //        txtAadharNumber.trim() == "666666666666" || txtAadharNumber.trim() == "777777777777" ||
        //        txtAadharNumber.trim() == "888888888888" || txtAadharNumber.trim() == "999999999999") {

        //        alert("Please enter valid Aadhaar No");
        //        document.getElementById('ContentPlaceHolder1_txtAadharNoP').focus();
        //        e.preventDefault();
        //        return false;
        //    }
        //    var aadhaarresult = Aadharvalidate(txtAadharNumber);
        //    if (aadhaarresult == false) {
        //        Message('Error', 'Please enter valid Aadhaar No', 'error');
        //        e.preventDefault();
        //        return false;
        //    }

        //}

        //var Mobile = document.getElementById('ContentPlaceHolder1_txtMobileNoP').value;
        //if (document.getElementById('ContentPlaceHolder1_txtMobileNoP').value == "") {
        //    //alert('Please enter South');
        //    Message('Error', 'Please Enter Mobile No', 'error');
        //    document.getElementById('ContentPlaceHolder1_txtMobileNoP').focus();
        //    return false;
        //}
        //if (document.getElementById('ContentPlaceHolder1_txtMobileNoP').value != "") {

        //    if (Number(Mobile.length) < 10) {
        //        alert("Please enter valid Phone No");
        //        document.getElementById('ContentPlaceHolder1_txtMobileNoP').focus();
        //        return false;
        //    }

        //    if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
        //        alert("Phone No should starts with 6 or 7 or 8 or 9 only");
        //        document.getElementById('ContentPlaceHolder1_txtMobileNoP').focus();
        //        document.getElementById('ContentPlaceHolder1_txtMobileNoP').value = "";
        //        return false;
        //    }
        //}

        var gvPartyDoc = document.getElementById('<%= gvPartyDoc.ClientID %>'); //gvDocs
        debugger;
        var doccount = 0;
        if (gvPartyDoc.rows.length > 0) {

            for (var i = 0; i < gvPartyDoc.rows.length - 1; i++) {
                //var index=i-
                var lblPatta_Type = document.getElementById('ContentPlaceHolder1_gvPartyDoc_lblPatta_Type_' + i).value;
                var flUploadDocumentP = document.getElementById('ContentPlaceHolder1_gvPartyDoc_flUploadDocumentP_' + i);

                if (flUploadDocumentP.value != "") {
                    doccount = parseInt(doccount) + 1;
                }
                if (flUploadDocumentP != null && flUploadDocumentP.files != null && flUploadDocumentP.files.length > 0
                    && typeof (flUploadDocumentP.files) != undefined) {
                    if (flUploadDocumentP.files[0].type != "application/pdf") {
                        //alert("Document file .pdf file only");
                        Message('Error', 'Please Select Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }

                }
            }

            if (doccount == 0) {
                Message('Error', 'Please Select atleast one Document Name', 'error');
                e.preventDefault();
                return false;
            }

        }

        var txtRemarksObj = document.getElementById('<%= txtRemarksObj.ClientID %>').value;
        if (txtRemarksObj == "" || txtRemarksObj == null) {
            Message('Error', 'Please Enter Objections', 'error');
            document.getElementById('<%= txtRemarksObj.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        var flObj = document.getElementById('<%= flObj.ClientID %>');
            if (flObj.value == "" || flObj.value == null) {
                //alert("Please Select Document")
                Message('Error', 'Please Select Document', 'error');
                document.getElementById('<%= flObj.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flObj != null && flObj.files != null && flObj.files.length > 0 && typeof (flObj.files) != undefined) {
                if (flObj.files[0].type != "application/pdf") {
                    //alert("Document file .pdf file only");
                    Message('Error', 'Please Select Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }

            }


        }



    </script>
    <script>
        function CheckValue(e) {
            debugger;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value;
            var rbtnPart = document.getElementById('ContentPlaceHolder1_rbtnPart');
            if (rbtnPart.checked == true && parseFloat(txtPattadharExtent) <= parseFloat(txtAreaunderRequisition)) {
                Message('Error', 'Part Extent (Area under requisition in Acres) is less than Full Extent (Owner Extent in Acres)', 'error');
                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = "";
                //txtAreaunderRequisition.focus();
                e.preventDefault();
                return false;
            }
        }

        function AssignExtentValue(e) {
            debugger;
            var txtPattadharExtent = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
            var txtAreaunderRequisition = document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value;
            var rbtnPart = document.getElementById('ContentPlaceHolder1_rbtnPart');
            document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').readOnly = false;
            if (rbtnPart.checked == true) {

                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = "";

            }
            else {
                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').value = document.getElementById('ContentPlaceHolder1_txtPattadharExtent').value;
                document.getElementById('ContentPlaceHolder1_txtAreaunderRequisition').readOnly = true;
            }
        }


    </script>

    <script>

        function SIValidateParty(e) {


            debugger;

            var ddlCategoryP = document.getElementById('<%= ddlSICategoryP.ClientID %>').value;
            if (ddlCategoryP == "" || ddlCategoryP == null) {
                Message('Error', 'Please Select Category', 'error');
                document.getElementById('<%= ddlSICategoryP.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (ddlCategoryP != "" && ddlCategoryP == "99") {
                var txtOther = document.getElementById('<%= txtSIOther.ClientID %>').value;
                if (txtOther == "" || txtOther == null) {
                    Message('Error', 'Please enter Other Category', 'error');
                    document.getElementById('<%= txtSIOther.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
            }

        if (document.getElementById('ContentPlaceHolder1_txtSINameP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Name', 'error');
            document.getElementById('ContentPlaceHolder1_txtSINameP').focus();
            return false;
        }
        else if (document.getElementById('ContentPlaceHolder1_txtSINameP').value != "" &&
        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSINameP').value.charAt(0)) == false) {
            //alert('South First Character Should not allow Special Characters');
            Message('Error', 'Name First Character Should not allow Special Characters', 'error');
            document.getElementById('ContentPlaceHolder1_txtSINameP').focus();
            return false;
        }
        if (document.getElementById('ContentPlaceHolder1_txtSIFatherNameP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Father Name', 'error');
            document.getElementById('ContentPlaceHolder1_txtSIFatherNameP').focus();
            return false;
        }
        else if (document.getElementById('ContentPlaceHolder1_txtSIFatherNameP').value != "" &&
        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSIFatherNameP').value.charAt(0)) == false) {
            //alert('South First Character Should not allow Special Characters');
            Message('Error', 'Father Name First Character Should not allow Special Characters', 'error');
            document.getElementById('ContentPlaceHolder1_txtSIFatherNameP').focus();
            return false;
        }

        var txtAadharNumber = document.getElementById('ContentPlaceHolder1_txtSIAadharNoP').value;
        if (document.getElementById('ContentPlaceHolder1_txtSIAadharNoP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Aadhar No', 'error');
            document.getElementById('ContentPlaceHolder1_txtSIAadharNoP').focus();
            return false;
        }
        else if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
            alert("Please enter valid Aadhaar No");
            document.getElementById('ContentPlaceHolder1_txtSIAadharNoP').focus();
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
                document.getElementById('ContentPlaceHolder1_txtSIAadharNoP').focus();
                e.preventDefault();
                return false;
            }
            var aadhaarresult = Aadharvalidate(txtAadharNumber);
            if (aadhaarresult == false) {
                Message('Error', 'Please enter valid Aadhaar No', 'error');
                e.preventDefault();
                return false;
            }
        }

        var Mobile = document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').value;
        if (document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').value == "") {
            //alert('Please enter South');
            Message('Error', 'Please Enter Mobile No', 'error');
            document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').focus();
            return false;
        }
        if (document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').value != "") {

            if (Number(Mobile.length) < 10) {
                alert("Please enter valid Phone No");
                document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').focus();
                return false;
            }

            if (!(Mobile.charAt(0) == "9" || Mobile.charAt(0) == "8" || Mobile.charAt(0) == "7" || Mobile.charAt(0) == "6")) {
                alert("Phone No should starts with 6 or 7 or 8 or 9 only");
                document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').focus();
                document.getElementById('ContentPlaceHolder1_txtSIMobileNoP').value = "";
                return false;
            }
        }



        var txtSubDivNo = document.getElementById('<%= txtSISubdivNo.ClientID %>').value;
        if (txtSubDivNo == "" || txtSubDivNo == null) {
            Message('Error', 'Please Enter Sub Division No', 'error');
            document.getElementById('<%= txtSISubdivNo.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        var txtExtent = document.getElementById('<%= txtSIExtent.ClientID %>').value;
            if (txtExtent == "" || txtExtent == null) {
                Message('Error', 'Please Enter Extent', 'error');
                document.getElementById('<%= txtSIExtent.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtSINorth').value == "") {
                //alert('Please enter North');
                Message('Error', 'Please Enter North', 'error');
                document.getElementById('ContentPlaceHolder1_txtSINorth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSINorth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSINorth').value.charAt(0)) == false) {
                //alert('North First Character Should not allow Special Characters');
                Message('Error', 'North First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSINorth').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtSIEast').value == "") {
                //alert('Please enter East');
                Message('Error', 'Please Enter East', 'error');
                document.getElementById('ContentPlaceHolder1_txtSIEast').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSIEast').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSIEast').value.charAt(0)) == false) {
                //alert('East First Character Should not allow Special Characters');
                Message('Error', 'East First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSIEast').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_txtSIWest').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please Enter West', 'error');
                document.getElementById('ContentPlaceHolder1_txtSIWest').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSIWest').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSIWest').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'East First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSIWest').focus();
                return false;
            }
            
            if (document.getElementById('ContentPlaceHolder1_txtSISouth').value == "") {
                //alert('Please enter South');
                Message('Error', 'Please Enter South', 'error');
                document.getElementById('ContentPlaceHolder1_txtSISouth').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtSISouth').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtSISouth').value.charAt(0)) == false) {
                //alert('South First Character Should not allow Special Characters');
                Message('Error', 'South First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_txtSISouth').focus();
                return false;
            }


            var gvPartyDoc = document.getElementById('<%= gvSIPartyDoc.ClientID %>'); //gvDocs
            debugger;
            var doccount = 0;
            if (gvPartyDoc.rows.length > 0) {

                for (var i = 0; i < gvPartyDoc.rows.length - 1; i++) {
                    //var index=i-
                    var lblPatta_Type = document.getElementById('ContentPlaceHolder1_gvSIPartyDoc_lblPatta_Type_' + i).value;
                    var flUploadDocumentP = document.getElementById('ContentPlaceHolder1_gvSIPartyDoc_flUploadDocumentP_' + i);

                    if (flUploadDocumentP.value != "") {
                        doccount = parseInt(doccount) + 1;
                    }
                    if (flUploadDocumentP != null && flUploadDocumentP.files != null && flUploadDocumentP.files.length > 0
                        && typeof (flUploadDocumentP.files) != undefined) {
                        if (flUploadDocumentP.files[0].type != "application/pdf") {
                            //alert("Document file .pdf file only");
                            Message('Error', 'Please Select Document file .pdf file only', 'error');
                            e.preventDefault();
                            return false;
                        }

                    }
                }

                if (doccount == 0) {
                    Message('Error', 'Please Select atleast one Document Name', 'error');
                    e.preventDefault();
                    return false;
                }

            }




        }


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
         .frws-recods{
            background-color:#003f6f17;
            border-radius:10px;
            display:flex;
            justify-content:space-around;
            color:#00467d;
            margin:13px 0px;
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
                <h5 class="formmainheading">Appendix - IA ( Agriculture Lands ) </h5>

                <%--<asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>



                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <%-- <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control"
                                     OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>--%>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                        </asp:DropDownList>

                        <asp:Label ID="lblProjectID" runat="server"></asp:Label>

                        <asp:Label ID="lblAutoID" runat="server" Visible="false"></asp:Label>
                        <asp:Label ID="lblApp1_LAO_ID" runat="server" Visible="false"></asp:Label>
                        <%--App1_LAO_ID, --%>
                    </div>
                    <div class="col-sm-4">
                        <label>District <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div>

                    <div class="col-sm-4">
                        <label>PN ID <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPNID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPNID_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>

                </div>
           <div class="row">
                    <div class="col-md-6">
                        <div class="card-body p-4 text-center  frws-recods">
                      <div class="row">
                        <div class="col">
                          <div class="card-title fs-4 fw-semibold" data-coreui-i18n="sale">Forwarded Records :-</div>
                        </div>
                      
                      </div>
                      <div class="card-subtitle text-body-secondary"> 
                           <div class="col text-primary fs-4 fw-semibold"><asp:Label ID="lblrecordscnt" runat="server"></asp:Label> </div></div>
                    </div>
                    </div>
                    <div class="col-md-6">
                              <div class="card-body p-4 text-center  frws-recods">
                      <div class="row">
                        <div class="col">
                          <div class="card-title fs-4 fw-semibold" data-coreui-i18n="sale">Forwarded Extent(in Acres) :-</div>
                        </div>
                      
                      </div>
                      <div class="card-subtitle text-body-secondary">  <div class="col text-primary fs-4 fw-semibold"><asp:Label ID="lblrecordsext" runat="server"></asp:Label> </div></div>
                    </div>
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



                            <asp:GridView ID="gvAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblJdatatable"
                                Width="100%" OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender">

                                <Columns>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <span>

                                                <asp:CheckBox ID="chkAG" runat="server" AutoPostBack="true" OnCheckedChanged="chkAG_CheckedChanged"></asp:CheckBox>
                                                <asp:Label ID="lblApp1_LAO_AutoID" runat="server" Visible="false" Text='<%# Eval("App1_LAO_AutoID")%>'></asp:Label>
                                                <asp:Label ID="lblChildAutoID" runat="server" Visible="false" Text='<%# Eval("IDK")%>'></asp:Label>
                                                <asp:Label ID="lblIsEdited" runat="server" Visible="false" Text='<%# Eval("IsEdited")%>'></asp:Label>

                                                <asp:Label ID="lblSubdiv_Flag" runat="server" Visible="false" Text='<%# Eval("Subdiv_Flag")%>'></asp:Label>
                                                <asp:Label ID="lblInterestedParty_Flag" runat="server" Visible="false" Text='<%# Eval("InterestedParty_Flag")%>'></asp:Label>
                                                <asp:Label ID="lblSubdiv_InterestedParty_Flag" runat="server" Visible="false" Text='<%# Eval("Subdiv_InterestedParty_Flag")%>'></asp:Label>

                                                <asp:Label ID="lblApp1_Agri_Child_LAO_ID" runat="server" Visible="false" Text='<%#Eval("App1_Agri_Child_LAO_ID")%>'></asp:Label>

                                                <asp:Label ID="lblFlag" runat="server" Visible="false" Text='<%# Eval("Flag")%>'></asp:Label>

                                                <asp:Label ID="lblPattadarPassBookID" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookID")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBookName" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookName")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBook_FilePath" runat="server" Visible="false" Text='<%# Eval("PattadarPassBook_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBook_DocNo" runat="server" Visible="false" Text='<%# Eval("PattadarPassBook_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBook_DocDate" runat="server" Visible="false" Text='<%# Eval("PattadarPassBook_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblOneBID" runat="server" Visible="false" Text='<%# Eval("OneBID")%>'></asp:Label>
                                                <asp:Label ID="lblOneBName" runat="server" Visible="false" Text='<%# Eval("OneBName")%>'></asp:Label>
                                                <asp:Label ID="lblOneB_FilePath" runat="server" Visible="false" Text='<%# Eval("OneB_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblOneB_DocNo" runat="server" Visible="false" Text='<%# Eval("OneB_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblOneB_DocDate" runat="server" Visible="false" Text='<%# Eval("OneB_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblAdangalID" runat="server" Visible="false" Text='<%# Eval("AdangalID")%>'></asp:Label>
                                                <asp:Label ID="lblAdangal_FilePath" runat="server" Visible="false" Text='<%# Eval("Adangal_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblAdangalName" runat="server" Visible="false" Text='<%# Eval("AdangalName")%>'></asp:Label>
                                                <asp:Label ID="lblAdangal_DocNo" runat="server" Visible="false" Text='<%# Eval("Adangal_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblAdangal_DocDate" runat="server" Visible="false" Text='<%# Eval("Adangal_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblDFormPattaID" runat="server" Visible="false" Text='<%# Eval("DFormPattaID")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPatta_FilePath" runat="server" Visible="false" Text='<%# Eval("DFormPatta_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPattaName" runat="server" Visible="false" Text='<%# Eval("DFormPattaName")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPatta_DocNo" runat="server" Visible="false" Text='<%# Eval("DFormPatta_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPatta_DocDate" runat="server" Visible="false" Text='<%# Eval("DFormPatta_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblECID" runat="server" Visible="false" Text='<%# Eval("ECID")%>'></asp:Label>
                                                <asp:Label ID="lblEC_FilePath" runat="server" Visible="false" Text='<%# Eval("EC_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblECName" runat="server" Visible="false" Text='<%# Eval("ECName")%>'></asp:Label>
                                                <asp:Label ID="lblEC_DocNo" runat="server" Visible="false" Text='<%# Eval("EC_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblEC_DocDate" runat="server" Visible="false" Text='<%# Eval("EC_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblRegistrationDocumentID" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentID")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("RegistrationDocument_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocumentName" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentName")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocument_DocNo" runat="server" Visible="false" Text='<%# Eval("RegistrationDocument_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocument_DocDate" runat="server" Visible="false" Text='<%# Eval("RegistrationDocument_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblLinkDocumentID" runat="server" Visible="false" Text='<%# Eval("LinkDocumentID")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("LinkDocument_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocumentName" runat="server" Visible="false" Text='<%# Eval("LinkDocumentName")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocument_DocNo" runat="server" Visible="false" Text='<%# Eval("LinkDocument_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocument_DocDate" runat="server" Visible="false" Text='<%# Eval("LinkDocument_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblWillID" runat="server" Visible="false" Text='<%# Eval("WillID")%>'></asp:Label>
                                                <asp:Label ID="lblWill_FilePath" runat="server" Visible="false" Text='<%# Eval("Will_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblWillName" runat="server" Visible="false" Text='<%# Eval("WillName")%>'></asp:Label>
                                                <asp:Label ID="lblWill_DocNo" runat="server" Visible="false" Text='<%# Eval("Will_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblWill_DocDate" runat="server" Visible="false" Text='<%# Eval("Will_DocDate")%>'></asp:Label>

                                                <asp:Label ID="lblFamilyMemberCertificateID" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateID")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificate_FilePath" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificate_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificateName" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateName")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificate_DocNo" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificate_DocNo")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificate_DocDate" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificate_DocDate")%>'></asp:Label>





                                                <%--PattadarPassBookID	PattadarPassBook_FilePath	OneBID	OneB_FilePath	AdangalID	Adangal_FilePath	DFormPattaID	
                                                DFormPatta_FilePath	ECID	EC_FilePath	RegistrationDocumentID	RegistrationDocument_FilePath	
                                                LinkDocumentID	LinkDocument_FilePath	WillID	Will_FilePath	FamilyMemberCertificateID	FamilyMemberCertificate_FilePath
                                                PattadarPassBookName	OneBName	AdangalName	DFormPattaName	ECName	RegistrationDocumentName	LinkDocumentName	
                                                    WillName	FamilyMemberCertificateName 
                                                    
                                                --%>


                                                
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="30">
                                        <ItemTemplate>
                                            <span>
                                                <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="30px"></ItemStyle>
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
                                    <%--,[ClasificationLand],B.[Description]--%>
                                    <asp:TemplateField HeaderText="Classification<br> of Land" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Land Type" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="100" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                            <asp:Label ID="lblLandType" runat="server" Width="100" Text='<%#Eval("LandType") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Khatha No" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKhathaNo" runat="server" Width="120" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Aadhar No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the<br> Land Owner" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="120" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/Husband Name" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="140" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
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
                                    <asp:TemplateField HeaderText="No.of Trees" ItemStyle-Width="90">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="90" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%-- <asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No.of Structures" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>


                    <div id="divDeatilsEdit" runat="server">

                        <div class="row" style="margin-top: 10px">
                            <div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>

                                <asp:DropDownList ID="ddlMandalNew" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandalNew_SelectedIndexChanged">
                                </asp:DropDownList>

                                <asp:Label ID="lblChildAutoIDEdit" runat="server" Visible="false"></asp:Label>

                                <asp:Label ID="lblApp1_Agri_Child_LAO_IDEdit" runat="server" Visible="false"></asp:Label>

                                <asp:Label ID="lblIsEdited" runat="server" Visible="false"></asp:Label>

                                <asp:Label ID="lblFlagEdit" runat="server" Visible="false"></asp:Label>

                                <asp:Label ID="lblSubdiv_Flag" runat="server" Visible="false"></asp:Label>
                                <asp:Label ID="lblInterestedParty_Flag" runat="server" Visible="false"></asp:Label>
                                <asp:Label ID="lblSubdiv_InterestedParty_Flag" runat="server" Visible="false"></asp:Label>

                            </div>
                            <div class="col-sm-4">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillageNew" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>RSR Survey No. <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" MaxLength="15" runat="server" autocomplete="off"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>RSR Total Extent in Acres <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRExtent" CssClass="form-control" MaxLength="7" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                    TargetControlID="txtRSRExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>RSR Sub Division <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSubDivisionNew" CssClass="form-control" runat="server" autocomplete="off"></asp:TextBox>
                            </div>

                            <div class="col-sm-4">
                                <label>RSR Sub Division Extent(acres) <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRSRSubDivExtent" CssClass="form-control" MaxLength="7" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender4" runat="server" Enabled="True"
                                    TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>

                            <div class="col-sm-4">
                                <label>Classification of Land <span style="color: red">*</span>:</label>
                                <%--<asp:DropDownList ID="ddlLandClassification" Enabled="false" CssClass="form-control" runat="server"></asp:DropDownList>--%>

                                <asp:TextBox ID="txtLandClassification" CssClass="form-control" runat="server" autocomplete="off"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>Land Type <span style="color: red">*</span>:</label>
                                <%--<asp:DropDownList ID="ddlLandType" Enabled="false" CssClass="form-control" runat="server"></asp:DropDownList>--%>

                                <asp:TextBox ID="txtLandType" CssClass="form-control" runat="server" autocomplete="off"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>Khatha No :</label>
                                <asp:TextBox ID="txtKhathaNo" CssClass="form-control" MaxLength="15" runat="server" autocomplete="off"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>Aadhar No :</label>
                                <asp:TextBox ID="txtAadharNo" CssClass="form-control" MaxLength="12" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender6" runat="server" Enabled="True"
                                    TargetControlID="txtAadharNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Name of the Land Owner <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtPattadharName" CssClass="form-control" MaxLength="50" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender9" runat="server" Enabled="True"
                                    TargetControlID="txtPattadharName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Father/Husband Name <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtFatherName" CssClass="form-control" MaxLength="50" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender10" runat="server" Enabled="True"
                                    TargetControlID="txtFatherName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Phone No :</label>
                                <asp:TextBox ID="txtPhoneNo" CssClass="form-control" MaxLength="10" runat="server" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                                    TargetControlID="txtPhoneNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Owner Extent in Acres <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtPattadharExtent" CssClass="form-control" autocomplete="off" onblur="AssignExtentValue(event)" MaxLength="7" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender8" runat="server" Enabled="True"
                                    TargetControlID="txtPattadharExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Extent Selection <span style="color: red">*</span>:</label><br />
                                <%-- <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" />
                                &nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" />--%>

                                <asp:RadioButton ID="rbtnFull" runat="server" GroupName="A" Text="&nbsp;Full" AutoPostBack="true" OnCheckedChanged="rbtnFull_CheckedChanged" />
                                &nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:RadioButton ID="rbtnPart" runat="server" GroupName="A" Text="&nbsp;Part" AutoPostBack="true" OnCheckedChanged="rbtnPart_CheckedChanged" />

                            </div>
                            <div class="col-sm-4">
                                <label>Area under requisition(in Acres) <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtAreaunderRequisition" CssClass="form-control" autocomplete="off" onblur="CheckValue(CheckValue)" MaxLength="7" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                    TargetControlID="txtAreaunderRequisition" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                             <div class="col-sm-4">
                                <label>North <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtNorth" runat="server" CssClass="form-control" MaxLength="50" autocomplete="off"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>East <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtEast" runat="server" CssClass="form-control" MaxLength="50" autocomplete="off"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>West <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtWest" runat="server" CssClass="form-control" MaxLength="50" autocomplete="off"></asp:TextBox>
                            </div>
                           
                            <div class="col-sm-4">
                                <label>South <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtSouth" runat="server" CssClass="form-control" MaxLength="50" autocomplete="off"></asp:TextBox>

                                <asp:TextBox ID="txtAGLandArea" runat="server" Visible="false" MaxLength="5" CssClass="form-control">
                                    
                                </asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>No. of Trees :</label>
                                <asp:TextBox ID="txtTreesCount" runat="server" CssClass="form-control" MaxLength="5" autocomplete="off"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender15" runat="server" Enabled="True"
                                    TargetControlID="txtTreesCount" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                                <%--<asp:DropDownList ID="ddlTypeEdit" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlTypeEdit_SelectedIndexChanged"
                                     >
                                </asp:DropDownList>--%>
                            </div>
                            <%--<div class="col-sm-4">
                                <label>Sub Type :</label>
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
                                <asp:TextBox ID="txtCount" runat="server" CssClass="form-control" MaxLength="5" autocomplete="off"></asp:TextBox>


                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1478" runat="server" Enabled="True"
                                    TargetControlID="txtCount" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>


                            </div>


                        </div>

                    </div>

                    <div id="divTrees" runat="server">
                        <h5 class="formmainheading">Trees, Structures and Crops Details </h5>

                        <div class="row">

                                <%--Unique_Rowid,NameOfPattadhar,AadharNo,Father_HusbandName,RSR_SubDivision,Extent,Structures,Type_of_Structure,Dateofreceived,Status,TreesCount,TableName--%>
                                <div class="outer-wrapper" id="divAGData">

                                    <asp:GridView ID="gvTreeStructCorpDetails" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                        Width="100%" EmptyDataText="No Data Found">

                                        <Columns>
                                            <%--<asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                <ItemTemplate>
                                                    <span>
                                                        <asp:CheckBox ID="chkSelect" runat="server"></asp:CheckBox>
                                                       
                                                      


                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                            </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="40px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Name of the<br> Farmer" ItemStyle-Width="150" Visible="false">
                                                <ItemTemplate>
                                                     <asp:Label ID="lblUnique_Rowid" runat="server" Visible="false" Text='<%# Eval("Unique_Rowid")%>'></asp:Label>
                                                    <asp:Label ID="lblNameOfPattadhar" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="80" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAadharNo" runat="server" Width="80" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Survey No" ItemStyle-Width="50" ItemStyle-HorizontalAlign="Right" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSR_SubDivision" runat="server" Width="50" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>


                                            <asp:TemplateField HeaderText="Extent in Acres<br>under PN" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExtent" runat="server" Width="90" Text='<%#Eval("Extent") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Category of Trees / Structures / Crops" >
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStructures" runat="server"  Text='<%#Eval("Structures") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Type of Trees / Structures / Crops">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblType_of_Structure" runat="server"  Text='<%#Eval("Type_of_Structure") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="No. of Trees / Structures / Crops" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTreesCount" CssClass="form-control" runat="server"  Text='<%#Eval("TreesCount") %>'></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                        TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Received" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateofreceived" runat="server" Width="100" Text='<%#Eval("Dateofreceived") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Forwarded" ItemStyle-Width="70" Visible="false">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateofForward" runat="server" Width="70" Text='<%#Eval("DateofForward") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%--<asp:TemplateField HeaderText="Status" ItemStyle-Width="100">
                                    <ItemTemplate>
                                        <asp:Label ID="lblStatus" runat="server" Width="100" Text='<%#Eval("Status") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="Remarks" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRemarks" CssClass="form-control" runat="server" Width="150"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            
                                        </Columns>
                                    </asp:GridView>

                                </div>

                            </div>

                    </div>






                    <div class="row" id="divDocs" runat="server">
                        <div class="col-sm-3">
                            <label>Select Document Type <span style="color: red">*</span>:</label>

                            <asp:DropDownList ID="ddlSelecrDocName" runat="server" CssClass="form-control">
                            </asp:DropDownList>
                        </div>

                        <div class="col-sm-3">
                            <label>Doc.No <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtDocNo" CssClass="form-control" MaxLength="7" runat="server" autocomplete="off"></asp:TextBox>
                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender14" runat="server" Enabled="True"
                                TargetControlID="txtDocNo" ValidChars="0123456789/">
                            </ajax:FilteredTextBoxExtender>
                        </div>
                        <div class="col-sm-3">
                            <label>Doc.Date <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtDocDate" CssClass="form-control dtp" onkeypress="return false;" autocomplete="off" runat="server"></asp:TextBox>

                        </div>
                        <div class="col-sm-3">
                            <label>&nbsp;&nbsp;&nbsp;&nbsp;</label><br />
                            <asp:FileUpload ID="flDoc" runat="server"></asp:FileUpload>
                        </div>

                        <div class="col-sm-3"></div>
                        <div class="col-sm-3"></div>
                        <div class="col-sm-3"></div>

                        <div class="col-sm-3 float-end" style="margin-bottom: 15px">

                            <asp:Button ID="btnUpload" runat="server" class="btn btn-primary" Text="Add" OnClick="btnUpload_Click" OnClientClick="return ValidateDoc(event);" />

                        </div>


                        <asp:GridView ID="gvDocs" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found" CssClass="table table-bordered table-hover"
                            Width="100%" OnRowDataBound="gvDocs_RowDataBound">

                            <Columns>
                                <asp:TemplateField HeaderText="S.No." ItemStyle-Width="100">
                                    <ItemTemplate>
                                        <span>
                                            <%# Container.DataItemIndex+1 %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Document Name">

                                    <ItemTemplate>
                                        <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("DocName") %>'></asp:Label>
                                        <asp:Label ID="lblDocID" Visible="false" runat="server" Text='<%#Eval("DocID") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.No">

                                    <ItemTemplate>
                                        <asp:Label ID="lblDocNo" runat="server" Text='<%#Eval("DocNo") %>'></asp:Label>

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.Date">

                                    <ItemTemplate>
                                        <asp:Label ID="lblDocDate" runat="server" Text='<%#Eval("DocDate") %>'></asp:Label>

                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField ItemStyle-Width="250">

                                    <ItemTemplate>

                                        <asp:Label ID="lblDocPath" Visible="false" runat="server" Text='<%#Eval("DocPath") %>'></asp:Label>

                                        <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField ItemStyle-Width="150">

                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this Document?');" OnClick="DeleteDocDetails" CssClass="btn btn-danger"
                                            Text="Delete"></asp:LinkButton>
                                    </ItemTemplate>

                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>


                    </div>



                    <div id="divSubDivInterested" runat="server">


                        <asp:UpdatePanel ID="up1" runat="server">
                            <ContentTemplate>

                                <%-- <asp:RadioButtonList ID="rbtnlstSubDiv" runat="server" RepeatDirection="Horizontal" AutoPostBack="true"
                                    OnSelectedIndexChanged="rbtnlstSubDiv_SelectedIndexChanged">
                                    <asp:ListItem Value="N" Selected="True" style="margin-right: 20px;">No</asp:ListItem>
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                </asp:RadioButtonList>
                                <div style="font-weight: bold; padding: 3px; height: 35px; vertical-align: middle; width: 100%; text-align: center; color: #fff; background: #2c587e;">
                                    Add Sub Division Record
                                </div>--%>

                                <div class="add_divs">
                                    <div class="row">
                                        <div class="col-md-4" style="text-align: left">
                                            <div style="line-height: 30px">
                                                &nbsp; Add Sub Division Record
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <asp:RadioButtonList ID="rbtnlstSubDiv" runat="server" RepeatDirection="Horizontal" AutoPostBack="true"
                                                OnSelectedIndexChanged="rbtnlstSubDiv_SelectedIndexChanged">
                                                <asp:ListItem Value="Y" style="margin-right: 20px;">Yes</asp:ListItem>
                                                <asp:ListItem Value="N" Selected="True">No</asp:ListItem>

                                            </asp:RadioButtonList>
                                        </div>
                                    </div>
                                </div>

                                <div id="divSubDivision" runat="server">

                                    <div class="row">





                                        <div class="col-sm-4">
                                            <label>Sub Division No :</label>

                                            <asp:TextBox ID="txtSubDivNo" runat="server" CssClass="form-control" MaxLength="15" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-4">
                                            <label>Extent :</label>
                                            <asp:TextBox ID="txtExtent" runat="server" CssClass="form-control" MaxLength="10" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                TargetControlID="txtExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>


                                    </div>

                                    <div class="row">
                                        <h6>Boundaries : </h6>
                                        <div class="col-sm-3">
                                            <label>North :</label>

                                            <asp:TextBox ID="txtNorthB" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>East :</label>

                                            <asp:TextBox ID="txtEastB" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>West :</label>

                                            <asp:TextBox ID="txtWestB" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        
                                        <div class="col-sm-3">
                                            <label>South :</label>

                                            <asp:TextBox ID="txtSouthB" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Sub Division Record :</label>

                                            <asp:FileUpload ID="flSuddivrecord"  runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                                            <asp:HiddenField ID="txtSuddivrecord" runat="server" />


                                            <asp:HyperLink ID="hlSuddivrecord" Target="_blank" CssClass="btn btn-primary" runat="server" 
                                                Visible="false" style="float:left">View / Download</asp:HyperLink>
                                        </div>

                                    </div>


                                </div>

                                <%--<asp:RadioButtonList ID="rbtnlstIntParty" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstIntParty_SelectedIndexChanged">
                                    <asp:ListItem Value="N" Selected="True" style="margin-right: 20px;">No</asp:ListItem>
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                </asp:RadioButtonList>
                                <div style="font-weight: bold; padding: 3px; height: 35px; vertical-align: middle; width: 100%; text-align: center; color: #fff; background: #2c587e;">
                                    Add Interested Party
                                </div>--%>
                                <div class="add_divs">
                                    <div class="row">
                                        <div class="col-md-4" style="text-align: left">
                                            <div style="line-height: 30px">
                                                &nbsp; Add Interested Party
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <asp:RadioButtonList ID="rbtnlstIntParty" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstIntParty_SelectedIndexChanged">
                                                <asp:ListItem Value="Y" style="margin-right: 20px;">Yes</asp:ListItem>
                                                <asp:ListItem Value="N" Selected="True">No</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </div>
                                    </div>
                                </div>

                                <div id="divInterestedParty" runat="server">

                                    <div class="row">
                                        <div class="col-sm-3">
                                            <label>Category <span style="color: red">*</span>:</label>

                                            <asp:DropDownList ID="ddlCategoryP" runat="server" CssClass="form-control" AutoPostBack="true"
                                                OnSelectedIndexChanged="ddlCategoryP_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            <asp:TextBox ID="txtOther" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Name <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtNameP" runat="server" CssClass="form-control" MaxLength="200" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender11" runat="server" Enabled="True"
                                                TargetControlID="txtNameP" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Father Name <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtFatherNameP" runat="server" CssClass="form-control" MaxLength="200" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                TargetControlID="txtFatherNameP" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Aadhar No :</label>

                                            <asp:TextBox ID="txtAadharNoP" runat="server" CssClass="form-control" MaxLength="12" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                TargetControlID="txtAadharNoP" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Mobile No :</label>

                                            <asp:TextBox ID="txtMobileNoP" runat="server" CssClass="form-control" MaxLength="10" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender5" runat="server" Enabled="True"
                                                TargetControlID="txtMobileNoP" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <%-- <div class="col-sm-3">
                                <label>Upload Document Type <span style="color: red">*</span>:</label>

                                <asp:DropDownList ID="ddlUploadDocumentP" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                            </div>

                           
                            <div class="col-sm-3">
                                <label>(.pdf only) <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flUploadDocumentP" runat="server"></asp:FileUpload>
                            </div>--%>
                                    </div>

                                    <div class="row">

                                        <asp:GridView ID="gvPartyDoc" runat="server" AutoGenerateColumns="false" ShowHeaderWhenEmpty="true"
                                            CssClass="table table-bordered table-hover" Width="100%">

                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No." ItemStyle-Width="50">
                                                    <ItemTemplate>
                                                        <span>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Document Name">

                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPatta_Type" runat="server" Text='<%#Eval("Patta_Type") %>'></asp:Label>
                                                        <asp:Label ID="lblid" Visible="false" runat="server" Text='<%#Eval("id") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="(.pdf only)" ItemStyle-Width="550">

                                                    <ItemTemplate>

                                                        <asp:FileUpload ID="flUploadDocumentP" runat="server"></asp:FileUpload>

                                                        <%--<asp:Label ID="lblDocPath" Visible="false" runat="server" Text='<%#Eval("Path") %>'></asp:Label>

                                            <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>




                                            </Columns>
                                        </asp:GridView>




                                    </div>

                                    <div class="row">




                                        <div class="col-sm-6">
                                            <label>Objections <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtRemarksObj" TextMode="MultiLine" Rows="1" runat="server" MaxLength="200" CssClass="form-control" autocomplete="off">
                                            </asp:TextBox>
                                        </div>

                                        <div class="col-sm-4">
                                            <label>Upload Support Document(.pdf only) <span style="color: red">*</span> : </label>
                                            <asp:FileUpload ID="flObj" runat="server" CssClass="form-control"></asp:FileUpload>
                                        </div>

                                    </div>


                                    <div class="row">
                                        <div class="col-sm-4">
                                        </div>
                                        <div class="col-sm-4">
                                        </div>
                                        <div class="col-sm-4">
                                            <span style="float: right; margin-bottom: 15px">
                                                <asp:Button ID="btnAddParty" runat="server" class="btn btn-primary" Text="Add"
                                                    OnClientClick="return ValidateParty(event);" OnClick="btnAddParty_Click" />

                                            </span>
                                        </div>
                                    </div>

                                    <div class="row">

                                        <div class="outer-wrapper">

                                            <asp:GridView ID="gvParty" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                                ShowHeaderWhenEmpty="true" CssClass="table table-bordered table-hover"
                                                Width="100%" OnRowDataBound="gvParty_RowDataBound">
                                                <%-- Agri_LAO_ChildID,CategoryID,OtherCategory,Name,FatherName,AadhaarNo,MobileNo,Doc_TypeID,Doc_Path,Remarks,Remarks_Doc_Path--%>
                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No." ItemStyle-Width="50">
                                                        <ItemTemplate>
                                                            <span>
                                                                <%# Container.DataItemIndex+1 %>
                                                            </span>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Category" ItemStyle-Width="120">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblCategory" runat="server" Width="120" Text='<%#Eval("Category") %>'></asp:Label>
                                                            <asp:Label ID="lblCategoryID" runat="server" Visible="false" Text='<%#Eval("CategoryID") %>'></asp:Label>
                                                            <asp:Label ID="lblOtherCategory" runat="server" Visible="false" Text='<%#Eval("OtherCategory") %>'></asp:Label>

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Name" ItemStyle-Width="120">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblName" Width="150" runat="server" Text='<%#Eval("Name") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Father Name">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblFatherName" Width="150" runat="server" Text='<%#Eval("FatherName") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Aadhar No">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAadharNo" Width="120" runat="server" Text='<%#Eval("AadhaarNo") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="Mobile No">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblMobileNo" Width="100" runat="server" Text='<%#Eval("MobileNo") %>'></asp:Label>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <%--<asp:TemplateField HeaderText="Document Name" Visible="false">
                                        
                                        <ItemTemplate>
                                            <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("DocName") %>'></asp:Label>
                                            <asp:Label ID="lblDocID" Visible="false" runat="server" Text='<%#Eval("Doc_TypeID") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                                    <asp:TemplateField HeaderText="Objections">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRemarks" Width="150" runat="server" Text='<%#Eval("Remarks") %>'></asp:Label>

                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField ItemStyle-Width="172" Visible="false">

                                                        <ItemTemplate>

                                                            <%--<asp:Label ID="lblDocPath" runat="server" Text='<%#Eval("Doc_Path") %>'></asp:Label>--%>

                                                            <%--<asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField ItemStyle-Width="172" Visible="false">

                                                        <ItemTemplate>

                                                            <asp:Label ID="lblSupportDocPath" runat="server" Text='<%#Eval("Remarks_Doc_Path") %>'></asp:Label>

                                                            <%--<asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <%--PattadarPassBookID	PattadarPassBook	PattadarPassBook_FilePath	OneBID	OneB	OneB_FilePath	AdangalID	Adangal	Adangal_FilePath	
DFormPattaID	DFormPatta	DFormPatta_FilePath	ECID	EC	EC_FilePath	RegistrationDocumentID	RegistrationDocument	RegistrationDocument_FilePath	
LinkDocumentID	LinkDocumentID	LinkDocument_FilePath	WillID	Will	Will_FilePath	FamilyMemberCertificateID	FamilyMemberCertificate	FamilyMemberCertificate_FilePath
                                        
                                                    --%>

                                                    <asp:TemplateField ItemStyle-Width="200" HeaderText="Pattadar Pass Book">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPattadarPassBook_FilePath" Width="200" Visible="false" runat="server" Text='<%#Eval("PattadarPassBook_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblPattadarPassBookID" runat="server" Visible="false" Text='<%#Eval("PattadarPassBookID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlPattadarPassBookDocView" Width="200" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="1B">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblOneB_FilePath" runat="server" Visible="false" Text='<%#Eval("OneB_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblOneBID" runat="server" Visible="false" Text='<%#Eval("OneBID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlOneBDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Adangal">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAdangal_FilePath" runat="server" Visible="false" Text='<%#Eval("Adangal_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblAdangalID" runat="server" Visible="false" Text='<%#Eval("AdangalID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlAdangalDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="D Form Patta">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDFormPatta_FilePath" runat="server" Visible="false" Text='<%#Eval("DFormPatta_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblDFormPattaID" runat="server" Visible="false" Text='<%#Eval("DFormPattaID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlDFormDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>



                                                    <asp:TemplateField HeaderStyle-Width="200" HeaderText="EC">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblEC_FilePath" runat="server" Visible="false" Text='<%#Eval("EC_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblECID" runat="server" Visible="false" Text='<%#Eval("ECID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlECDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Registration Document">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRegistrationDocument_FilePath" runat="server" Visible="false" Text='<%#Eval("RegistrationDocument_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblRegistrationDocumentID" runat="server" Visible="false" Text='<%#Eval("RegistrationDocumentID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlRegDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Link Document">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblLinkDocument_FilePath" runat="server" Visible="false" Text='<%#Eval("LinkDocument_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblLinkDocumentID" runat="server" Visible="false" Text='<%#Eval("LinkDocumentID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlLinkDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Will">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblWill_FilePath" runat="server" Visible="false" Text='<%#Eval("Will_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblWillID" runat="server" Visible="false" Text='<%#Eval("WillID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlWillDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Family Member Certificate">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblFamilyMemberCertificate_FilePath" runat="server" Visible="false" Text='<%#Eval("FamilyMemberCertificate_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblFamilyMemberCertificateID" runat="server" Visible="false" Text='<%#Eval("FamilyMemberCertificateID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlFamilyDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="60">

                                                        <ItemTemplate>
                                                            <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');"
                                                                OnClick="DeleteParty" CssClass="btn btn-danger"
                                                                Text="Delete"></asp:LinkButton>
                                                        </ItemTemplate>

                                                    </asp:TemplateField>
                                                </Columns>
                                            </asp:GridView>

                                        </div>

                                    </div>



                                </div>


                                <%-- <asp:RadioButtonList ID="rbtnlstSubdivIntParty" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstSubdivIntParty_SelectedIndexChanged">
                                    <asp:ListItem Value="N" Selected="True" style="margin-right: 20px;">No</asp:ListItem>
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                </asp:RadioButtonList>
                                <div style="font-weight: bold; padding: 3px; margin-bottom: 10px; height: 35px; vertical-align: middle; width: 100%; text-align: center; color: #fff; background: #2c587e;">
                                    Add Sub Division & Claimant
                                </div>--%>

                                <div class="add_divs">
                                    <div class="row">
                                        <div class="col-md-4" style="text-align: left">
                                            <div style="line-height: 30px">
                                                &nbsp; Add Sub Division & Claimant
                                            </div>
                                        </div>
                                        <div class="col-md-2">
                                            <asp:RadioButtonList ID="rbtnlstSubdivIntParty" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstSubdivIntParty_SelectedIndexChanged">
                                                <asp:ListItem Value="Y" style="margin-right: 20px;">Yes</asp:ListItem>
                                                <asp:ListItem Value="N" Selected="True">No</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </div>

                                    </div>
                                </div>

                                <div id="divSubdivInterestedParty" runat="server">



                                    <div class="row">


                                        <div class="col-sm-3">
                                            <label>Category <span style="color: red">*</span>:</label>

                                            <asp:DropDownList ID="ddlSICategoryP" runat="server" CssClass="form-control" AutoPostBack="true"
                                                OnSelectedIndexChanged="ddlSICategoryP_SelectedIndexChanged">
                                            </asp:DropDownList>
                                            <asp:TextBox ID="txtSIOther" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Name <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSINameP" runat="server" CssClass="form-control" MaxLength="200" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender16" runat="server" Enabled="True"
                                                TargetControlID="txtSINameP" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Father/Husband Name <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSIFatherNameP" runat="server" CssClass="form-control" MaxLength="200" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                                                TargetControlID="txtSIFatherNameP" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Aadhar No <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSIAadharNoP" runat="server" CssClass="form-control" MaxLength="12" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender18" runat="server" Enabled="True"
                                                TargetControlID="txtSIAadharNoP" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Mobile No <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSIMobileNoP" runat="server" CssClass="form-control" MaxLength="10" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender19" runat="server" Enabled="True"
                                                TargetControlID="txtSIMobileNoP" ValidChars="0123456789">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Sub Division No <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSISubdivNo" runat="server" CssClass="form-control" MaxLength="15" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>Extent <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtSIExtent" runat="server" CssClass="form-control" MaxLength="10" autocomplete="off">
                                            </asp:TextBox>
                                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender20" runat="server" Enabled="True"
                                                TargetControlID="txtExtent" ValidChars="0123456789.">
                                            </ajax:FilteredTextBoxExtender>
                                        </div>


                                    </div>



                                    <div class="row">
                                        <h6>Boundaries : </h6>
                                        <div class="col-sm-3">
                                            <label>North <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSINorth" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>East <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSIEast" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        <div class="col-sm-3">
                                            <label>West <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSIWest" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>
                                        
                                        <div class="col-sm-3">
                                            <label>South <span style="color: red">*</span>:</label>

                                            <asp:TextBox ID="txtSISouth" runat="server" CssClass="form-control" MaxLength="75" autocomplete="off">
                                            </asp:TextBox>
                                        </div>


                                    </div>





                                    <div class="row">
                                        
                                            <asp:GridView ID="gvSIPartyDoc" runat="server" AutoGenerateColumns="false" ShowHeaderWhenEmpty="true"
                                            CssClass="table table-bordered table-hover" Width="100%">

                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No." ItemStyle-Width="50">
                                                    <ItemTemplate>
                                                        <span>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Document Name">

                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPatta_Type" runat="server" Text='<%#Eval("Patta_Type") %>'></asp:Label>
                                                        <asp:Label ID="lblid" Visible="false" runat="server" Text='<%#Eval("id") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField ItemStyle-Width="250" HeaderText="(.pdf only)">

                                                    <ItemTemplate>

                                                        <asp:FileUpload ID="flUploadDocumentP" runat="server"></asp:FileUpload>

                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                            </Columns>
                                        </asp:GridView>

                                       


                                    </div>






                                    <div class="row">
                                        <div class="col-sm-4">
                                        </div>
                                        <div class="col-sm-4">
                                        </div>
                                        <div class="col-sm-4">
                                            <span style="float: right; margin-bottom: 10px">
                                                <asp:Button ID="btnSIAddParty" runat="server" class="btn btn-primary" Text="Add"
                                                    OnClientClick="return SIValidateParty(event);" OnClick="btnSIAddParty_Click" />

                                            </span>
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="outer-wrapper">
                                        <asp:GridView ID="gvSIParty" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                            ShowHeaderWhenEmpty="true" CssClass="table table-bordered table-hover"
                                            Width="100%" OnRowDataBound="gvSIParty_RowDataBound">
                                            <%-- CategoryID	OtherCategory	RSR_SubDivision	RSR_SubDivisionExtent	AadharNo	Mobile_Number	NameOfPattadhar	Father_HusbandName	East	West	North	South	
PattadarPassBookID	PattadarPassBook_FilePath	OneBID	OneB_FilePath	AdangalID	Adangal_FilePath	DFormPattaID	DFormPatta_FilePath	ECID	EC_FilePath	
RegistrationDocumentID	RegistrationDocument_FilePath	LinkDocumentID	LinkDocument_FilePath	WillID	Will_FilePath	
FamilyMemberCertificateID	FamilyMemberCertificate_FilePath--%>
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No." ItemStyle-Width="50">
                                                    <ItemTemplate>
                                                        <span>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Category">

                                                    <ItemTemplate>
                                                        <asp:Label ID="lblCategory" runat="server" Text='<%#Eval("Category") %>'></asp:Label>
                                                        <asp:Label ID="lblCategoryID" runat="server" Visible="false" Text='<%#Eval("CategoryID") %>'></asp:Label>
                                                        <asp:Label ID="lblOtherCategory" runat="server" Visible="false" Text='<%#Eval("OtherCategory") %>'></asp:Label>

                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Name">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblName" runat="server" Text='<%#Eval("Name") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Father/Husband Name">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblFatherName" runat="server" Text='<%#Eval("FatherName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Aadhar No" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblAadharNo" runat="server" Text='<%#Eval("AadhaarNo") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Mobile No" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblMobileNo" runat="server" Text='<%#Eval("MobileNo") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Sub Division No">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblSub_DivisionNo" runat="server" Text='<%#Eval("Sub_DivisionNo") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Extent">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblExtent" runat="server" Text='<%#Eval("Extent") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="North">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="East">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblEast" runat="server" Text='<%#Eval("East") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="West">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblWest" runat="server" Text='<%#Eval("West") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                               
                                                <asp:TemplateField HeaderText="South">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                 <asp:TemplateField ItemStyle-Width="200" HeaderText="Pattadar Pass Book">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblPattadarPassBook_FilePath" Width="200" Visible="false" runat="server" Text='<%#Eval("PattadarPassBook_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblPattadarPassBookID" runat="server" Visible="false" Text='<%#Eval("PattadarPassBookID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlPattadarPassBookDocView" Width="200" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="1B">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblOneB_FilePath" runat="server" Visible="false" Text='<%#Eval("OneB_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblOneBID" runat="server" Visible="false" Text='<%#Eval("OneBID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlOneBDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Adangal">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblAdangal_FilePath" runat="server" Visible="false" Text='<%#Eval("Adangal_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblAdangalID" runat="server" Visible="false" Text='<%#Eval("AdangalID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlAdangalDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="D Form Patta">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblDFormPatta_FilePath" runat="server" Visible="false" Text='<%#Eval("DFormPatta_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblDFormPattaID" runat="server" Visible="false" Text='<%#Eval("DFormPattaID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlDFormDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>



                                                    <asp:TemplateField HeaderStyle-Width="200" HeaderText="EC">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblEC_FilePath" runat="server" Visible="false" Text='<%#Eval("EC_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblECID" runat="server" Visible="false" Text='<%#Eval("ECID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlECDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Registration Document">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblRegistrationDocument_FilePath" runat="server" Visible="false" Text='<%#Eval("RegistrationDocument_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblRegistrationDocumentID" runat="server" Visible="false" Text='<%#Eval("RegistrationDocumentID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlRegDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Link Document">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblLinkDocument_FilePath" runat="server" Visible="false" Text='<%#Eval("LinkDocument_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblLinkDocumentID" runat="server" Visible="false" Text='<%#Eval("LinkDocumentID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlLinkDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Will">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblWill_FilePath" runat="server" Visible="false" Text='<%#Eval("Will_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblWillID" runat="server" Visible="false" Text='<%#Eval("WillID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlWillDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField ItemStyle-Width="172" HeaderText="Family Member Certificate">

                                                        <ItemTemplate>
                                                            <asp:Label ID="lblFamilyMemberCertificate_FilePath" runat="server" Visible="false" Text='<%#Eval("FamilyMemberCertificate_FilePath") %>'></asp:Label>
                                                            <asp:Label ID="lblFamilyMemberCertificateID" runat="server" Visible="false" Text='<%#Eval("FamilyMemberCertificateID") %>'></asp:Label>

                                                            <asp:HyperLink ID="hlFamilyDocView" Target="_blank" Width="200" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>


                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                <asp:TemplateField ItemStyle-Width="60">

                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');"
                                                            OnClick="SIDeleteParty" CssClass="btn btn-danger"
                                                            Text="Delete"></asp:LinkButton>
                                                    </ItemTemplate>

                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                             </div>
                                    </div>



                                </div>



                            
                            
                            </ContentTemplate>
                            <Triggers>
                                <%--<asp:AsyncPostBackTrigger ControlID="btnAddSubDiv" EventName="Click" />--%>
                                <asp:AsyncPostBackTrigger ControlID="ddlCategoryP" EventName="SelectedIndexChanged" />
                                <asp:PostBackTrigger ControlID="btnAddParty" />
                                <asp:AsyncPostBackTrigger ControlID="ddlSICategoryP" EventName="SelectedIndexChanged" />
                                <asp:PostBackTrigger ControlID="btnSIAddParty" />
                            </Triggers>
                        </asp:UpdatePanel>

                    </div>

                    <div class="row">
                        <div class="float-end">
                            <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button> OnClick="btnSave_Click"   --%>

                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-success" Text="Forward to Deputy Inspector of Survey" 
                                OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click"  />

                            <%-- <asp:Button ID="btnForward" runat="server" class="btn btn-primary" Text="Forward to Deputy Tahsildar"  />--%>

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

                var index = parseInt(row_index) - 3;// - 1;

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
                stateSave: true,
                "iDisplayLength": 100,
                'autoWidth': false
                //'aoColumns':  ,
                //'aoColumnDefs': [
                //    { 'bSortable': false, "aTargets": [0, 17] }

                //]
                //"columnDefs": [{ "orderable": false, "targets": [0, 1] }]
                //        // Or using columns option.
                //        //"columns": [null, null, null, { "orderable": false}]

            });

            // AG End //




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
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(2) {
            min-width: 30px !important;
        }
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(3) {
            min-width: 130px !important;
        }
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(4) {
            min-width: 130px !important;
        }
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(5) {
            min-width: 100px !important;
        }
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(6) {
            min-width: 110px !important;
        }
        #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(7) {
            min-width: 110px !important;
        }
         #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(8) {
            min-width: 110px !important;
        }
          #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(9) {
            min-width: 110px !important;
        }
           #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(10) {
            min-width: 110px !important;
        }
            #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(11) {
            min-width: 100px !important;
        }
             #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(12) {
            min-width: 100px !important;
        }
              #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(13) {
            min-width: 140px !important;
        }
               #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(14) {
            min-width: 140px !important;
        }
                #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(15) {
            min-width: 90px !important;
        }
                 #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(16) {
            min-width: 110px !important;
        }
                  #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(17) {
            min-width: 110px !important;
        }
                   #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(18) {
            min-width: 120px !important;
        }
                    #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(19) {
            min-width: 120px !important;
        }
                     #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(20) {
            min-width: 120px !important;
        }
                      #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(21) {
            min-width: 120px !important;
        }
                       #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(22) {
            min-width: 120px !important;
        }
                       #ContentPlaceHolder1_gvAGFinal thead tr:first-child th:nth-child(23) {
            min-width: 50px !important;
        }


    </style>
    <script type="text/javascript">
        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
    </script>


</asp:Content>

