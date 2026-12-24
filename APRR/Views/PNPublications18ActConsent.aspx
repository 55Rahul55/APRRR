<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PNPublications18ActConsent.aspx.cs" Inherits="APRR.Views.PNPublications18ActConsent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <%--  <script src="../assets/bootstrap.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <style>
        @media(max-width:420px) {
            .card-style1 .btn {
                margin: 5px 0px !important;
                width: 100% !important;
            }

            .card-style1 [type=file] {
                margin-bottom: 0px !important;
            }
        }

        .form-control {
            margin-bottom: 20px;
        }
        /*.form-control:disabled {
           background-color:#e9ecef;
        }*/

        .datepicker td, .datepicker th {
            height: 35px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
            padding-top: 10px !important;
        }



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
        #ContentPlaceHolder1_gvAGData tbody tr:last-child td {
            background-color: #2c587e !important;
            color: #fff !important;
        }

            #ContentPlaceHolder1_gvAGData tbody tr td .form-control,
            #ContentPlaceHolder1_gvAGData tbody tr:last-child td .form-control {
                margin-bottom: 0px !important;
            }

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

        .form-control:disabled {
            background-color: #e9ecef !important;
        }
    </style>
    <%--onkeypress="return Valtxtfirstchar_alphanumericots(event,this);"--%>
    <%--onkeypress="return Valtxtfirstchar_alphanumericdot(event,this);"--%>
    <script type="text/javascript">
        function Valtxtfirstchar_alphanumericots(evt, obj) {


            if (obj.value.length == 0) {
                evt = (evt) ? evt : event;
                var charCode = (evt.charCode) ? evt.charCode : ((evt.keyCode) ? evt.keyCode : ((evt.which) ? evt.which : 0));

                if (charCode == 32) {
                    obj.value = obj.value.slice(0, -1);
                    return false;
                }
                if (charCode == 45 || charCode == 47 || charCode == 92) {
                    obj.value = obj.value.slice(0, -1);
                    return false;
                }
                //if (charCode == 64) {
                //    //obj.value = obj.value.slice(0, -1);
                //    return false;
                //}

                //if (charCode < 33 || charCode > 46) {
                //    obj.value = obj.value.slice(0, -1);
                //    return false;
                //}
                //if (charCode < 33 || charCode > 46) {

                //    return false;
                //}
                //if (!charCode == 64) {
                //    obj.value = obj.value.slice(0, -1);
                //    return false;
                //}
                //return true;


                //if (charCode == 46) {
                //    obj.value = obj.value.slice(0, -1);
                //    return false;
                //}



                if ((charCode < 45 || charCode > 57) && (charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
                    //obj.value = obj.value.slice(0, -1);
                    return false;
                }
                //return true;
            }
            else {


            }



        }

        function Valtxtfirstchar_alphanumericdot(evt, obj) {


            if (obj.value.length == 0) {
                evt = (evt) ? evt : event;
                var charCode = (evt.charCode) ? evt.charCode : ((evt.keyCode) ? evt.keyCode : ((evt.which) ? evt.which : 0));

                if (charCode == 32) {
                    obj.value = obj.value.slice(0, -1);
                    return false;
                }


                if (charCode == 46) {
                    obj.value = obj.value.slice(0, -1);
                    return false;
                }



                if ((charCode < 65 || charCode > 90) && (charCode < 97 || charCode > 122)) {
                    obj.value = obj.value.slice(0, -1);
                    return false;
                }
            }
            else {



            }


        }

    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container">
        <div id="divpdfprint" style="background-color: White;">

            <asp:HiddenField ID="hfuserid" runat="server" />
            <asp:HiddenField ID="hfrole" runat="server" />
            <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
                    <div class="container">
                        <div class="card-style1 mt-5">
                            <div class="row">
                                <div class="clearfix">
                                    <div class="col-md-12">
                                        <div class="mb-2">
                                            <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Update Check List for Publication of Form C </h5>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class=" ">
                                <div class="row">
                                    <div class="col-md-3">
                                        <div class="alert alert-info p-2 mx-auto" style="margin-top: 18px;">
                                            <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                                <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Project <span style="color: red;">*</span>:</label>
                                        <asp:DropDownList ID="ddlProject" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Requisition No <span style="color: red;">*</span>:</label>
                                        <asp:DropDownList ID="ddlRequisition" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Form C ID <span style="color: red;">*</span>:</label>
                                        <asp:DropDownList ID="ddlfromc" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>
                                </div>
                            </div>
                            <%-- newFirst Row--%>

                            <asp:Panel ID="pnlform" runat="server" Visible="false" CssClass="">

                                <div class="row">

                                    <%--<div class="col-sm-3">
                            <label>Upload the Published Declaration <span style="color: red">*</span>:</label>

                            <asp:FileUpload ID="filepublished" CssClass="form-control" runat="server"></asp:FileUpload>

                        </div>--%>
                                    <%--id="divFilepublished" runat="server" visible="false"--%>
                                    <div class="col-sm-3" id="divFilepublished" runat="server" visible="false">
                                        <asp:HiddenField ID="txtFilepublished" runat="server" />
                                        <asp:HyperLink ID="h1Filepublishedview" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                    <%--<div class="col-sm-3">
                            <label>Date of Declaration Published <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate1" runat="server" CssClass="form-control dtp" onkeypress="return false;" AutoComplete="off" Style="margin: 0px;"></asp:TextBox>
                        </div>--%>
                                </div>
                                <div class="row" style="margin: 0px;">

                                    <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; border-radius: 20px; color: #fff; font-size: 16px">Publication of Form C is published in the following manner  (U/s 11 of the RFCT in LAR&R ACT, 2018) </h5>

                                </div>
                                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                                    <div class="col-sm-2">
                                        <label><b>(a) Official Gazette</b> <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="row" style="margin-top: 10px">
                                    <div class="col-sm-3">
                                        <label>Gazette No<span style="color: red">*</span>:</label>
                                        <%--onkeypress="onlyNum()"  onkeypress="validateAlphabets()" onkeypress="onlyNum()"  onkeypress="return Valtxtfirstchar_alphanumericots(event,this);"  --%>
                                        <asp:TextBox ID="txtGazetteNo" runat="server" CssClass="form-control" AutoComplete="off" onkeypress="validateGazette()" onkeyup="return AllowSlashes(this.id)" MaxLength="20"></asp:TextBox>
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

                                        <asp:HiddenField ID="hdnfileProof1" runat="server" />
                                        <asp:HyperLink ID="h1fileProof1View" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>

                                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                                    <div class="col-sm-9">
                                        <label><b>(b) News Paper</b> (in two daily newspapers being circulated in the locality, of such area of which one shall be in the regional language)  <span style="color: red">*</span>:</label>
                                    </div>

                                </div>

                                <div class="row" style="margin-top: 10px">
                                    <%--   <div class="col-sm-3"></div>--%>
                                    <div class="col-sm-3">
                                        <%--onkeypress="return Valtxtfirstchar_alphanumericdot(event,this);"   onkeypress="validateAlphabets()"  --%>
                                        <label>Name of the News Paper-1<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtnameofnewspapper1" runat="server" MaxLength="75" AutoComplete="off" CssClass="form-control" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtPubDate3" runat="server" CssClass="form-control dtpNews" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileProof2" CssClass="form-control" runat="server"></asp:FileUpload>

                                    </div>
                                    <div class="col-sm-3">
                                        <asp:HiddenField ID="hdnfileProof2" runat="server" />
                                        <asp:HyperLink ID="h1fileProof2view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                                <div class="row">
                                    <%--   <div class="col-sm-3"></div>--%>
                                    <div class="col-sm-3">
                                        <label>Name of the News Paper-2<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtnameofnewspapper2" runat="server" MaxLength="75" AutoComplete="off" CssClass="form-control" onkeyup="return AllowSpace(this.id)" onkeypress="validateAlphabets()"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtPubDate4" runat="server" CssClass="form-control dtpNews" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileProof3" CssClass="form-control" runat="server"></asp:FileUpload>

                                    </div>
                                    <div class="col-sm-3">
                                        <asp:HiddenField ID="hdnfileProof3" runat="server" />
                                        <asp:HyperLink ID="h1fileProof3view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>

                                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                                    <div class="col-sm-10">
                                        <label><b>(c) Locality Publication</b> (in the local language in the Panchayat, Municipality or Municipal Corporation, as the case may be, and in the offices of the District Collector, the Sub-Divisional Magistrate and the Tehsil )   <span style="color: red">*</span>:</label>
                                    </div>
                                    <%-- <div class="col-sm-2">
                            <asp:RadioButtonList ID="rdLocality" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>--%>
                                </div>
                                <div class="row" style="margin-top: 10px">
                                    <div class="col-sm-3">
                                        <label>Village Secretariat/ Ward Secretariat <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtVillSecretariatWard" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtPubDate5" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileProof4" CssClass="form-control" runat="server"></asp:FileUpload>

                                    </div>
                                    <%--class="col-sm-12 mb-2"--%>
                                    <div  class="col-sm-3">
                                        <asp:HiddenField ID="hdnfileProof4" runat="server" />
                                        <asp:HyperLink ID="h1fileProof4view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                                <div class="row" style="margin-top: 10px">
                                    <div class="col-sm-3">
                                        <label>GramaPanchayat Office <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtGramapanchofc" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtDatepub" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileGramaPanchayat" CssClass="form-control" runat="server"></asp:FileUpload>
                                    </div>

                                    <div class="col-sm-3">
                                        <asp:HiddenField ID="hdnGramaPanchayat" runat="server" />
                                        <asp:HyperLink ID="h2fileGramaPanchayat" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>

                                <div class="row" style="margin-top: 10px">
                                    <div class="col-sm-3">
                                        <label>Tahsildar Office/Muncipal Commissioner Office <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtTahsildar" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtTahDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileTah" CssClass="form-control" runat="server"></asp:FileUpload>
                                    </div>

                                    <div class="col-sm-3">
                                        <asp:HiddenField ID="hdnfileTah" runat="server" />
                                        <asp:HyperLink ID="hfileTahsildar" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>

                                <div class="row" style="margin-top: 10px">
                                    <div class="col-sm-3">
                                        <label>Beat of Tom-Tom <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtBeat" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Date of Publication<span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtBeatDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-3">
                                        <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="fileBeat" CssClass="form-control" runat="server"></asp:FileUpload>
                                    </div>

                                    <div class="col-sm-3">
                                        <asp:HiddenField ID="hdnBeat" runat="server" />
                                        <asp:HyperLink ID="hBeat" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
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
                                <div class="row" style="margin-top: 10px" runat="server" id="DivWebsite">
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
                                        <asp:HiddenField ID="hdnfileProof5" runat="server" />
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
                                <div class="row" style="margin-top: 10px" runat="server" id="DivManner">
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
                                        <asp:HiddenField ID="hdnfileProof6" runat="server" />
                                        <asp:HyperLink ID="h1fileProof6view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-12" style="text-align: right">
                                        <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" OnClientClick="return validatedata();" OnClick="btnSubmit_Click" Text="Submit" />
                                        <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" Font-Bold="true" CssClass="btn btn-danger" />
                                        <%--class="d-flex justify-content-end"--%>
                                    </div>
                                </div>
                                <br />
                            </asp:Panel>
                            <br />

                        </div>
                    </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="btnSubmit" />
                    <asp:PostBackTrigger ControlID="ddlProject" />
                    <asp:PostBackTrigger ControlID="ddlRequisition" />
                    <asp:PostBackTrigger ControlID="ddlfromc" />
                    <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                    <%--<asp:PostBackTrigger ControlID="txtPubDate2" />--%>
                </Triggers>
            </asp:UpdatePanel>

        </div>
    </div>

    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;

        }

        function validateAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }

        function validateGazette() {
            var ch = String.fromCharCode(event.keyCode);
            //var filter = /[A-Za-z ]/;
            var filter = /[A-Za-z0-9 \\/-]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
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
        var date = new Date();
        var currentDate = date.getDate();
        var Cmonth = date.getMonth();
        var Cdate = date.getDate();
        var Cyear = date.getFullYear();
        $('.dtpNews').datepicker({
            changeMonth: true,
            changeYear: true,
            //startDate: "currentDate",
            //startDate: "currentDate",
            endDate: "currentDate",//Future Dates Not Allowed
            // minDate: 0,
            maxDate: 0, //Future Dates Not Allowed
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-0:+100",


        });
    </script>




    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
    <script type="text/javascript">
        function OnlyNumber(e) {
            var regex = new RegExp("^[0-9]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        function OnlyAlphabets(e) {
            var regex = new RegExp("^[ a-zA-Z]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }

        function validateAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z .]/;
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
            //var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            var sp = /[ \r.]./;
            if (amount.charAt(0) == " " || amount.charAt(0) == ".") {
                //alert('First Letter should not start with Space and Special Characters');
                Message('Error', 'First Letter should not start with Space and Special Characters', 'error');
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
        function AllowSlashes(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            //var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            var sp = /[ \r.]./;
            if (amount.charAt(0) == " " || amount.charAt(0) == "." || amount.charAt(0) == "-" || amount.charAt(0) == "/") {
                //alert('First Letter should not start with Space and Special Characters');
                Message('Error', 'First Letter should not start with Space and Special Characters', 'error');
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

        function onlyNum() {
            var ch = String.fromCharCode(event.keyCode);
            //var filter = /[^A-Za-z0-9 ]/;
            var filter = /[A-Za-z0-9 \\/-]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }

        }

        function Allowzero(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == 0) {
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
        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
              !(code > 64 && code < 91) && // upper alpha (A-Z)
              !(code > 96 && code < 123) && !(code == 32) && (code >= 32 && code <= 32)) { // lower alpha (a-z)
                e.preventDefault();
            }
            //((code>=32 && code<=32)||)
        }
    </script>
    <script type="text/javascript">
        function validatedatass() {
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG input:radio:checked").val() == undefined) {
                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                return false;
            }

            var Projects = $("#ContentPlaceHolder1_ddlProject").val();
            if (Projects == "00" || Projects == null || Projects == undefined) {
                Message('Error', 'Please Select Project Type', 'error');
                $("#ContentPlaceHolder1_ddlProject").val("");
                return false;
            }

            var Requistion = $("#ContentPlaceHolder1_ddlRequisition").val();
            if (Requistion == "00" || Requistion == null || Requistion == undefined) {
                Message('Error', 'Please Select Requisition', 'error')
                $("#ContentPlaceHolder1_ddlRequisition").val("");
                return false;
            }

            var Formc = $("#ContentPlaceHolder1_ddlfromc").val();
            if (Formc == "00" || Formc == null || Formc == undefined) {
                Message('Error', 'Please Select Form C ID', 'error');
                $("#ContentPlaceHolder1_ddlfromc").val("");
                return false;
            }

            var Gazetteno = $("#ContentPlaceHolder1_txtGazetteNo").val();
            if (Gazetteno == "" || Gazetteno == null || Gazetteno == undefined) {
                Message('Error', 'Please Enter Gazette Number', 'error');
                $("#ContetnPlaceHolder1_txtGazetteNo").val("");
                return false;
            }

            var GazettenoDate = $("#ContentPlaceHolder1_txtPubDate2").val();
            if (GazettenoDate == "" || GazettenoDate == null || GazettenoDate == undefined) {
                Message('Error', 'Please Select Date of Publication', 'error');
                $("#ContetnPlaceHolder1_txtPubDate2").val("");
                return false;
            }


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

            var NP1 = $("#ContentPlaceHolder1_txtnameofnewspapper1").val();
            if (NP1 == "" || NP1 == null || np1 == undefined) {
                Message('Error', 'Please Enter Name of the News Papeer-1', 'error');
                return false;
            }

            //var PubDate3 = $("#ContentPlaceHolder1_txtPubDate3").val();
            //if (PubDate3 == "" || PubDate3 == null || PubDate3 == undefined) {
            //    Message('Error', 'Please Select Date', 'error');
            //    return false;
            //}
            if (document.getElementById('<%= txtPubDate3.ClientID %>').value == "") {
                Message('Error', 'Please Select  News Paper-1 of Date of Publication', 'error');
              <%--  document.getElementById('<%= txtPubDate3.ClientID %>').focus();--%>
                return false;
            }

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

            var NP2 = $("#ContentPlaceHolder1_txtnameofnewspapper2").val();
            if (NP2 == "" || NP2 == null || np2 == undefined) {
                Message('Error', 'Please Enter Name of the News Papeer-2', 'error');
                $("#ContentPlaceHolder1_txtnameofnewspapper2").val("");
                return false;
            }

            //var PubDate4 = $("#ContentPlaceHolder1_txtPubDate4").val();
            //if (PubDate4 == "" || PubDate4 == null || PubDate4 == undefined) {
            //    Message('Error', 'Please Enter Date', 'error');
            //    $("#ContentPlaceHolder1_txtPubDate4").val("");
            //    return false;
            //}
            if (document.getElementById('<%= txtPubDate4.ClientID %>').value == "") {
                Message('Error', 'Please Select News Paper-2 of Date of Publication', 'error');
                <%--document.getElementById('<%= txtPubDate4.ClientID %>').focus();--%>
                return false;
            }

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


            var VillageWard = $("#ContentPlaceHolder1_txtVillSecretariatWard").val();
            if (VillageWard == "" || VillageWard == null || VillageWard == undefined) {
                Message('Error', 'Please Enter Village/Ward Secretariat', 'error');
                $("#ContentPlaceHolder1_txtVillSecretariatWard").val("");
                return false;
            }

            var PubDate5 = $("#ContentPlaceHolder1_txtPubDate5").val();
            if (PubDate5 == "" || PubDate5 == null || PubDate5 == undefined) {
                Message('Error', 'Please Enter Date', 'error');
                $("#ContentPlaceHolder1_txtPubDate5").val("");
                return false;
            }

            var filePf4 = document.getElementById('<%= fileProof4.ClientID %>');
            if (filePf4 == "" || filePf4 == null || filePf4 == undefined || filePf4.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Village/Ward Secretariat Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileProof4").val("");

                return false;
            }
            else if (filePf4 != null && filePf4.files != null && filePf4.files.length > 0 && typeof (filePf4.files) != undefined) {

                if (filePf4.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Village/Ward Secretariat Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileProof4").val("");
                    return false;
                }
            }

            var Grama = $("#ContentPlaceHolder1_txtGramapanchofc").val();
            if (Grama == "" || Grama == null || Grama == undefined) {
                Message('Error', 'Please Enter Grama Panchayat', 'error');
                $("#ContentPlaceHolder1_txtGramapanchofc").val("");
                return false;
            }

            var GramaDate = $("#ContentPlaceHolder1_txtDatepub").val();
            if (GramaDate == "" || GramaDate == null || GramaDate == undefined) {
                Message('Error', 'Please Enter Grama Panchayat Date', 'error');
                $("#ContentPlaceHolder1_txtDatepub").val("");
                return false;
            }
            var fileGrama = document.getElementById('<%= fileGramaPanchayat.ClientID %>');
            if (fileGrama == "" || fileGrama == null || fileGrama == undefined || fileGrama.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Grama Panchayat Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileGramaPanchayat").val("");

                return false;
            }
            else if (fileGrama != null && fileGrama.files != null && fileGrama.files.length > 0 && typeof (fileGrama.files) != undefined) {

                if (fileGrama.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Grama Panchayat Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileGramaPanchayat").val("");
                    return false;
                }
            }

            var Tahsildar = $("#ContentPlaceHolder1_txtTahsildar").val();
            if (Tahsildar == "" || Tahsildar == null || Tahsildar == undefined) {
                Message('Error', 'Please Enter Tahsildar/Muncipal Office', 'error');
                $("#ContentPlaceHolder1_txtTahsildar").val("");
                return false;
            }

            var TahsildarDate = $("#ContentPlaceHolder1_txtTahDate").val();
            if (TahsildarDate == "" || TahsildarDate == null || TahsildarDate == undefined) {
                Message('Error', 'Please Enter Tahsildar Date', 'error');
                $("#ContentPlaceHolder1_txtTahDate").val("");
                return false;
            }
            var fileTah = document.getElementById('<%= fileTah.ClientID %>');
            if (fileTah == "" || fileTah == null || fileTah == undefined || fileTah.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Tahsildar/Muncipal Office Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileTah").val("");

                return false;
            }
            else if (fileTah != null && fileTah.files != null && fileTah.files.length > 0 && typeof (fileTah.files) != undefined) {

                if (fileTah.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Tahsildar/Muncipal Office Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileTah").val("");
                    return false;
                }
            }

            var Beat = $("#ContentPlaceHolder1_txtBeat").val();
            if (Beat == "" || Beat == null || Beat == undefined) {
                Message('Error', 'Please Enter Beat of Tom-Tom', 'error');
                $("#ContentPlaceHolder1_txtBeat").val("");
                return false;
            }

            var BeatDate = $("#ContentPlaceHolder1_txtBeatDate").val();
            if (BeatDate == "" || BeatDate == null || BeatDate == undefined) {
                Message('Error', 'Please Enter Beat Date', 'error');
                $("#ContentPlaceHolder1_txtBeatDate").val("");
                return false;
            }
            var filefileBeat = document.getElementById('<%= fileBeat.ClientID %>');
            if (filefileBeat == "" || filefileBeat == null || filefileBeat == undefined || filefileBeat.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Beat of Tom-Tom Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileBeat").val("");

                return false;
            }
            else if (filefileBeat != null && filefileBeat.files != null && filefileBeat.files.length > 0 && typeof (filefileBeat.files) != undefined) {

                if (filefileBeat.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Beat of Tom-Tom Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileBeat").val("");
                    return false;
                }
            }

            if ($("#ContentPlaceHolder1_rdWebsite input:radio:checked").val() == undefined) {
                Message('Error', 'Please Select website of the appropriate Government', 'error');
                return false;
            }

            var website = $("#ContentPlaceHolder1_rdWebsite input:radio:checked").val();
            if (website == Y) {
                var Web = $("#ContentPlaceHolder1_txtWebsite").val();
                if (Web == "" || Web == null || Web == undefined) {
                    Message('Error', 'Please Enter Website', 'error');
                    $("#ContentPlaceHolder1_txtWebsite").val("");
                    return false;
                }

                var WebDate = $("#ContentPlaceHolder1_txtPubDate6").val();
                if (WebDate == "" || WebDate == null || WebDate == undefined) {
                    Message('Error', 'Please Enter Website Date', 'error');
                    $("#ContentPlaceHolder1_txtPubDate6").val("");
                    return false;
                }

                var filePf5 = document.getElementById('<%= fileProof5.ClientID %>');
                if (filePf5 == "" || filePf5 == null || filePf5 == undefined || filePf5.files.length == 0) {
                    Message('Error', 'Please Upload the Website of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof5").val("");

                    return false;
                }
                else if (filePf5 != null && filePf5.files != null && filePf5.files.length > 0 && typeof (filePf5.files) != undefined) {

                    if (filePf5.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload the Website of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof5").val("");
                        return false;
                    }

                }
            }
            if ($("#ContentPlaceHolder1_rdAffectedarea input:radio:checked").val() == undefined) {
                Message('Error', 'Please Select Affected Areas', 'error');
                return false;
            }

            var Manners = $("#ContentPlaceHolder1_rdAffectedarea input:radio:checked").val();
            if (Manners == Y) {
                var Man = $("#ContentPlaceHolder1_txtPubManner").val();
                if (Man == "" || Man == null || Man == undefined) {
                    Message('Error', 'Please Enter Published Manner', 'error');
                    $("#ContentPlaceHolder1_txtPubManner").val("");
                    return false;
                }

                var ManDate = $("#ContentPlaceHolder1_txtPubDate7").val();
                if (ManDate == "" || ManDate == null || ManDate == undefined) {
                    Message('Error', 'Please Enter Published Manner Date', 'error');
                    $("#ContentPlaceHolder1_txtPubDate7").val("");
                    return false;
                }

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
    </script>
    <script type="text/javascript">

        $('#ContentPlaceHolder1_rdWebsite').change(function () {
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
        $('#ContentPlaceHolder1_rdAffectedarea').change(function () {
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
    </script>


    <script type="text/javascript">
        function validatedata() {
            debugger;
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG input:radio:checked").val() == undefined) {

                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                return false;
            }

            if (document.getElementById('<%= ddlProject.ClientID %>').value == "00" || document.getElementById('<%= ddlProject.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProject.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlRequisition.ClientID %>').value == "00" || document.getElementById('<%= ddlRequisition.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisition No', 'error');
                document.getElementById('<%= ddlRequisition.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlfromc.ClientID %>').value == "00" || document.getElementById('<%= ddlfromc.ClientID %>').value == "") {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlfromc.ClientID %>').focus();
                return false;
            }




            if (document.getElementById('<%= txtGazetteNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Gazette No', 'error');
                document.getElementById('<%= txtGazetteNo.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate2.ClientID %>').value == "") {

                Message('Error', 'Please Select  Offical Gazette of Date of Publication', 'error');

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



            if (document.getElementById('<%= txtnameofnewspapper1.ClientID %>').value == null || document.getElementById('<%= txtnameofnewspapper1.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-1', 'error');
                document.getElementById('<%= txtnameofnewspapper1.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate3.ClientID %>').value == "") {
                Message('Error', 'Please Select  News Paper-1 of Date of Publication', 'error');

                return false;
            }



            var hdnfilePf2 = $("#ContentPlaceHolder1_txtfileProof2").val();
            if (hdnfilePf2 == "" || hdnfilePf2 == undefined) {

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


            if (document.getElementById('<%= txtnameofnewspapper2.ClientID %>').value == null || document.getElementById('<%= txtnameofnewspapper2.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-2', 'error');
                document.getElementById('<%= txtnameofnewspapper2.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPubDate4.ClientID %>').value == "") {
                Message('Error', 'Please Select News Paper-2 of Date of Publication', 'error');

                return false;
            }

            var hdnfilePf3 = $("#ContentPlaceHolder1_txtfileProof3").val();
            if (hdnfilePf3 == "" || hdnfilePf3 == undefined) {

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

            var VillageWard = $("#ContentPlaceHolder1_txtVillSecretariatWard").val();
            if (VillageWard == "" || VillageWard == null || VillageWard == undefined) {
                Message('Error', 'Please Enter Village/Ward Secretariat', 'error');
                $("#ContentPlaceHolder1_txtVillSecretariatWard").val("");
                return false;
            }

            var PubDate5 = $("#ContentPlaceHolder1_txtPubDate5").val();
            if (PubDate5 == "" || PubDate5 == null || PubDate5 == undefined) {
                Message('Error', 'Please Select Locality of Village/Ward Secretariat Date of Publication', 'error');
                $("#ContentPlaceHolder1_txtPubDate5").val("");
                return false;
            }

            var filePf4 = document.getElementById('<%= fileProof4.ClientID %>');
            if (filePf4 == "" || filePf4 == null || filePf4 == undefined || filePf4.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Village/Ward Secretariat Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileProof4").val("");

                return false;
            }
            else if (filePf4 != null && filePf4.files != null && filePf4.files.length > 0 && typeof (filePf4.files) != undefined) {

                if (filePf4.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Village/Ward Secretariat Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileProof4").val("");
                    return false;
                }
            }

            var Grama = $("#ContentPlaceHolder1_txtGramapanchofc").val();
            if (Grama == "" || Grama == null || Grama == undefined) {
                Message('Error', 'Please Enter Grama Panchayat', 'error');
                $("#ContentPlaceHolder1_txtGramapanchofc").val("");
                return false;
            }

            var GramaDate = $("#ContentPlaceHolder1_txtDatepub").val();
            if (GramaDate == "" || GramaDate == null || GramaDate == undefined) {
                Message('Error', 'Please Select Locality of Grama Panchayat Date of Publication', 'error');
                $("#ContentPlaceHolder1_txtDatepub").val("");
                return false;
            }
            var fileGrama = document.getElementById('<%= fileGramaPanchayat.ClientID %>');
            if (fileGrama == "" || fileGrama == null || fileGrama == undefined || fileGrama.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Grama Panchayat Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileGramaPanchayat").val("");

                return false;
            }
            else if (fileGrama != null && fileGrama.files != null && fileGrama.files.length > 0 && typeof (fileGrama.files) != undefined) {

                if (fileGrama.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Grama Panchayat Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileGramaPanchayat").val("");
                    return false;
                }
            }

            var Tahsildar = $("#ContentPlaceHolder1_txtTahsildar").val();
            if (Tahsildar == "" || Tahsildar == null || Tahsildar == undefined) {
                Message('Error', 'Please Enter Tahsildar/Muncipal Office', 'error');
                $("#ContentPlaceHolder1_txtTahsildar").val("");
                return false;
            }

            var TahsildarDate = $("#ContentPlaceHolder1_txtTahDate").val();
            if (TahsildarDate == "" || TahsildarDate == null || TahsildarDate == undefined) {
                Message('Error', 'Please Select Locality of Tahsildar/Muncipal Office Date of Publication', 'error');
                $("#ContentPlaceHolder1_txtTahDate").val("");
                return false;
            }
            var fileTah = document.getElementById('<%= fileTah.ClientID %>');
            if (fileTah == "" || fileTah == null || fileTah == undefined || fileTah.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Tahsildar/Muncipal Office Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileTah").val("");

                return false;
            }
            else if (fileTah != null && fileTah.files != null && fileTah.files.length > 0 && typeof (fileTah.files) != undefined) {

                if (fileTah.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Tahsildar/Muncipal Office Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileTah").val("");
                    return false;
                }
            }

            var Beat = $("#ContentPlaceHolder1_txtBeat").val();
            if (Beat == "" || Beat == null || Beat == undefined) {
                Message('Error', 'Please Enter Beat of Tom-Tom', 'error');
                $("#ContentPlaceHolder1_txtBeat").val("");
                return false;
            }

            var BeatDate = $("#ContentPlaceHolder1_txtBeatDate").val();
            if (BeatDate == "" || BeatDate == null || BeatDate == undefined) {
                Message('Error', 'Please Select Locality of Beat of Tom-Tom Date of Publication', 'error');
                $("#ContentPlaceHolder1_txtBeatDate").val("");
                return false;
            }
            var filefileBeat = document.getElementById('<%= fileBeat.ClientID %>');
            if (filefileBeat == "" || filefileBeat == null || filefileBeat == undefined || filefileBeat.files.length == 0) {
                Message('Error', 'Please Upload the  Locality of Beat of Tom-Tom Upload Supporting Proof', 'error');
                $("#ContentPlaceHolder1_fileBeat").val("");

                return false;
            }
            else if (filefileBeat != null && filefileBeat.files != null && filefileBeat.files.length > 0 && typeof (filefileBeat.files) != undefined) {

                if (filefileBeat.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the (c) Locality of Beat of Tom-Tom Upload Supporting Proof (.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_fileBeat").val("");
                    return false;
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

            return true;
        }
    </script>
</asp:Content>

