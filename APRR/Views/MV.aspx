<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="MV.aspx.cs" Inherits="APRR.Views.MV" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <style>
        .form-control {
            margin-bottom: 20px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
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

            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                //alert("Please Select District")
                Message('Error', 'Please Select District', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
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

                var ddlLandParcel = document.getElementById('<%= ddlLandParcel.ClientID %>').value;
                if (ddlLandParcel == "" || ddlLandParcel == null) {
                    //alert("Please Select Land Parcel")
                    Message('Error', 'Please Select Land Parcel', 'error');
                    document.getElementById('<%= ddlLandParcel.ClientID %>').focus();
                    e.preventDefault();
                    return false;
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
                    if (ddlSurveyNo == "" || ddlSurveyNo == null) {
                        //alert("Please Select Village")
                        Message('Error', 'Please Select Survey No.', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_ddlSurveyNo_' + idx).focus();
                        e.preventDefault();
                        return false;
                    }
                    if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value == "") {
                        //alert('Please enter RSR Survey No');
                        Message('Error', 'Please enter RSR Survey No', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                        return false;
                    }
                    else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value != "" &&
                        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value.charAt(0)) == false) {
                        //alert('Survey No First Character Should not allow Special Characters');
                        Message('Error', 'Survey No First Character Should not allow Special Characters', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                        return false;
                    }

                    if (document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).value == "") {
                        //alert('Please enter RSR Total Extent in Acres');
                        Message('Error', 'Please enter RSR Total Extent (in Acres)', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).focus();
                        return false;
                    }
                    if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value == "") {
                        //alert('Please enter RSR Survey No');
                        Message('Error', 'Please enter RSR Sub Division', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                        return false;
                    }
                    else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value != "" &&
                        /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value.charAt(0)) == false) {
                        alert('RSR Sub Division First Character Should not allow Special Characters');
                        Message('Error', 'Please Select District', 'error');
                        document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                        return false;
                    }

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
                        Message('Error', 'Please Select Accepted / Discounted', 'error');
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
                alert("Please Upload the Autorised Signed copy of Reg. Transactions list(.pdf only)")
                document.getElementById('<%= flSignedcopy.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flSignedcopy != null && flSignedcopy.files != null && flSignedcopy.files.length > 0 && typeof (flSignedcopy.files) != undefined) {

                if (flSignedcopy.files[0].type != "application/pdf") {
                    alert("Upload the Autorised Signed copy of Reg. Transactions list(.pdf only) File .pdf file only");
                    document.getElementById("<%=flSignedcopy.ClientID %>").focus();
                    return false;
                }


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
                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value == "") {
                    //alert('Please enter RSR Survey No');
                    Message('Error', 'Please enter RSR Survey No', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).value.charAt(0)) == false) {
                    //alert('Survey No First Character Should not allow Special Characters');
                    Message('Error', 'Survey No First Character Should not allow Special Characters', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtSurveyNo_' + idx).focus();
                    return false;
                }

                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).value == "") {
                    //alert('Please enter RSR Total Extent in Acres');
                    Message('Error', 'Please enter RSR Total Extent (in Acres)', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtExtent_' + idx).focus();
                    return false;
                }
                if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value == "") {
                    //alert('Please enter RSR Survey No');
                    Message('Error', 'Please enter RSR Sub Division', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                    return false;
                }
                else if (document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value != "" &&
                /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).value.charAt(0)) == false) {
                    alert('RSR Sub Division First Character Should not allow Special Characters');
                    Message('Error', 'Please Select District', 'error');
                    document.getElementById('ContentPlaceHolder1_gvAGData_txtRSRSubDivision_' + idx).focus();
                    return false;
                }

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
                    Message('Error', 'Please Select Accepted / Discounted', 'error');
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

    <script>

        //function ShowProgress() {
        //    setTimeout(function () {
        //        var modal = $('<div />');
        //        modal.addClass("modal");
        //        $('body').append(modal);
        //        var loading = $(".loading");
        //        loading.show();
        //        var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
        //        var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
        //        loading.css({ top: top, left: left });
        //    }, 200);
        //}
        //$('form').live("submit", function () {
        //    ShowProgress();
        //});

    </script>


    <%--<script src="../assets/bootstrap/jquery.min.js"></script>

    <link href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/css/bootstrap.min.css"
        rel="stylesheet" type="text/css" />
    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/3.0.3/js/bootstrap.min.js"></script>--%>



    <%--<script type="text/javascript">
        $(function () {
            $('#ContentPlaceHolder1_lstFruits').multiselect({
                includeSelectAllOption: true
            });
        });
    </script>--%>

    <%-- <script src="http://ajax.googleapis.com/ajax/libs/jquery/1.9.0/jquery.min.js"></script>--%>
    <%--<script src="../assets/multiselect/jquery.sumoselect.min.js"></script>
    <link href="../assets/multiselect/sumoselect.css" rel="stylesheet" />--%>
    <%--<script src="../assets/multiselect/jquery.sumoselect.js"></script>
    <link href="../assets/multiselect/sumoselect.min.css" rel="stylesheet" />
    <script type="text/javascript">
        $(document).ready(function () {
            
            $('.Slect').SumoSelect();
        });
    </script>--%>


    <%--<link rel="stylesheet" type="text/css" href="css/example-styles.css">--%>
    <%--<script src="http://ajax.googleapis.com/ajax/libs/jquery/1.9.0/jquery.min.js"></script>
    <script src="../assets/multiselect/jquery.sumoselect.min.js"></script>
    <link href="../assets/multiselect/sumoselect.css" rel="stylesheet" />

    <script type="text/javascript">
        $(document).ready(function () {
           
            $("#ContentPlaceHolder1_lstBoxTest").SumoSelect();
        });
    </script>--%>

   <%-- <script type="text/javascript">
        $(document).ready(function () {
            $(<%=lstBoxTest.ClientID%>).SumoSelect({ selectAll: true });
        });
    </script>

    <script type="text/javascript">
        $(document).ready(function () {
            $(<%=lstBoxTest.ClientID%>).SumoSelect({ okCancelInMulti: true });
        });
    </script>--%>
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


    <section class="contact-box" style="background: #e5e5e5;">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">Determination of Market Value </h5>

                <%-- <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>

                <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-3">
                        <div class="alert alert-info p-2 mx-auto">
                            <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal">
                                <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>

                <div class="row">
                    <div class="col-sm-3">
                        <label>District <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>



                    </div>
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
                    <div class="col-sm-3">
                        <label>Select Land Parcel <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlLandParcel" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <asp:ListBox ID="lstLandPacel" CssClass="Slect form-control" runat="server" SelectionMode="Multiple">
                            
                        </asp:ListBox>

                       <%-- <asp:ListBox runat="server" ID="lstBoxTest" SelectionMode="Multiple">
                            <asp:ListItem Text="Red" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Green" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Yellow" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Blue" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Black" Value="4"></asp:ListItem>
                        </asp:ListBox>--%>
                        <%--<asp:listbox runat="server" id="lstBoxTest" selectionmode="Multiple" class="Slect">
      <asp:listitem text="Red" value="0"></asp:listitem>
      <asp:listitem text="Green" value="1"></asp:listitem>
      <asp:listitem text="Yellow" value="2"></asp:listitem>
      <asp:listitem text="Blue" value="3"></asp:listitem>
      <asp:listitem text="Black" value="4"></asp:listitem>
  </asp:listbox>--%>

                        <%--<select id="people" name="people" multiple>
            <option value="alice">Alice</option>
            <option value="bob">Bob</option>
            <option value="carol">Carol</option>
        </select>--%>
                    </div>
                    <div class="col-sm-3" id="divGroup" runat="server">
                        <label>Group by Nature of land use <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlGroup" runat="server" CssClass="form-control">
                            <%--<asp:ListItem Value="">Select</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>
                </div>
                <%--<h5 class="formmainheading"> Search Transaction Details from WebLand  :  </h5>--%>
                <%-- <div class="row">                        
                    
                    <div class="col-sm-3">
                        <label>Mandal <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                   
                    <div class="col-sm-3">
                        <label>Village <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlVillage_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                   
                    <div class="col-sm-3">
                        <label>RSR Survey No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            
                        </asp:DropDownList>
                    </div>
                   

                </div>

                <div class="row">
                    <div class="col-sm-12">
                        <label>Whether  the Selected land Sy.No is similar type of area in the near village or near vicinity area to the above Land parcel as per 26(1) LA R&R ACT 2013 <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlYesNo" runat="server" CssClass="form-control" Width="300" AutoPostBack="true" OnSelectedIndexChanged="ddlYesNo_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <asp:ListItem Value="Yes">Yes</asp:ListItem>
                            <asp:ListItem Value="No">No</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>--%>

                <div id="divdetails" runat="server">


                    <div class="row">
                        <div class="float-end">


                            <asp:Button ID="btnAddrow" runat="server" CssClass="btn btn-primary" Text="Add Row" OnClientClick="return ValidateData(event);" OnClick="btnAddrow_Click" />

                            <%-- <asp:Button ID="btnDeleterow" runat="server" CssClass="btn btn-primary" Text="Delete Row" OnClick="btnDeleterow_Click" />--%>
                        </div>
                    </div>
                    <br />
                    <div class="row">


                        <%--<div class="outer-wrapper" id="divAGData">--%>
                        <div class="outer-wrapper" id="divAGData">
                            <%--<asp:GridView ID="gvAGData" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" 
                                class="table table-bordered table-hover tbldatatable" OnRowDataBound="gvAGData_RowDataBound" OnPreRender="gvAGData_PreRender"
                                FooterStyle-CssClass="gvFooter"
                                Width="100%" EmptyDataText="No Records Found"  >--%>

                            <asp:UpdateProgress ID="pageUnderProgress" runat="server">
                                <ProgressTemplate>
                                    <div class="loading" align="center">
                                        Loading. Please wait.<br />
                                        <br />
                                        <img src="../Images/loading.gif" />
                                    </div>
                                </ProgressTemplate>
                            </asp:UpdateProgress>

                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                <ContentTemplate>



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




                                                    <asp:DropDownList ID="ddlVillageGrd" CssClass="form-control" Width="140"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlVillageGrd_SelectedIndexChanged"
                                                        runat="server">
                                                    </asp:DropDownList>



                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Survey No." ItemStyle-HorizontalAlign="Center">

                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlSurveyNo" Width="100" runat="server" CssClass="form-control"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyNo_SelectedIndexChanged">
                                                    </asp:DropDownList>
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
                                                    <asp:TextBox ID="txtRegDate" CssClass="form-control" Width="120" onkeypress="return false;" autocomplete="off" runat="server"></asp:TextBox>
                                                    <ajax:CalendarExtender ID="CalendarExtender5" runat="server" Format="dd/MM/yyyy" OnClientDateSelectionChanged="CheckDate"
                                                        TargetControlID="txtRegDate">
                                                    </ajax:CalendarExtender>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Doc.No/Year" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="80px" />
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtDocNoYear" CssClass="form-control" Width="80" Style="text-align: right" runat="server"></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender132" runat="server" Enabled="True"
                                                        TargetControlID="txtDocNoYear" ValidChars="0123456789">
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
                                            <asp:TemplateField HeaderText="Doc.Type (Sale/Agreement)" ItemStyle-HorizontalAlign="Center">
                                                <ItemStyle Width="100px" />
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlDocType" runat="server" CssClass="form-control"
                                                        Width="120" Height="35">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="Sale">Sale</asp:ListItem>
                                                        <asp:ListItem Value="Agreement">Agreement</asp:ListItem>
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
                                                    <asp:TextBox ID="txtSaleValue" CssClass="form-control" Width="80" MaxLength="15" runat="server"></asp:TextBox>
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
                                                    <asp:LinkButton ID="lnkbtnDelete" runat="server" Width="115" class="btn btn-primary" OnClientClick="return confirm('Do you want to Delete this record?');"
                                                        OnClick="lnkbtnDelete_Click">Delete Row</asp:LinkButton>


                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>


                                </ContentTemplate>

                            </asp:UpdatePanel>
                        </div>
                        <div class="outer-wrapper">
                            <br />



                            <%--<asp:GridView ID="gvAGFinal" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false"
                                CssClass="table table-bordered table-hover tblJdatatable"
                                Width="100%" EmptyDataText="No Records Found" OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender">

                                <Columns>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <span>

                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mandal">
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
                                            <asp:Label ID="lblSurveyNo" runat="server" Width="150" Text='<%#Eval("SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Total Extent (in Acres)" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtent" runat="server" Width="170" Text='<%#Eval("Extent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSR_SubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSR_SubDivisionExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Nature of Land use">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNatureofLanduse" runat="server" Width="150" Text='<%#Eval("NatureofLanduse") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Reg Date" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRegDate" runat="server" Width="150" Text='<%#Eval("RegDate") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Doc.No / Year">
                                        <ItemTemplate>

                                            <asp:Label ID="lblDocNoYear" runat="server" Width="120" Text='<%#Eval("DocNoYear") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="SRO Name">
                                        <ItemTemplate>

                                            <asp:Label ID="lblSROName" runat="server" Width="120" Text='<%#Eval("SROName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Doc Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDocType" runat="server" Width="120" Text='<%#Eval("DocType") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sale Extent (in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSaleExtent" runat="server" Width="140" Text='<%#Eval("SaleExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sale Value (in Rs.)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSaleValue" runat="server" Width="150" Text='<%#Eval("SaleValue") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Accepted / Discounted">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAcceptDiscount" runat="server" Width="150" Text='<%#Eval("AcceptDiscount") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Remarks">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRemarks" runat="server" Width="120" Text='<%#Eval("Remarks") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>


                                    <asp:TemplateField>

                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="DeleteDetails" class="btn btn-primary"
                                                Text="Delete"></asp:LinkButton>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>--%>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-6">
                            <label>Upload the Autorised Signed copy of Reg. Transactions list(.pdf only) <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="flSignedcopy" runat="server" CssClass="form-control"></asp:FileUpload>
                            <asp:HiddenField ID="txtSignedcopyFilepath" runat="server" />

                            <asp:HyperLink ID="hlSignedcopy" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>
                    <div class="row">
                        <div class="float-end">


                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Proceed"
                                OnClientClick="return ValidateAGData(event);" OnClick="btnSave_Click" />


                        </div>
                    </div>
                </div>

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





    </script>
    <%--<link href="../assets/multiselect/css/example-styles.css" rel="stylesheet" />
    <link rel="stylesheet" type="text/css" href="../assets/multiselectcss/demo-styles.css" />
    <script type="text/javascript" src="../assets/multiselect/js/jquery-2.2.4.min.js"></script>
    <script type="text/javascript" src="../assets/multiselect/js/jquery.multi-select.js"></script>
    <script type="text/javascript">
        $(function () {
            $('#ContentPlaceHolder1_people').multiSelect();
        });
    </script>--%>




</asp:Content>

