<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="DeterminationofMV.aspx.cs" Inherits="APRR.Views.DeterminationofMV" %>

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
        span.select2-selection {
            height: 36px !important;
        }
         /*span.select2-selection {
            font-weight:500;
            color:#212529;
            width:100%;
            font-size:15px !important;
            margin-bottom:20px;
            background:#f9f9f9!important;
        }
        .select2-selection__arrow b {
            border-color:#212529 transparent;
        }
        .select2-selection_rendered {
            line-height: 33px;
        }*/
        .select2-selection_placeholder {
            color:#212529;
        }

        #select2-ContentPlaceHolder1_ddlbenid-container {
            line-height: 34px;
        }
        .mb-pd {
            width: 80%;
        }
        .mb-pd table{
            padding:0px !important;
        }
        #ContentPlaceHolder1_rbtnlstAGNonAG  label{
            margin-left:5px !important;
        }
        #ContentPlaceHolder1_hlSignedcopy{
            margin-top:22px;
        }
        .form-control {
            margin-bottom: 20px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
        .card-style1{
            padding-top:10px !important;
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

        .formmainheading {
            margin-bottom: 10px !important;
            font-size:16px !important;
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
            #ContentPlaceHolder1_rbtnlastOption3{margin-bottom:0px !important}
            #ContentPlaceHolder1_rbtnlastOption3 td:first-child,#ContentPlaceHolder1_rbtnlastOption2 td:first-child,#ContentPlaceHolder1_rbtnlastOption1 td:first-child{
                padding-right:15px;
            }
            #ContentPlaceHolder1_flSignedcopy{margin-bottom:0px !important}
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
        /*#ContentPlaceHolder1_gvAGData tbody tr:last-child td {
            background-color: #2c587e !important;
            color: #fff !important;
        }

            #ContentPlaceHolder1_gvAGData tbody tr td .form-control,
            #ContentPlaceHolder1_gvAGData tbody tr:last-child td .form-control {
                margin-bottom: 0px !important;
            }*/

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

        .placeholder{
            background-color: White !important;
        }
        .select-all
        {
            height:-1px !important;
        }

    </style>




    <script>

        function ValidateAGGridData(e) {

            debugger;
            var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').value;
            if (ddlMandal == "" || ddlMandal == null) {
                //alert("Please Select Mandal")
                Message('Error', 'Please Select Mandal', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalF').focus();
                e.preventDefault();
                return false;
            }

            var ddlVillage = document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageF').value;
            if (ddlVillage == "" || ddlVillage == null) {
                //alert("Please Select Village")
                Message('Error', 'Please Select Village', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageF').focus();
                e.preventDefault();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo').value == "") {
                //alert('Please enter RSR Survey No');
                Message('Error', 'Please enter RSR Survey No', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo').value.charAt(0)) == false) {
                alert('Survey No First Character Should not allow Special Characters');
                Message('Error', 'Please Select District', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent').value == "") {
                //alert('Please enter RSR Total Extent in Acres');
                Message('Error', 'Please enter Extent (in Acres)', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent').focus();
                return false;
            }

            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate').value == "") {
                //alert('Please enter RSR Sub Division');
                Message('Error', 'Please Select Reg Date', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate').focus();
                return false;
            }


            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear').value == "") {
                //alert('Please enter RSR Sub Division Extent(acres)');
                Message('Error', 'Please Enter Doc.No / Year', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear').focus();
                return false;
            }


            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').value == "") {
                //alert('Please enter Name of the Land Owner');
                Message('Error', 'Please Enter SRO Name', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').value.charAt(0)) == false) {
                //alert('SRO Name First Character Should not allow Special Characters');
                Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').focus();
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').value.charAt(0) == ".") {
                Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType').value == "") {
                //alert('Please enter Doc Type');
                Message('Error', 'Please seelct Doc Type', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType').focus();
                return false;
            }

            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType').value != "" &&
            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType').value.charAt(0)) == false) {
            //    //alert('Doc Type First Character Should not allow Special Characters');
            //    Message('Error', 'Doc Type First Character Should not allow Special Characters', 'error');
            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType').focus();
            //    return false;
            //}
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent').value == "") {
                //alert('Please enter Sale Extent');
                Message('Error', 'Please enter Sale Extent (in Acres)', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue').value == "") {
                //alert('Please enter Sale Value');
                Message('Error', 'Please enter Sale Value (in Rs.)', 'error');
                document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue').focus();
                return false;
            }



        }

    </script>


    

    <script>

        function ValidateAGData(e) {

            
            debugger;
            
            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null) {
                //alert("Please Select Name of the Project")
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
               
                e.preventDefault();
                return false;
            }
            var ddlReqNo = document.getElementById('<%= ddlReqNo.ClientID %>').value;
            if (ddlReqNo == "" || ddlReqNo == null) {
                //alert("Please Select Requisition No.")
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlReqNo.ClientID %>').focus();
                
                e.preventDefault();
                return false;
            }
            var ddlPN = document.getElementById('<%= ddlPN.ClientID %>').value;
            if (ddlPN == "" || ddlPN == null) {
                //alert("Please Select PN ID")
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPN.ClientID %>').focus();
                
                e.preventDefault();
                return false;
            }
            var ddlDDID = document.getElementById('<%= ddlDDID.ClientID %>').value;
            if (ddlDDID == "" || ddlDDID == null) {
                //alert("Please Select DD No")
                Message('Error', 'Please Select DD No', 'error');
                document.getElementById('<%= ddlDDID.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlMV = document.getElementById('<%= ddlMV.ClientID %>').value;
            if (ddlMV == "" || ddlMV == null) {
                //alert("Please Select Land Parcel")
                Message('Error', 'Please Select Determination of Market value by', 'error');
                document.getElementById('<%= ddlMV.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (ddlMV != "" && ddlMV == "1") {
                if (document.getElementById('<%= ddlLandParcel.ClientID %>') != null) {
                    var ddlLandParcel = document.getElementById('<%= ddlLandParcel.ClientID %>').value;
                    if (ddlLandParcel == "00" || ddlLandParcel == null) {
                        //alert("Please Select Land Parcel")
                        Message('Error', 'Please Select Land Parcel', 'error');
                        document.getElementById('<%= ddlLandParcel.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                }
                

            }
            else if (ddlMV != "" && ddlMV == "2") {
                var flag = false;
                var options = document.getElementById('<%= lstLandPacel.ClientID %>').options;
                for (var i = 0; i < options.length; i++) {
                    if (options[i].selected == true) {
                        flag = true;
                    }
                }
                if (flag == false) {
                    Message('Error', 'Please Select Land Parcel at least one item', 'error');
                    //document.getElementById('<%= ddlGroup.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                var ddlGroup = document.getElementById('<%= ddlGroup.ClientID %>').value;
                if (ddlGroup == "" || ddlGroup == null) {
                    //alert("Please Select Land Parcel")
                    Message('Error', 'Please Select Group by Nature of land use', 'error');
                    document.getElementById('<%= ddlGroup.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }

            }
            debugger;
            if ($('#ContentPlaceHolder1_rbtnlastOption1').find('input:checked').length == 0) {
                Message('Error', 'Whether the land is situated in such area where the transactions in land are restricted by or under any other law for the time being in force in that area', 'error');
                $('#ContentPlaceHolder1_rbtnlastOption1').focus();
                return false;
            }
            
            if ($('#ContentPlaceHolder1_rbtnlastOption2').find('input:checked').length == 0) {
                Message('Error', 'The registered sale deeds or agreements to sell as mentioned in clause (a) of sub-section (1) for similar land are not available for the immediately preceding three', 'error');
                $('#ContentPlaceHolder1_rbtnlastOption2').focus();
                return false;
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption3').find('input:checked').length == 0) {
                Message('Error', 'The market value has not been specified under the Indian Stamp Act, 1899 (2 of 1899) by the appropriate authority', 'error');
                $('#ContentPlaceHolder1_rbtnlastOption3').focus();
                return false;
            }
            var option1 = ""; var option2 = ""; var option3 = "";
            if ($('#ContentPlaceHolder1_rbtnlastOption1').find('input:checked').length > 0) {

                option1 = $('#ContentPlaceHolder1_rbtnlastOption1 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption2').find('input:checked').length > 0) {

                option2 = $('#ContentPlaceHolder1_rbtnlastOption2 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption3').find('input:checked').length > 0) {

                option3 = $('#ContentPlaceHolder1_rbtnlastOption3 input:checked').val();
            }

            if (option1 == "N" && option2 == "N" && option3 == "N") {

                debugger;
                var AM = $('#ContentPlaceHolder1_rbtnlstAM input:checked').val();
                if (AM == 'A') {
                    var gvAGFinal = document.getElementById('<%= gvAGData.ClientID %>'); //
                    if (gvAGFinal == null) {
                        //alert("Please add atleast one row")
                        Message('Error', 'Please add atleast one row', 'error');
                        e.preventDefault();
                        return false;
                    }
                    var gridrows = document.getElementById('<%=gvAGData.ClientID%>').rows.length;
                    if (gridrows == 1) {
                        Message('Error', 'Please add atleast one row', 'error');
                        e.preventDefault();
                        return false;
                    }
                    else {

                        for (var index = 1; index < gridrows; index++) {
                            var idx = index - 1;
                            var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalGrd_' + idx).value;
                            if (ddlMandal == "" || ddlMandal == null) {
                                //alert("Please Select Mandal")
                                Message('Error', 'Please Select Mandal', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalGrd_' + idx).focus();
                                e.preventDefault();
                                return false;
                            }

                            var ddlVillage = document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageGrd_' + idx).value;
                            if (ddlVillage == "" || ddlVillage == null) {
                                //alert("Please Select Village")
                                Message('Error', 'Please Select Village', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageGrd_' + idx).focus();
                                e.preventDefault();
                                return false;
                            }
                            var ddlSurveyNo = document.getElementById('ContentPlaceHolder1_gvAGData_ddlSurveyNo_' + idx).value;
                            if (ddlSurveyNo == "00" || ddlSurveyNo == null) {
                                //alert("Please Select Village")
                                Message('Error', 'Please Select Survey No.', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_ddlSurveyNo_' + idx).focus();
                                e.preventDefault();
                                return false;
                            }
                            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value == "") {
                            //    //alert('Please enter RSR Survey No');
                            //    Message('Error', 'Please enter RSR Survey No', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                            //    return false;
                            //}
                            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value != "" &&
                            //    /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value.charAt(0)) == false) {
                            //    //alert('Survey No First Character Should not allow Special Characters');
                            //    Message('Error', 'Survey No First Character Should not allow Special Characters', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                            //    return false;
                            //}

                            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).value == "") {
                            //    //alert('Please enter RSR Total Extent in Acres');
                            //    Message('Error', 'Please enter RSR Total Extent (in Acres)', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).focus();
                            //    return false;
                            //}
                            //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value == "") {
                            //    //alert('Please enter RSR Survey No');
                            //    Message('Error', 'Please enter RSR Sub Division', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                            //    return false;
                            //}
                            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value != "" &&
                            //    /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value.charAt(0)) == false) {
                            //    alert('RSR Sub Division First Character Should not allow Special Characters');
                            //    Message('Error', 'Please Select District', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                            //    return false;
                            //}

                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + idx).value == "") {
                                //alert('Please enter RSR Total Extent in Acres');
                                Message('Error', 'Please enter Extent (in Acres)', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + idx).focus();
                                return false;
                            }
                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value == "") {
                                //alert('Please enter RSR Survey No');
                                Message('Error', 'Please enter Classification of Land', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).focus();
                                return false;
                            }
                            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value != "" &&
                            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value.charAt(0)) == false) {
                            //    //alert('Classification of Land First Character Should not allow Special Characters');
                            //    //Message('Error', 'Please Select District', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).focus();
                            //    return false;
                            //}

                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate_' + idx).value == "") {
                                //alert('Please enter RSR Sub Division');
                                Message('Error', 'Please Select Reg Date', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate_' + idx).focus();
                                return false;
                            }


                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear_' + idx).value == "") {
                                //alert('Please enter RSR Sub Division Extent(acres)');
                                Message('Error', 'Please Enter Doc.No / Year', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear_' + idx).focus();
                                return false;
                            }


                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value == "") {
                                //alert('Please enter Name of the Land Owner');
                                Message('Error', 'Please Enter SRO Name', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                                return false;
                            }
                            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value != "" &&
                                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value.charAt(0)) == false) {
                                //alert('SRO Name First Character Should not allow Special Characters');
                                Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                                return false;
                            }
                            else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value.charAt(0) == ".") {
                                Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                                return false;
                            }
                            if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType_' + idx).value == "") {
                                //alert('Please enter Doc Type');
                                Message('Error', 'Please select Doc Type', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType_' + idx).focus();
                                return false;
                            }
                            //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).value != "" &&
                            ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).value.charAt(0)) == false) {
                            //    //alert('Doc Type First Character Should not allow Special Characters');
                            //    Message('Error', 'Doc Type First Character Should not allow Special Characters', 'error');
                            //    document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).focus();
                            //    return false;
                            //}
                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent_' + idx).value == "") {
                                //alert('Please enter Sale Extent');
                                Message('Error', 'Please enter Sale Extent (in Acres)', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent_' + idx).focus();
                                return false;
                            }
                            if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue_' + idx).value == "") {
                                //alert('Please enter Sale Value');
                                Message('Error', 'Please enter Sale Value (in Rs.)', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue_' + idx).focus();
                                return false;
                            }

                            var ddlAD = document.getElementById('ContentPlaceHolder1_gvAGData_ddlAD_' + idx).value;
                            if (ddlAD == "" || ddlAD == null) {
                                //alert("Please Select Village")
                                Message('Error', 'Please Select Accepted / Discarded', 'error');
                                document.getElementById('ContentPlaceHolder1_gvAGData_ddlAD_' + idx).focus();
                                e.preventDefault();
                                return false;
                            }
                            else if (ddlAD != "" && ddlAD == "D") {
                                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value == "") {
                                    //alert('Please enter Sale Value');
                                    Message('Error', 'Please enter Remarks', 'error');
                                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).focus();
                                    return false;
                                }
                                else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value != "" &&
                                    /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value.charAt(0)) == false) {
                                    //alert('Doc Type First Character Should not allow Special Characters');
                                    Message('Error', 'Remarks First Character Should not allow Special Characters', 'error');
                                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).focus();
                                    return false;
                                }
                            }

                        }

                    }



                    var flSignedcopy = document.getElementById('<%= flSignedcopy.ClientID %>');//.value;
                    var txtSignedcopyFilepath = document.getElementById('<%= txtSignedcopyFilepath.ClientID %>').value;

                    if ((flSignedcopy == "" || flSignedcopy == null || flSignedcopy.files.length == 0) && (txtSignedcopyFilepath == "" || txtSignedcopyFilepath == null)) {
                        //alert("Please Upload the Autorised Signed copy of Reg. Transactions list(.pdf only)")
                        Message('Error', 'Please Upload the Authorised Signed copy of Reg. Transactions list(.pdf only)', 'error');
                        document.getElementById('<%= flSignedcopy.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                    else if (flSignedcopy != null && flSignedcopy.files != null && flSignedcopy.files.length > 0 && typeof (flSignedcopy.files) != undefined) {

                        if (flSignedcopy.files[0].type != "application/pdf") {
                            //alert("Upload the Autorised Signed copy of Reg. Transactions list(.pdf only) File .pdf file only");
                            Message('Error', 'Upload the Authorised Signed copy of Reg. Transactions list(.pdf only) File .pdf file only', 'error');
                            document.getElementById("<%=flSignedcopy.ClientID %>").focus();
                            return false;
                        }
                    }

                }
                else if (AM == 'M') {
                    var txtEnterMV = document.getElementById('<%= txtEnterMV.ClientID %>').value;
                    if (txtEnterMV == "" || txtEnterMV == null) {
                        //alert("Please Select DD No")
                        Message('Error', 'Please Enter Market Value (in Rs.)', 'error');
                        document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                    else if (txtEnterMV != "") {
                        var firstchar = txtEnterMV.charAt(0);
                        var lastchar = txtEnterMV.charAt(txtEnterMV.length - 1);
                        if (firstchar == "." || lastchar == ".") {
                            Message('Error', 'Please Enter valid Market Value (in Rs.)', 'error');
                            document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                            e.preventDefault();
                            return false;
                        }
                        if (parseFloat(txtEnterMV) == 0) {
                            //alert("Please Select DD No")
                            Message('Error', 'Please Enter Market Value (in Rs.)', 'error');
                            document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                            e.preventDefault();
                            return false;
                        }
                    }


                    var flOption1Doc = document.getElementById('<%= flOption1Doc.ClientID %>');//.value;
                    var hdnOptionFilepath = document.getElementById('<%= hdnOptionFilepath.ClientID %>').value;

                    if ((flOption1Doc == "" || flOption1Doc == null || flOption1Doc.files.length == 0) && (hdnOptionFilepath == "" || hdnOptionFilepath == null)) {
                        //alert("Please Upload the Autorised Signed copy of Reg. Transactions list(.pdf only)")
                        Message('Error', 'Please Upload the Option1(.pdf only)', 'error');
                        document.getElementById('<%= flOption1Doc.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                    else if (flOption1Doc != null && flOption1Doc.files != null && flOption1Doc.files.length > 0 && typeof (flOption1Doc.files) != undefined) {

                        if (flOption1Doc.files[0].type != "application/pdf") {
                            //alert("Upload the Autorised Signed copy of Reg. Transactions list(.pdf only) File .pdf file only");
                            Message('Error', 'Upload the Option1 File .pdf file only', 'error');
                            document.getElementById("<%=flOption1Doc.ClientID %>").focus();
                            return false;
                        }
                    }

                    var ddlMultiplicationFactor = document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').value;
                    if (ddlMultiplicationFactor == "" || ddlMultiplicationFactor == null) {
                        //alert("Please Select District")
                        Message('Error', 'Please Select Multiplication Factor', 'error');
                        document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                }


            }
            else {
                var txtEnterMV = document.getElementById('<%= txtEnterMV.ClientID %>').value;
                if (txtEnterMV == "" || txtEnterMV == null) {
                    //alert("Please Select DD No")
                    Message('Error', 'Please Enter Market Value (in Rs.)', 'error');
                    document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (txtEnterMV != "") {
                    var firstchar = txtEnterMV.charAt(0);
                    var lastchar = txtEnterMV.charAt(txtEnterMV.length - 1);
                    if (firstchar == "." || lastchar == ".") {
                        Message('Error', 'Please Enter valid Market Value (in Rs.)', 'error');
                        document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                    if (parseFloat(txtEnterMV) == 0) {
                        //alert("Please Select DD No")
                        Message('Error', 'Please Enter Market Value (in Rs.)', 'error');
                        document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                        e.preventDefault();
                        return false;
                    }
                }


                var flOption1Doc = document.getElementById('<%= flOption1Doc.ClientID %>');//.value;
                var hdnOptionFilepath = document.getElementById('<%= hdnOptionFilepath.ClientID %>').value;

                if ((flOption1Doc == "" || flOption1Doc == null || flOption1Doc.files.length == 0) && (hdnOptionFilepath == "" || hdnOptionFilepath == null)) {
                    //alert("Please Upload the Autorised Signed copy of Reg. Transactions list(.pdf only)")
                    Message('Error', 'Please Upload the Option1(.pdf only)', 'error');
                    document.getElementById('<%= flOption1Doc.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flOption1Doc != null && flOption1Doc.files != null && flOption1Doc.files.length > 0 && typeof (flOption1Doc.files) != undefined) {

                    if (flOption1Doc.files[0].type != "application/pdf") {
                        //alert("Upload the Autorised Signed copy of Reg. Transactions list(.pdf only) File .pdf file only");
                        Message('Error', 'Upload the Option1 File .pdf file only', 'error');
                        document.getElementById("<%=flOption1Doc.ClientID %>").focus();
                        return false;
                    }
                }

                var ddlMultiplicationFactor = document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').value;
                if (ddlMultiplicationFactor == "" || ddlMultiplicationFactor == null) {
                    //alert("Please Select District")
                    Message('Error', 'Please Select Multiplication Factor', 'error');
                    document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }

            }

            ShowProgress();

        }

        function ShowHideGrid(e) {

            var option1 = ""; var option2 = ""; var option3 = "";
            if ($('#ContentPlaceHolder1_rbtnlastOption1').find('input:checked').length > 0) {

                option1 = $('#ContentPlaceHolder1_rbtnlastOption1 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption2').find('input:checked').length > 0) {

                option2 = $('#ContentPlaceHolder1_rbtnlastOption2 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption3').find('input:checked').length > 0) {

                option3 = $('#ContentPlaceHolder1_rbtnlastOption3 input:checked').val();
            }
            debugger;
            //var divMV = document.getElementById("divMV");
            //var divMain = document.getElementById("divdetails");
            
           // $("#divMV").show();

            //$("#divdetails").show();

            if(option1=="N" && option2=="N" && option3=="N")
            {
                $("#divMV").hide();
                $("#divdetails").show();
                //divMV.style.display = "none";
                //divMain.style.display = "block";
            }
            else if (option1 == "Y" || option2 == "Y" || option3 == "Y") {
                $("#divdetails").hide();
                $("#divMV").show();
                //divMV.style.display = "block";
                //divMain.style.display = "none";
            }
        }






    </script>

    <script>

        function ValidateData(e) {
            //var gvAGFinal = document.getElementById('<%= gvAGData.ClientID %>'); //
            //if (gvAGFinal == null) {
            //    //alert("Please add atleast one row")
            //    Message('Error', 'Please add atleast one row', 'error');
            //    e.preventDefault();
            //    return false;
            //}
            //TargetBaseControl = document.getElementById('<%= gvAGData.ClientID %>');
            debugger;
            var gridrows = document.getElementById('<%=gvAGData.ClientID%>').rows.length;
            for (var index = 1; index < gridrows; index++) {
                var idx = index - 1;
                var ddlMandal = document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalGrd_' + idx).value;
                if (ddlMandal == "" || ddlMandal == null) {
                    //alert("Please Select Mandal")
                    Message('Error', 'Please Select Mandal', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_ddlMandalGrd_' + idx).focus();
                    e.preventDefault();
                    return false;
                }

                var ddlVillage = document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageGrd_' + idx).value;
                if (ddlVillage == "" || ddlVillage == null) {
                    //alert("Please Select Village")
                    Message('Error', 'Please Select Village', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_ddlVillageGrd_' + idx).focus();
                    e.preventDefault();
                    return false;
                }
                var ddlSurveyNo = document.getElementById('ContentPlaceHolder1_gvAGData_ddlSurveyNo_' + idx).value;
                if (ddlSurveyNo == "" || ddlSurveyNo == null) {
                    //alert("Please Select Village")
                    Message('Error', 'Please Select Survey No.', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_ddlSurveyNo_' + idx).focus();
                    e.preventDefault();
                    return false;
                }
                //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value == "") {
                //    //alert('Please enter RSR Survey No');
                //    Message('Error', 'Please enter RSR Survey No', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                //    return false;
                //}
                //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value != "" &&
                ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value.charAt(0)) == false) {
                //    //alert('Survey No First Character Should not allow Special Characters');
                //    Message('Error', 'Survey No First Character Should not allow Special Characters', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                //    return false;
                //}

                //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).value == "") {
                //    //alert('Please enter RSR Total Extent in Acres');
                //    Message('Error', 'Please enter RSR Total Extent (in Acres)', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).focus();
                //    return false;
                //}
                //if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value == "") {
                //    //alert('Please enter RSR Survey No');
                //    Message('Error', 'Please enter RSR Sub Division', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                //    return false;
                //}
                //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value != "" &&
                ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value.charAt(0)) == false) {
                //    alert('RSR Sub Division First Character Should not allow Special Characters');
                //    Message('Error', 'Please Select District', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                //    return false;
                //}

                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + idx).value == "") {
                    //alert('Please enter RSR Total Extent in Acres');
                    Message('Error', 'Please enter RSR Sub Division Extent (in Acres)', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivExtent_' + idx).focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value == "") {
                    //alert('Please enter RSR Survey No');
                    Message('Error', 'Please enter Classification of Land', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).focus();
                    return false;
                }
                //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value != "" &&
                ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).value.charAt(0)) == false) {
                //    //alert('Classification of Land First Character Should not allow Special Characters');
                //    //Message('Error', 'Please Select District', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtNatureofLandUse_' + idx).focus();
                //    return false;
                //}

                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate_' + idx).value == "") {
                    //alert('Please enter RSR Sub Division');
                    Message('Error', 'Please Select Reg Date', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRegDate_' + idx).focus();
                    return false;
                }


                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear_' + idx).value == "") {
                    //alert('Please enter RSR Sub Division Extent(acres)');
                    Message('Error', 'Please Enter Doc.No / Year', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtDocNoYear_' + idx).focus();
                    return false;
                }


                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value == "") {
                    //alert('Please enter Name of the Land Owner');
                    Message('Error', 'Please Enter SRO Name', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value.charAt(0)) == false) {
                    //alert('SRO Name First Character Should not allow Special Characters');
                    Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).value.charAt(0) == ".") {
                    Message('Error', 'SRO Name First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSROName_' + idx).focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType_' + idx).value == "") {
                    //alert('Please enter Doc Type');
                    Message('Error', 'Please select Doc Type', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_ddlDocType_' + idx).focus();
                    return false;
                }
                //else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).value != "" &&
                ///^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).value.charAt(0)) == false) {
                //    //alert('Doc Type First Character Should not allow Special Characters');
                //    Message('Error', 'Doc Type First Character Should not allow Special Characters', 'error');
                //    document.getElementById('ContentPlaceHolder1_gvAGData_txtDocType_' + idx).focus();
                //    return false;
                //}
                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent_' + idx).value == "") {
                    //alert('Please enter Sale Extent');
                    Message('Error', 'Please enter Sale Extent (in Acres)', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleExtent_' + idx).focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue_' + idx).value == "") {
                    //alert('Please enter Sale Value');
                    Message('Error', 'Please enter Sale Value (in Rs.)', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSaleValue_' + idx).focus();
                    return false;
                }

                var ddlAD = document.getElementById('ContentPlaceHolder1_gvAGData_ddlAD_' + idx).value;
                if (ddlAD == "" || ddlAD == null) {
                    //alert("Please Select Village")
                    Message('Error', 'Please Select Accepted / Discarded', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_ddlAD_' + idx).focus();
                    e.preventDefault();
                    return false;
                }
                else if (ddlAD != "" && ddlAD == "D") {
                    if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value == "") {
                        //alert('Please enter Sale Value');
                        Message('Error', 'Please enter Remarks', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).focus();
                        return false;
                    }
                    else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).value.charAt(0)) == false) {
                        //alert('Doc Type First Character Should not allow Special Characters');
                        Message('Error', 'Remarks First Character Should not allow Special Characters', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtRemarks_' + idx).focus();
                        return false;
                    }
                }

            }


        }
    </script>

    
    <style type="text/css">
    /*.modalclass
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
    }*/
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
            modal.addClass("modalclass");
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

    
    <script type="text/javascript">




        window.onload = function () {

            //debugger;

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
            var option1 = ""; var option2 = ""; var option3 = "";
            if ($('#ContentPlaceHolder1_rbtnlastOption1').find('input:checked').length > 0) {

                option1 = $('#ContentPlaceHolder1_rbtnlastOption1 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption2').find('input:checked').length > 0) {

                option2 = $('#ContentPlaceHolder1_rbtnlastOption2 input:checked').val();
            }
            if ($('#ContentPlaceHolder1_rbtnlastOption3').find('input:checked').length > 0) {

                option3 = $('#ContentPlaceHolder1_rbtnlastOption3 input:checked').val();
            }
            if (option1 == "" && option2 == "" && option3 == "")
            {
                $("#divMV").hide();
                $("#divdetails").hide();
            }
            if (option1 == "N" && option2 == "N" && option3 == "N") {
                $("#divMV").hide();
                $("#divdetails").show();
               
            }
            else if (option1 == "Y" || option2 == "Y" || option3 == "Y") {
                $("#divdetails").hide();
                $("#divMV").show();
                
            }
            

            var gridScrollPos = localStorage.getItem("GridScrollPosition"),

            $grid = $("#divAGData");

            gridScrollPos && $grid.scrollLeft(gridScrollPos);

            //Bind the Scroll event to the grid to capture the scroll position and store it in localstorage

            $grid.on('scroll', function () {

                localStorage.setItem("GridScrollPosition", $(this).scrollLeft());

            });

        });


        function CheckDate(sender, args) {
            debugger;
            var d = new Date();
            //var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
            //var today = "6-20-2021";
            if (new Date(sender._selectedDate) > new Date(d)) {
                //alert('Future dates not allowed');
                Message('Error', 'Future dates not allowed', 'error');
                sender._selectedDate = new Date(d);
                sender._textbox.set_Value(sender._selectedDate.format(sender._format));
            }

        }

    </script>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hdnDistID" runat="server" />

    <div class="loading" align="center">
    Proceeding. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>


    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Determination of Market Value </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>

                <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-4" style="text-align:center">
                        <div class="alert alert-info p-2 mx-auto mb-pd">
                            <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" AutoPostBack="true"
                                 OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged">
                                <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>

                <div class="row">
                    <%--<div class="col-sm-3">
                        <label>District <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>



                    </div>--%>
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>PN ID<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <%--<asp:ListItem Value="20">20</asp:ListItem>
                            <asp:ListItem Value="21">21</asp:ListItem>
                            <asp:ListItem Value="22">22</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Determination of Market value by <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlMV" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMV_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <asp:ListItem Value="1">Land Parcel</asp:ListItem>
                            <asp:ListItem Value="2">Group of Land Parcels</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3 slp">
                        <label>Select Land Parcel <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlLandParcel" runat="server" CssClass="form-control select2">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <asp:ListBox ID="lstLandPacel" CssClass="Slect form-control" runat="server" SelectionMode="Multiple">
                        </asp:ListBox>
                         <asp:TextBox ID="txtLandParcel"  CssClass="form-control" runat="server"></asp:TextBox>
                      
                    </div>
                    <div class="col-sm-3" id="divGroup" runat="server">
                        <label>Group by Nature of land use <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlGroup" runat="server" CssClass="form-control">
                            <%--<asp:ListItem Value="">Select</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>
                </div>
              
                                                                                                                                                                                                                      

                <div class="row">
                    <div class="col-md-10">
                        <label>
                            (a) Whether the land is situated in such area where the transactions in land are restricted by or under any other 
                    law for the time being in force in that area 
                            <span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-2">
                        <%--onchange="ShowHideGrid()"--%>
                        <asp:RadioButtonList ID="rbtnlastOption1" runat="server" CssClass="form-control" AutoPostBack="true"  RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlastOption1_SelectedIndexChanged">
                            <asp:ListItem Value="Y">&nbsp;Yes</asp:ListItem>
                            <asp:ListItem Value="N">&nbsp;No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    <br />
                    <br />
                    <div class="col-md-10">
                        <label>
                            (b) The registered sale deeds or agreements to sell as mentioned in clause (a) of sub-section (1) for similar land are not 
                    available for the immediately preceding three years 
                            <span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-2">
                        <asp:RadioButtonList ID="rbtnlastOption2" Style="text-align: center" AutoPostBack="true" runat="server" CssClass="form-control" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlastOption2_SelectedIndexChanged">
                            <asp:ListItem Value="Y">&nbsp;Yes</asp:ListItem>
                            <asp:ListItem Value="N">&nbsp;No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    <br />
                    <br />
                    <div class="col-md-10">
                        <label>
                            (c) The market value has not been specified under the Indian Stamp Act, 1899 (2 of 1899) by the appropriate authority
                            <span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-2">
                        <asp:RadioButtonList ID="rbtnlastOption3" runat="server" AutoPostBack="true" CssClass="form-control" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlastOption3_SelectedIndexChanged">
                            <asp:ListItem Value="Y">&nbsp;Yes</asp:ListItem>
                            <asp:ListItem Value="N">&nbsp;No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    
                </div>

                <div class="row" id="divAM" runat="server">
                    <div class="col-md-4"></div>
                    <div class="col-md-4" style="text-align:center">
                        <div class="alert alert-info p-2 mx-auto mb-pd">
                            <asp:RadioButtonList ID="rbtnlstAM" runat="server" RepeatDirection="Horizontal" AutoPostBack="true"
                                 OnSelectedIndexChanged="rbtnlstAM_SelectedIndexChanged">
                                <asp:ListItem Selected="True" Value="A" style="margin-right: 20px;">As per Sale Transactions</asp:ListItem>
                                <asp:ListItem Value="M">Manual</asp:ListItem>
                            </asp:RadioButtonList>
                            
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>

                 <div class="row" id="divMV" runat="server">
                    <div class="col-sm-3">
                        <label>Market Value (in Rs.) <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtEnterMV" CssClass="form-control decimal" MaxLength="15"   
                                runat="server"></asp:TextBox>
                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                                    TargetControlID="txtEnterMV" ValidChars="0123456789.">
                                                </ajax:FilteredTextBoxExtender>


                    </div>
                    <div class="col-sm-3">
                        <label>(.pdf file only)<span style="color: red">*</span>:</label>
                         <span></span>
                             <asp:FileUpload ID="flOption1Doc" runat="server" CssClass="form-control"></asp:FileUpload>
                    </div>
                    <div class="col-sm-3">
                        <br />
                     <asp:HiddenField ID="hdnOptionFilepath" runat="server" />

                     <asp:HyperLink ID="hlOptionFilepath" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                    </div>


                     <div class="row">

                        <div class="col-sm-9">

                            <label>Choose Multiplication Factor As per 1st Schedule of RFCT Act 2013 read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept,
                                <br />
                                dated 20.11.2014 <span style="color: red">* </span>:</label>


                        </div>
                        <div class="col-sm-3">
                            <asp:DropDownList ID="ddlMultiplicationFactor" runat="server" CssClass="form-control">
                                
                            </asp:DropDownList>
                        </div>





                    </div>

                 </div>


                <div id="divdetails" runat="server">


                    <div class="row">
                        <div class="float-end" style="margin:10px 0px">


                            <asp:Button ID="btnAddrow" runat="server" CssClass="btn btn-primary" Text="Add Row" OnClientClick="return ValidateData(event);" OnClick="btnAddrow_Click" />

                            <%-- <asp:Button ID="btnDeleterow" runat="server" CssClass="btn btn-primary" Text="Delete Row" OnClick="btnDeleterow_Click" />--%>
                        </div>
                    </div>
                    
                    <div class="row">


                        <%--<div class="outer-wrapper" id="divAGData">--%>
                        <div class="outer-wrapper" id="divAGData">
                            <%--<asp:GridView ID="gvAGData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" 
                                class="table table-bordered table-hover tbldatatable" OnRowDataBound="gvAGData_RowDataBound" OnPreRender="gvAGData_PreRender"
                                FooterStyle-CssClass="gvFooter"
                                Width="100%" EmptyDataText="No Records Found"  >--%>

                            <%--<asp:UpdateProgress ID="pageUnderProgress" runat="server">
                                <ProgressTemplate>
                                    <div class="loading" align="center">
                                        Loading. Please wait.<br />
                                        <br />
                                        <img src="../Images/loading.gif" />
                                    </div>
                                </ProgressTemplate>
                            </asp:UpdateProgress>--%>

                           <%-- <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>--%>



                                   <%-- <asp:GridView ID="gvAGData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false"
                                        class="table table-bordered table-hover" OnRowDataBound="gvAGData_RowDataBound"
                                        ShowFooter="false" OnRowCreated="gvAGData_RowCreated"
                                        Width="100%" EmptyDataText="No Records Found">--%>
                                     <asp:GridView ID="gvAGData" runat="server" AutoGenerateColumns="false"
                                        class="table table-bordered table-hover" OnRowDataBound="gvAGData_RowDataBound"
                                        
                                        Width="100%" EmptyDataText="No Records Found">
                                        <Columns>

                                            <%--<asp:TemplateField>
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkSelect" runat="server" />

                                                </ItemTemplate>
                                            </asp:TemplateField>--%>

                                            <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <span>
                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:BoundField DataField="RowNumber" Visible="false" ItemStyle-HorizontalAlign="Center" HeaderText="S.No" />

                                            <asp:TemplateField HeaderText="Mandal" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="140px" />
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlMandalGrd" CssClass="form-control" Width="140" runat="server"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlMandalGrd_SelectedIndexChanged">
                                                    </asp:DropDownList>

                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Village" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="140px" />
                                                <ItemTemplate>


                                                    <%--<asp:UpdatePanel ID="up2" runat="server">
                                                        <ContentTemplate>--%>

                                                        

                                                    <asp:DropDownList ID="ddlVillageGrd" CssClass="form-control" Width="140"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlVillageGrd_SelectedIndexChanged"
                                                        runat="server">
                                                    </asp:DropDownList>

                                                    <%--</ContentTemplate>
                                                        <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlMandalGrd" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>

                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Survey No." ItemStyle-HorizontalAlign="Center">

                                                <ItemTemplate>
                                                     <%--<asp:UpdatePanel ID="up4" runat="server">
                                                        <ContentTemplate>--%>
                                                    <asp:DropDownList ID="ddlSurveyNo" Width="100" runat="server" CssClass="form-control select2"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyNo_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                            <%--</ContentTemplate>
                                                         <Triggers>
                                                            <asp:AsyncPostBackTrigger ControlID="ddlVillageGrd" EventName="SelectedIndexChanged" />
                                                        </Triggers>
                                                    </asp:UpdatePanel>--%>
                                                </ItemTemplate>

                                            </asp:TemplateField>


                                            <asp:TemplateField HeaderText="RSR Survey No." ItemStyle-HorizontalAlign="Center" Visible="false">
                                                <ItemStyle Width="50px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtSurveyNo" CssClass="form-control" Width="140"
                                                        MaxLength="15" runat="server"></asp:TextBox>

                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Total Extent (in Acres)" ItemStyle-HorizontalAlign="Center" Visible="false">
                                                <ItemStyle Width="60px" />
                                                <ItemTemplate>

                                                    <asp:TextBox ID="txtExtent" CssClass="form-control" Style="text-align: right"
                                                        Width="140"
                                                        MaxLength="10" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                        TargetControlID="txtExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="RSR Sub Division" ItemStyle-HorizontalAlign="Center" Visible="false">
                                                <ItemStyle Width="60px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRSRSubDivision" CssClass="form-control" Width="140" runat="server"></asp:TextBox>

                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Extent(in Acres)" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="60px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRSRSubDivExtent" CssClass="form-control" Width="140" Style="text-align: right" MaxLength="10"
                                                        runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender133" runat="server" Enabled="True"
                                                        TargetControlID="txtRSRSubDivExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>


                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Classification of Land" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="60px" />
                                                <ItemTemplate>

                                                    <asp:TextBox ID="txtNatureofLandUse" CssClass="form-control"
                                                        Width="140" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender31" runat="server" Enabled="True"
                                                        TargetControlID="txtNatureofLandUse" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Reg. Date" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="100px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRegDate" CssClass="form-control dtp" Width="120" onkeypress="return false;" 
                                                        autocomplete="off" runat="server"></asp:TextBox>
                                                   <%-- <asp:TextBox ID="txtRegDate" CssClass="form-control" Width="120" onkeypress="return false;" 
                                                        autocomplete="off" runat="server"></asp:TextBox>--%>
                                                    <%--<ajax:CalendarExtender ID="CalendarExtender5" runat="server" Format="dd/MM/yyyy" OnClientDateSelectionChanged="CheckDate"
                                                        TargetControlID="txtRegDate">
                                                    </ajax:CalendarExtender>--%>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Doc.No/Year" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="80px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtDocNoYear" CssClass="form-control" Width="120" Style="text-align: right" runat="server"></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender132" runat="server" Enabled="True"
                                                        TargetControlID="txtDocNoYear" ValidChars="0123456789/">
                                                    </ajax:FilteredTextBoxExtender>

                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="SRO Name" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="120px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtSROName" CssClass="form-control" Width="120" MaxLength="75" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender311" runat="server" Enabled="True"
                                                        TargetControlID="txtSROName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Doc.Type (Sale)" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="100px" />
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlDocType" runat="server" CssClass="form-control"
                                                        Width="120" Height="35">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="Sale">Sale</asp:ListItem>
                                                        <%--<asp:ListItem Value="Agreement">Agreement</asp:ListItem>--%>
                                                    </asp:DropDownList>
                                                    <%--<asp:TextBox ID="txtDocType" CssClass="form-control" Width="100" MaxLength="50" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender312" runat="server" Enabled="True"
                                                        TargetControlID="txtDocType" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                    </ajax:FilteredTextBoxExtender>--%>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Sale Extent (in Acres)" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="100px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtSaleExtent" CssClass="form-control" Width="100" MaxLength="10" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender131" runat="server" Enabled="True"
                                                        TargetControlID="txtSaleExtent" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Sale Value (in Rs.)" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="80px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtSaleValue" CssClass="form-control" Width="150" MaxLength="15" runat="server"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                        TargetControlID="txtSaleValue" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Accepted / Discarded" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlAD" runat="server" CssClass="form-control"
                                                        Width="120" Height="35">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="A">Accepted</asp:ListItem>
                                                        <asp:ListItem Value="D">Discarded</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>


                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Remarks if it is Discarded" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRemarks" CssClass="form-control" Width="150" MaxLength="100" runat="server"></asp:TextBox>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <ItemTemplate>

                                                    <%--<asp:LinkButton ID="lnkRemove" runat="server" 
                                                        OnClientClick="return confirm('Do you want to Delete this record?');"
                                                         OnClick="DeleteDetails" class="btn btn-primary"
                                                Text="Delete"></asp:LinkButton>  OnClick="LinkButton1_Click"--%>
                                                    <asp:LinkButton ID="lnkbtnDelete" runat="server" Width="115" class="btn btn-danger" OnClientClick="return confirm('Do you want to Delete this record?');"
                                                        OnClick="lnkbtnDelete_Click">Delete Row</asp:LinkButton>


                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>


                               <%-- </ContentTemplate>

                            </asp:UpdatePanel>--%>
                        </div>
                       
                    </div>
                    <div class="row">
                        <div class="col-sm-6">
                            <label>Upload the Authorised Signed copy of Reg. Transactions list(.pdf only) <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="flSignedcopy" runat="server" CssClass="form-control"></asp:FileUpload>
                            <asp:HiddenField ID="txtSignedcopyFilepath" runat="server" />
                             </div>
                         <div class="col-sm-6">
                            <asp:HyperLink ID="hlSignedcopy" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>
                    
                </div>
                <div class="row">
                        <div class="float-end" style="margin-top:5px">

                            <%-- OnClick="btnSave_Click"--%>

                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Proceed"
                                OnClientClick="return ValidateAGData(event);"  OnClick="btnSave_Click" />


                        </div>
                    </div>


                </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlMV" />
                        <asp:PostBackTrigger ControlID="rbtnlastOption1" />
                        <asp:PostBackTrigger ControlID="rbtnlastOption2" />
                        <asp:PostBackTrigger ControlID="rbtnlastOption3" />
                        <asp:PostBackTrigger ControlID="gvAGData" />
                        <asp:PostBackTrigger ControlID="btnSave" />
                    </Triggers>
                </asp:UpdatePanel>
            </div>
        </div>

    </section>

    <script>
        

       




           
          
       
    </script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            // AG Jqeury Grid Start  //

            //$('.tblJdatatable').dataTable({
            //    "oLanguage": {
            //        "sEmptyTable": "No Records Found"
            //    },
            //    bPaginate: true,
            //    'autoWidth': false,
            //    //'aoColumns':  ,
            //    //'aoColumnDefs': [
            //    //    { 'bSortable': false, "aTargets": [0, 17] }

            //    //]
            //    "columnDefs": [{ "orderable": false, "targets": [0,1] }]
            //    //        // Or using columns option.
            //    //        //"columns": [null, null, null, { "orderable": false}]

            //});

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

            if ((text.indexOf('.') != -1) && (text.substring(text.indexOf('.')).length > 2) &&
                (event.which != 0 && event.which != 8) && ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });
      </script>
    <style type="text/css">
        .slp .select2-container--default .select2-selection--single .select2-selection__rendered {
            background-color: #f9f9f9 !important;
            color: #111 !important;
            line-height: 34px !important; 
            border-radius: 3px !important;            
            font-size: 15px !important;
        }
        .slp .select2-container--default .select2-selection--single {
            border-color: #d5d0d0 !important;
        }
        .slp .select2-container--default .select2-selection--single .select2-selection__arrow {
            top: 5px !important;
        }
        .slp .select2-container--default .select2-selection--single .select2-selection_placeholder {
            color: #212529;
        }
        

        .table .select2-container--default .select2-selection--single .select2-selection__rendered {
            text-transform: uppercase !important;
            background-color: #f9f9f9 !important;
            color: #111 !important;
            line-height: 34px !important; 
            border-radius: 5px !important;            
            font-size: 15px !important;
        }
        /*.table .select2-container--default .select2-selection--single .select2-selection__arrow {
            top: 5px !important;
        }*/
        .table .form-control {
            margin-bottom: 0px !important;
        }
        ul li{
            color:red;
        }
    </style>

</asp:Content>
