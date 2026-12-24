<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="LegalCase.aspx.cs" Inherits="APRR.Views.LegalCase" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <%-- <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
     <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>

    <style>
        .mb-pd {
            width: 80%;
        }

            .mb-pd table {
                padding: 0px !important;
            }

        #ContentPlaceHolder1_rbtnlstAGNonAG label {
            margin-left: 5px !important;
        }

        #ContentPlaceHolder1_hlSignedcopy {
            margin-top: 22px;
        }

        .form-control {
            margin-bottom: 20px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
        .card-style1 {
            padding-top: 10px !important;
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
            font-size: 16px !important;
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

        #ContentPlaceHolder1_rbtnlastOption3 {
            margin-bottom: 0px !important;
        }

            #ContentPlaceHolder1_rbtnlastOption3 td:first-child, #ContentPlaceHolder1_rbtnlastOption2 td:first-child, #ContentPlaceHolder1_rbtnlastOption1 td:first-child {
                padding-right: 15px;
            }

        #ContentPlaceHolder1_flSignedcopy {
            margin-bottom: 0px !important;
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
        #ContentPlaceHolder1_gvLegal th {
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

        .placeholder {
            background-color: White !important;
        }

        .select-all {
            height: -1px !important;
        }
    </style>


    <script>
        function ValidateAGData(e) {

            if ($('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').length == 0) {
                Message('Error', 'Please Select Agriculture / Non Agriculture', 'error');
                $('#ContentPlaceHolder1_rbtnlstAGNonAG').focus();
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
            var ddlCategoryType = document.getElementById('<%= ddlCategoryType.ClientID %>').value;
            if (ddlCategoryType == "" || ddlCategoryType == null) {
                Message('Error', 'Please Select Category Type', 'error');
                document.getElementById('<%= ddlCategoryType.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtPetitionerName = document.getElementById('<%= txtPetitionerName.ClientID %>').value;
            if (txtPetitionerName == "" || txtPetitionerName == null) {
                //alert("Please Select DD No")
                Message('Error', 'Please Enter Name of the Petitioner', 'error');
                document.getElementById('<%= txtPetitionerName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtAadharNumber = document.getElementById('<%= txtAadharNo.ClientID %>').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
                document.getElementById('<%= txtAadharNo.ClientID %>').focus();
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
                    document.getElementById('<%= txtAadharNo.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }

            }
            var txtAddress = document.getElementById('<%= txtAddress.ClientID %>').value;
            if (txtAddress == "" || txtAddress == null) {
                Message('Error', 'Please Enter Address', 'error');
                document.getElementById('<%= txtAddress.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlSueveyNo = document.getElementById('<%= ddlSueveyNo.ClientID %>').value;
            if (ddlSueveyNo == "" || ddlSueveyNo == null) {
                Message('Error', 'Please Select Survey No/Sub division covered in Petition', 'error');
                document.getElementById('<%= ddlSueveyNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtLandParcel = document.getElementById('<%= txtStatusofLandParcel.ClientID %>').value;
            if (txtLandParcel == "" || txtLandParcel == null) {
                Message('Error', 'Please Enter Status of Land Parcel', 'error');
                document.getElementById('<%= txtStatusofLandParcel.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtExtent = document.getElementById('<%= txtExtent.ClientID %>').value;
            if (txtExtent == "" || txtExtent == null) {
                Message('Error', 'Please Enter Extent covered in Petition', 'error');
                document.getElementById('<%= txtExtent.ClientID %>').focus();
                e.preventDefault();
                return false;
            }


                var isValid = false;
                var gridView = document.getElementById('<%= gvAGFinal.ClientID %>');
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
                    Message('Error', 'Please Select atleast one record', 'error');
                    e.preventDefault();
                    return false;
                }



            var ddlCategory = document.getElementById('<%= ddlCategory.ClientID %>').value;
            if (ddlCategory == "" || ddlCategory == null) {
                Message('Error', 'Please Select Category of Court', 'error');
                document.getElementById('<%= ddlCategory.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var ddlSubCategory = document.getElementById('<%= ddlSubCategory.ClientID %>').value;
            if (ddlSubCategory == "" || ddlSubCategory == null) {
                Message('Error', 'Please Select Sub Category of Court', 'error');
                document.getElementById('<%= ddlSubCategory.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var txtOSSLPNo = document.getElementById('<%= txtOSSLPNo.ClientID %>').value;
            if (txtOSSLPNo == "" || txtOSSLPNo == null) {
                Message('Error', 'Please Enter OS/Writ/SLP No.', 'error');
                document.getElementById('<%= txtOSSLPNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtCaseGist = document.getElementById('<%= txtCaseGist.ClientID %>').value;
            if (txtCaseGist == "" || txtCaseGist == null) {
                Message('Error', 'Please Enter Gist of the Case', 'error');
                document.getElementById('<%= txtCaseGist.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtGPDate = document.getElementById('<%= txtGPDate.ClientID %>').value;
            if (txtGPDate == "" || txtGPDate == null) {
                Message('Error', 'Please Select Submission of Instructions to the GP', 'error');
                document.getElementById('<%= txtGPDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flGP = document.getElementById('<%= flGP.ClientID %>');//.value;
            var hdnGPFilePath = document.getElementById('<%= hdnGPFilePath.ClientID %>').value;
            if ((flGP == "" || flGP == null || flGP.files.length == 0) && (hdnGPFilePath == "" || hdnGPFilePath == null)) {
                alert("Please Upload Document for Submission of Instructions to the GP")
                document.getElementById('<%= flGP.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flGP != null && flGP.files != null && flGP.files.length > 0 && typeof (flGP.files) != undefined) {
                if (flGP.files[0].type != "application/pdf") {
                    alert("Upload Document for Submission of Instructions to the GP File .pdf file only");
                    document.getElementById("<%=flGP.ClientID %>").focus();
                    return false;
                }
            }

            var txtRemarksDate = document.getElementById('<%= txtRemarksDate.ClientID %>').value;
            if (txtRemarksDate == "" || txtRemarksDate == null) {
                Message('Error', 'Please Select Date of Submission of Para-wise Remarks', 'error');
                document.getElementById('<%= txtRemarksDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flRemarks = document.getElementById('<%= flRemarks.ClientID %>');//.value;
            var hdnREFilePath = document.getElementById('<%= hdnREFilePath.ClientID %>').value;
            if ((flRemarks == "" || flRemarks == null || flRemarks.files.length == 0) && (hdnREFilePath == "" || hdnREFilePath == null)) {
                Message('Error', 'Please Upload Document for Date of Submission of Para-wise Remarks', 'error');
                document.getElementById('<%= flRemarks.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flRemarks != null && flRemarks.files != null && flRemarks.files.length > 0 && typeof (flRemarks.files) != undefined) {
                if (flRemarks.files[0].type != "application/pdf") {
                    Message('Error', 'Upload Document for Date of Submission of Para-wise Remarks File .pdf file only', 'error');;
                    document.getElementById("<%=flRemarks.ClientID %>").focus();
                    return false;
                }
            }

            var txtDraftDate = document.getElementById('<%= txtDraftDate.ClientID %>').value;
            if (txtDraftDate == "" || txtDraftDate == null) {
                Message('Error', 'Please Select Date of Draft Counter', 'error');
                document.getElementById('<%= txtDraftDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flDraftCounter = document.getElementById('<%= flDraftCounter.ClientID %>');//.value;
            var hdnDCFilePath = document.getElementById('<%= hdnDCFilePath.ClientID %>').value;
            if ((flDraftCounter == "" || flDraftCounter == null || flDraftCounter.files.length == 0) && (hdnDCFilePath == "" || hdnDCFilePath == null)) {
                Message('Error', 'Please Upload Document for Date of Draft Counter', 'error');
                document.getElementById('<%= flDraftCounter.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flDraftCounter != null && flDraftCounter.files != null && flDraftCounter.files.length > 0 && typeof (flDraftCounter.files) != undefined) {
                if (flDraftCounter.files[0].type != "application/pdf") {
                    Message('Error', 'Upload Document for Date of Draft Counter File .pdf file only', 'error');;
                    document.getElementById("<%=flDraftCounter.ClientID %>").focus();
                    return false;
                }
            }
            var txtDueDate = document.getElementById('<%= txtDueDate.ClientID %>').value;
            if (txtDueDate == "" || txtDueDate == null) {
                Message('Error', 'Please Select Due Date to Final Counter', 'error');
                document.getElementById('<%= txtDueDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var txtInterimDate = document.getElementById('<%= txtInterimDate.ClientID %>').value;
            if (txtInterimDate == "" || txtInterimDate == null) {
                Message('Error', 'Please Select Date of Interim Order Passed(if any)', 'error');
                document.getElementById('<%= txtInterimDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flInterim = document.getElementById('<%= flInterim.ClientID %>');//.value;
            var hdnINFilePath = document.getElementById('<%= hdnINFilePath.ClientID %>').value;
            if ((flInterim == "" || flInterim == null || flInterim.files.length == 0) && (hdnINFilePath == "" || hdnINFilePath == null)) {
                Message('Error', 'Please Upload Document for Date of Interim Order Passed(if any)', 'error');
                document.getElementById('<%= flInterim.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flInterim != null && flInterim.files != null && flInterim.files.length > 0 && typeof (flInterim.files) != undefined) {
                if (flInterim.files[0].type != "application/pdf") {
                    Message('Error', 'Upload Document for Date of Interim Order Passed(if any) File .pdf file only', 'error');;
                    document.getElementById("<%=flInterim.ClientID %>").focus();
                    return false;
                }
            }
            var txtAffidavitDate = document.getElementById('<%= txtAffidavitDate.ClientID %>').value;
            if (txtAffidavitDate == "" || txtAffidavitDate == null) {
                Message('Error', 'Please Select Date of Filling of Counter Affidavit', 'error');
                document.getElementById('<%= txtAffidavitDate.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flAffidavit = document.getElementById('<%= flAffidavit.ClientID %>');//.value;
            var hdnAFFilePath = document.getElementById('<%= hdnAFFilePath.ClientID %>').value;
            if ((flAffidavit == "" || flAffidavit == null || flAffidavit.files.length == 0) && (hdnAFFilePath == "" || hdnAFFilePath == null)) {
                Message('Error', 'Please Upload Document for Date of Filling of Counter Affidavit', 'error');
                document.getElementById('<%= flAffidavit.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flAffidavit != null && flAffidavit.files != null && flAffidavit.files.length > 0 && typeof (flAffidavit.files) != undefined) {
                if (flAffidavit.files[0].type != "application/pdf") {
                    Message('Error', 'Upload Document for Date of Filling of Counter Affidavit File .pdf file only', 'error');;
                    document.getElementById("<%=flAffidavit.ClientID %>").focus();
                    return false;
                }
            }

            var txtDelayFinalCounter = document.getElementById('<%= txtDelayFinalCounter.ClientID %>').value;
            if (txtDelayFinalCounter == "" || txtDelayFinalCounter == null) {
                Message('Error', 'Please Enter Delay in Final Counter', 'error');
                document.getElementById('<%= txtDelayFinalCounter.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlStage = document.getElementById('<%= ddlStage.ClientID %>').value;
            if (ddlStage == "" || ddlStage == null) {
                Message('Error', 'Please Select Stage', 'error');
                document.getElementById('<%= ddlStage.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var txtFinalOutcome = document.getElementById('<%= txtFinalOutcome.ClientID %>').value;
            if (txtFinalOutcome == "" || txtFinalOutcome == null) {
                Message('Error', 'Please Enter Final Outcome(Judgement of Court)', 'error');
                document.getElementById('<%= txtFinalOutcome.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var flFinalOutcome = document.getElementById('<%= flFinalOutcome.ClientID %>');//.value;
            var hdnFOFilePath = document.getElementById('<%= hdnFOFilePath.ClientID %>').value;
            if ((flFinalOutcome == "" || flFinalOutcome == null || flFinalOutcome.files.length == 0) && (hdnFOFilePath == "" || hdnFOFilePath == null)) {
                Message('Error', 'Please Upload Document for Final Outcome(Judgement of Court)', 'error');
                document.getElementById('<%= flFinalOutcome.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flFinalOutcome != null && flFinalOutcome.files != null && flFinalOutcome.files.length > 0 && typeof (flFinalOutcome.files) != undefined) {
                if (flFinalOutcome.files[0].type != "application/pdf") {
                    Message('Error', 'Upload Document for Final Outcome(Judgement of Court) File .pdf file only', 'error');;
                    document.getElementById("<%=flFinalOutcome.ClientID %>").focus();
                    return false;
                }
            }

            ShowProgress();

        }
    </script>



    <script>

        function Calculatedays()
        {
            //var xx = "04/13/2023";
            //var date = new Date(xx);
            debugger;
            var fromDate = document.getElementById('<%= txtDueDate.ClientID %>').value;
            var toDate = document.getElementById('<%= txtAffidavitDate.ClientID %>').value;
            if (fromDate != "" && toDate != "") {

                var aryF = fromDate.split("/"); // 13/04/2023
                var fDate = aryF[1] + "/" + aryF[0] + "/" + aryF[2];

                var aryT = toDate.split("/"); // 13/04/2023
                var tDate = aryT[1] + "/" + aryT[0] + "/" + aryT[2];

                // To set two dates to two variables
                //var date11 = new Date("06/30/2019");
                //var date21 = new Date("07/30/2019");
                var date1 = new Date(fDate);
                var date2 = new Date(tDate);

                // To calculate the time difference of two dates
                var Difference_In_Time = date1.getTime() - date2.getTime();

                // To calculate the no. of days between two dates
                var Difference_In_Days = Difference_In_Time / (1000 * 3600 * 24);
                document.getElementById('<%= hdnDelayFinalCounter.ClientID %>').value = Difference_In_Days;
                document.getElementById('<%= txtDelayFinalCounter.ClientID %>').value = Difference_In_Days;

                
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

    <div class="loading" align="center">
        Saving. Please wait.<br />
        <br />
        <img src="../assets/images/loader.gif" />
    </div>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Legal Case Management </h5>

                <%--<asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>

                       
                        <div class="row">


                        <div class="outer-wrapper">



                            <asp:GridView ID="gvLegal" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                CssClass="table table-bordered table-hover tblJdatatable" ShowHeaderWhenEmpty="true"
                                Width="100%"  OnPreRender="gvLegal_PreRender">

                                <Columns>
                                    <%--IDK	LandType	ProjectID Project_Name	ReqNo Category_Type	Name_Of_The_Petitioner	Aadhar_PassportNo	Address	SurveyNo	Status_Of_LandParcel	
                                Extent	Category_ID	Sub_Categort_ID	OS_Writ_SLPNo	CaseGist	GP_Date	GP_FilePath	Para_wise_Remarks_Date	Remarks_FilePath	
                                Draft_Counter_Date	Draft_Counter_FilePath	Due_Date_To_Final_Counter	Interim_Order_Passed_Date	
                                Interim_Order_Passed_Date_FilePath	Filling_of_Counter_Affidavit_Date	Filling_of_Counter_Affidavit_Date_FilePath	Final_Counter	
                                StageID	Final_Outcome	Final_Outcome_FilePath	CreatedBy--%>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <span> <%# Container.DataItemIndex+1 %></span>
                                             <asp:Label ID="lblIDK" runat="server" Visible="false"  Text='<%#Eval("IDK") %>'></asp:Label>
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Center" Width="70px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the Project">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProjectID" runat="server" Visible="false" Width="180" Text='<%#Eval("ProjectID") %>'></asp:Label>
                                            <asp:Label ID="lblReqNo" runat="server" Visible="false" Width="180" Text='<%#Eval("ReqNo") %>'></asp:Label>
                                            <asp:Label ID="lblProjectName" runat="server" Width="180" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                            <asp:Label ID="lblLandType" runat="server" Visible="false"  Text='<%#Eval("LandType") %>'></asp:Label>
                                            <asp:Label ID="lblAddress" runat="server" Visible="false"  Text='<%#Eval("Address") %>'></asp:Label>
                                            <asp:Label ID="lblStatus_Of_LandParcel" runat="server" Visible="false"  Text='<%#Eval("Status_Of_LandParcel") %>'></asp:Label>
                                            <asp:Label ID="lblCategory_ID" runat="server" Visible="false"  Text='<%#Eval("Category_ID") %>'></asp:Label>
                                            <asp:Label ID="lblSub_Categort_ID" runat="server" Visible="false"  Text='<%#Eval("Sub_Categort_ID") %>'></asp:Label>
                                            <asp:Label ID="lblCaseGist" runat="server" Visible="false"  Text='<%#Eval("CaseGist") %>'></asp:Label>
                                            <asp:Label ID="lblGP_Date" runat="server" Visible="false"  Text='<%#Eval("GP_Date") %>'></asp:Label>
                                            <asp:Label ID="lblGP_FilePath" runat="server" Visible="false"  Text='<%#Eval("GP_FilePath") %>'></asp:Label>
                                            <asp:Label ID="lblPara_wise_Remarks_Date" runat="server" Visible="false"  Text='<%#Eval("Para_wise_Remarks_Date") %>'></asp:Label>
                                            <asp:Label ID="lblRemarks_FilePath" runat="server" Visible="false"  Text='<%#Eval("Remarks_FilePath") %>'></asp:Label>
                                            <asp:Label ID="lblDraft_Counter_Date" runat="server" Visible="false"  Text='<%#Eval("Draft_Counter_Date") %>'></asp:Label>
                                            <asp:Label ID="lblDraft_Counter_FilePath" runat="server" Visible="false"  Text='<%#Eval("Draft_Counter_FilePath") %>'></asp:Label>
                                            <asp:Label ID="lblDue_Date_To_Final_Counter" runat="server" Visible="false"  Text='<%#Eval("Due_Date_To_Final_Counter") %>'></asp:Label>
                                            <asp:Label ID="lblInterim_Order_Passed_Date" runat="server" Visible="false"  Text='<%#Eval("Interim_Order_Passed_Date") %>'></asp:Label>
                                            <asp:Label ID="lblInterim_Order_Passed_Date_FilePath" runat="server" Visible="false"  Text='<%#Eval("Interim_Order_Passed_Date_FilePath") %>'></asp:Label>
                                            <asp:Label ID="lblFilling_of_Counter_Affidavit_Date" runat="server" Visible="false"  Text='<%#Eval("Filling_of_Counter_Affidavit_Date") %>'></asp:Label>
                                            <asp:Label ID="lblFilling_of_Counter_Affidavit_Date_FilePath" runat="server" Visible="false"  Text='<%#Eval("Filling_of_Counter_Affidavit_Date_FilePath") %>'></asp:Label>
                                            <asp:Label ID="lblFinal_Counter" runat="server" Visible="false"  Text='<%#Eval("Final_Counter") %>'></asp:Label>
                                            <asp:Label ID="lblStageID" runat="server" Visible="false"  Text='<%#Eval("StageID") %>'></asp:Label>
                                            <asp:Label ID="lblFinal_Outcome" runat="server" Visible="false"  Text='<%#Eval("Final_Outcome") %>'></asp:Label>
                                            <asp:Label ID="lblFinal_Outcome_FilePath" runat="server" Visible="false"  Text='<%#Eval("Final_Outcome_FilePath") %>'></asp:Label>


                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="OS/Writ/SLP No.">
                                        <ItemTemplate>
                                            
                                            <asp:Label ID="lblOS_Writ_SLPNo" runat="server" Width="150" Text='<%#Eval("OS_Writ_SLPNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Category">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCategory_Type" runat="server" Width="100" Text='<%#Eval("Category_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the Petitioner" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblName_Of_The_Petitioner" runat="server" Width="170" Text='<%#Eval("Name_Of_The_Petitioner") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Aadhaar / Passport No.">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadhar_PassportNo" runat="server" Width="120" Text='<%#Eval("Aadhar_PassportNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Survey No/Sub division No" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSurveyNo" runat="server" Width="120" Text='<%#Eval("SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent covered in Petition" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtent" runat="server" Width="120" Text='<%#Eval("Extent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                   
                                   

                                   


                                    <asp:TemplateField>

                                        <ItemTemplate>
                                            <asp:Button ID="btnEdit" runat="server" class="btn btn-primary" 
                                                Text="View/Edit" OnClick="btnEdit_Click" ></asp:Button>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>
                    <br />

                        <div class="row">
                            <div class="col-md-4"></div>
                            <div class="col-md-4" style="text-align: center">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" AutoPostBack="true"
                                         OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblAutoID" runat="server" Visible="false" ></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-4"></div>
                        </div>

                        <div class="row">
                            <%-- <h5>New Entry : </h5>--%>

                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true"
                                     OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" 
                                    OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Category Type<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlCategoryType" runat="server" CssClass="form-control" >
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="1">Land Acquisition</asp:ListItem>
                                    <asp:ListItem Value="2">R & R</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Name of the Petitioner<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtPetitionerName" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Aadhaar/Passport No.:</label>
                                <asp:TextBox ID="txtAadharNo" runat="server" CssClass="form-control" MaxLength="12">
                            
                                </asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                    TargetControlID="txtAadharNo" ValidChars="0123456789">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Address<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Survey No/Sub division covered in Petition<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlSueveyNo" runat="server" CssClass="form-control" AutoPostBack="true"
                                     OnSelectedIndexChanged="ddlSueveyNo_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>

                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Status of Land Parcel<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtStatusofLandParcel" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Extent covered in Petition<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtExtent" runat="server" CssClass="form-control decimal" MaxLength="10">
                            
                                </asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                    TargetControlID="txtExtent" ValidChars="0123456789.">
                                </ajax:FilteredTextBoxExtender>
                            </div>

                        </div>
                         <div class="row">


                        <div class="outer-wrapper">



                            <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found"
                                CssClass="table table-bordered table-hover tblJdatatable" ShowHeaderWhenEmpty="true"
                                Width="100%" OnPreRender="gvAGFinal_PreRender">
                                
                                <Columns>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <span>
                                                <asp:CheckBox ID="chkAG" runat="server" ></asp:CheckBox>
                                                <asp:Label ID="lblLAOAutoID" runat="server" Visible="false" Text='<%# Eval("IDK")%>'></asp:Label>
                                               
                                                <%--// A.IDK[IDK] ,RSR_SurveyNo,[RSR_TotalExtent] ,[RSR_SubDivision]  ,[RSR_SubDivisionExtent]  ,[ClasificationLand]  
                                                //     ,A.ClasificationLand[Description]  ,A.LandTypeID  ,A.LandTypeID as LandType  ,[KhataNo]  
                                                //     ,[AadharNo]  ,[NameOfPattadhar] ,[Father_HusbandName],[PattadharExtent]  ,[ExtentSelection]  
                                                //     ,[AreaUnderRequisition] ,[East] ,[West]  ,[North]  ,[South] ,[Mobile_Number]--%>
                                                
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <span>
                                                <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="70px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Survey No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSR_SurveyNo" runat="server" Width="100" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="100" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <%--,[ClasificationLand],B.[Description]--%>
                                    <%--<asp:TemplateField HeaderText="Classification<br> of Land">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Land Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="100" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                            <asp:Label ID="lblLandType" runat="server" Width="100" Text='<%#Eval("LandType") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Khatha No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="Aadhar No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Father/Husband Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Phone No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPhoneNo" runat="server" Width="100" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>--%>
                                    <%--<asp:TemplateField HeaderText="Owner Extent in Acres" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharExtent" runat="server" Width="100" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>--%>
                                    
                                    <asp:TemplateField HeaderText="Area under requisition(in Acres)" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAreaunderRequisition" runat="server" Width="120" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    
                                   

                                   


                                   
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>
                    <br />

                        <div class="row">
                            <h5>Case Details : </h5>

                            <div class="col-sm-4">
                                <label>Category of Court <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Sub Category of Court <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlSubCategory" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>OS/Writ/SLP No.<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtOSSLPNo" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender311" runat="server" Enabled="True"
                                    TargetControlID="txtOSSLPNo" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>" FilterMode="InvalidChars">
                                </ajax:FilteredTextBoxExtender>
                                
                            </div>
                            <div class="col-sm-4">
                                <label>Gist of the Case<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtCaseGist" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                    TargetControlID="txtCaseGist" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>" FilterMode="InvalidChars">
                                </ajax:FilteredTextBoxExtender>
                               
                            </div>
                            <div class="col-sm-4">
                                <label>Submission of Instructions to the GP<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtGPDate" CssClass="form-control dtp" onkeypress="return false;"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Submission of Instructions to the GP<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flGP" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnGPFilePath" runat="server" />

                               <asp:HyperLink ID="hlGPDocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Date of Submission of Para-wise Remarks<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtRemarksDate" CssClass="form-control dtp" onkeypress="return false;"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Date of Submission of Para-wise Remarks<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flRemarks" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnREFilePath" runat="server" />

                               <asp:HyperLink ID="hlREDocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Date of Draft Counter<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtDraftDate" CssClass="form-control dtp" onkeypress="return false;"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Date of Draft Counter<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flDraftCounter" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnDCFilePath" runat="server" />

                               <asp:HyperLink ID="hlDCDocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Due Date to Final Counter<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtDueDate" CssClass="form-control dtp" onkeypress="return false;" onblur="Calculatedays();"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Date of Interim Order Passed(if any)<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtInterimDate" CssClass="form-control dtp" onkeypress="return false;"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Date of Interim Order Passed(if any)<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flInterim" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnINFilePath" runat="server" />

                               <asp:HyperLink ID="hlINDocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Date of Filling of Counter Affidavit<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtAffidavitDate" CssClass="form-control dtp" onkeypress="return false;" onchange="Calculatedays();"
                                    autocomplete="off" runat="server"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Date of Filling of Counter Affidavit<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flAffidavit" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnAFFilePath" runat="server" />

                               <asp:HyperLink ID="hlAFDocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Delay in Final Counter<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtDelayFinalCounter" runat="server" CssClass="form-control" ReadOnly="true">
                            
                                </asp:TextBox>
                                <asp:HiddenField ID="hdnDelayFinalCounter" runat="server"  >
                            
                                </asp:HiddenField>
                            </div>
                            <div class="col-sm-4">
                                <label>Stage <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlStage" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Final Outcome(Judgement of Court)<span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtFinalOutcome" runat="server" CssClass="form-control">
                            
                                </asp:TextBox>
                                 <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                        TargetControlID="txtFinalOutcome" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                                                    </ajax:FilteredTextBoxExtender>
                                                </ItemTemplate>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document for Final Outcome(Judgement of Court)<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flFinalOutcome" runat="server" CssClass="form-control"></asp:FileUpload>
                                <asp:HiddenField ID="hdnFOFilePath" runat="server" />

                               <asp:HyperLink ID="hlFODocView" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">
                                   View / Download</asp:HyperLink>
                            </div>



                        </div>


                        <div class="row">
                            <div class="float-end" style="margin-top: 5px">

                                <%-- OnClick="btnSave_Click"--%>

                                <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit"
                                    OnClientClick="return ValidateAGData(event);" OnClick="btnSubmit_Click" />


                            </div>
                        </div>

                        



                   <%-- </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlCategory" />
                        <asp:PostBackTrigger ControlID="btnSubmit" />

                    </Triggers>
                </asp:UpdatePanel>--%>
            </div>
        </div>

    </section>

    <script>
        

       




           
          
       
    </script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">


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

</asp:Content>
