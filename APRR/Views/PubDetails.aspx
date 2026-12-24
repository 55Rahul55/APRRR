<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PubDetails.aspx.cs" Inherits="APRR.Views.PubDetails" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
       <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
      <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
 
    <%--  <script src="../assets/bootstrap.min.js"></script>--%>
    <%-- <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

    
    <style>
        @media(max-width:420px) {
            #ContentPlaceHolder1_pnlform .btn {
                width: 100% !important;
                margin-bottom: 5px !important;
            }
        }

        .form-control {
            margin-bottom: 20px;
        }
        /*.form-control:disabled {
           background-color:#e9ecef;
        }*/
        .card-style1 {
            padding-top: 10px !important;
        }

        .datepicker td, .datepicker th {
            height: 35px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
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
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <div class="row">

                    <div class="clearfix">

                        <div class="col-md-16">
                            <div class="mb-2">

                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; color: #fff; border-radius: 20px; margin-bottom: 0px; font-size: 16px">Enter the Published Details of Declaration </h5>

                            </div>
                        </div>
                    </div>

                </div>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">

                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN ID<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>DD No<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                        </div>

                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlPN" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                    </Triggers>
                </asp:UpdatePanel>

                <%-- </ContentTemplate>

                </asp:UpdatePanel>--%>
                <asp:Panel ID="pnlform" runat="server" CssClass="">

                    <div class="row">

                        <div class="col-sm-3">
                            <label>Upload the Published Declaration <span style="color: red">*</span>:</label>

                            <asp:FileUpload ID="filepublished" CssClass="form-control" runat="server"></asp:FileUpload>

                        </div>
                        <%--id="divFilepublished" runat="server" visible="false"--%>
                        <div class="col-sm-3" id="divFilepublished" runat="server" visible="false">
                            <asp:HiddenField ID="txtFilepublished" runat="server" />
                            <asp:HyperLink ID="h1Filepublishedview" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Declaration Published <span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate1" runat="server" CssClass="form-control dtp" onkeypress="return false;" AutoComplete="off" Style="margin: 0px;"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row" style="margin: 0px;">

                        <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; border-radius: 20px; color: #fff; font-size: 16px">Publication of Declaration is published in the following manner (U/s 19(4) of the RFCT in LAR&R ACT, 2013) </h5>

                    </div>
                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-2">
                            <label><b>(a) Official Gazette</b> <span style="color: red">*</span>:</label>
                        </div>
                        <%-- <div class="col-sm-3">
                            
                            <asp:RadioButtonList ID="rdGazette" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>--%>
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

                            <asp:HiddenField ID="txtfileProof1" runat="server" />
                            <asp:HyperLink ID="h1fileProof1View" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>

                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                        <div class="col-sm-9">
                            <label><b>(b) News Paper</b> (in two daily newspapers being circulated in the locality, of such area of which one shall be in the regional language)  <span style="color: red">*</span>:</label>
                        </div>
                        <%-- <div class="col-sm-3">
                            <asp:RadioButtonList ID="rdNews" runat="server"
                                RepeatDirection="Horizontal">
                                <asp:ListItem Value="Y" style="margin-left: 0px;">Yes</asp:ListItem>
                                <asp:ListItem Value="N" style="margin-left: 20px;">No</asp:ListItem>
                            </asp:RadioButtonList>
                        </div>--%>
                    </div>

                    <div class="row" style="margin-top: 10px">
                        <%--   <div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <%--onkeypress="return Valtxtfirstchar_alphanumericdot(event,this);"   onkeypress="validateAlphabets()"  --%>
                            <label>Name of the News Paper-1<span style="color: red">*</span>:</label>
                            <%--  <asp:TextBox ID="txtnameofnewpapper1" runat="server" MaxLength="75" AutoComplete="off" CssClass="form-control" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>--%>
                            <asp:DropDownList ID="ddlNewsPaper1" runat="server" CssClass="form-control">
                            </asp:DropDownList>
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
                            <asp:HiddenField ID="txtfileProof2" runat="server" />
                            <asp:HyperLink ID="h1fileProof2view" Target="_blank" CssClass="btn btn-primary mt-4" runat="server" Visible="false">View / Download</asp:HyperLink>
                        </div>
                    </div>
                    <div class="row">
                        <%--   <div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <label>Name of the News Paper-2<span style="color: red">*</span>:</label>
                            <%--<asp:TextBox ID="txtnameofnewpapper2" runat="server" MaxLength="75" AutoComplete="off" CssClass="form-control" onkeyup="return AllowSpace(this.id)" onkeypress="validateAlphabets()"></asp:TextBox>--%>
                            <asp:DropDownList ID="ddlNewsPaper2" runat="server" CssClass="form-control">
                            </asp:DropDownList>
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
                            <asp:HiddenField ID="txtfileProof3" runat="server" />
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
                        <%--<div class="col-sm-3"></div>--%>
                        <div class="col-sm-3">
                            <label>Locality <span style="color: red">*</span>:</label>
                            <asp:DropDownList ID="ddlLocality" runat="server" CssClass="form-control">
                                <asp:ListItem Value="0">Select</asp:ListItem>
                                <asp:ListItem Value="1">Panchayat</asp:ListItem>
                                <asp:ListItem Value="2">Municipality</asp:ListItem>
                                <asp:ListItem Value="3">Municipal Corporation</asp:ListItem>
                                <asp:ListItem Value="4">Office of the District Collector</asp:ListItem>
                                <asp:ListItem Value="5">Office of the Sub-Divisional Magistrate and the Tehsil</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-3">
                            <label>Publication No.<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPublicationNo" runat="server" CssClass="form-control" onkeypress="validateGazette()" onkeyup="return AllowSlashes(this.id)" AutoComplete="off" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Date of Publication<span style="color: red">*</span>:</label>
                            <asp:TextBox ID="txtPubDate5" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                        </div>
                        <div class="col-sm-3">
                            <label>Upload Supporting Proof <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="fileProof4" CssClass="form-control" runat="server"></asp:FileUpload>

                        </div>
                        <div class="col-sm-12 mb-2">
                            <asp:HiddenField ID="txtfileProof4" runat="server" />
                            <asp:HyperLink ID="h1fileProof4view" Target="_blank" CssClass="btn btn-primary pull-right" runat="server" Visible="false">View / Download</asp:HyperLink>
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
                    <div class="row">
                        <div class="d-flex justify-content-end">
                            <asp:Button ID="btnSubmit" runat="server" class="btn btn-primary" OnClientClick="return validatedata();" OnClick="btnSubmit_Click" Text="Submit" />
                            <%--OnClientClick="return validatedata();"--%>
                            <%--    OnClientClick="return validatedata();" OnClick="btnGenerate_Click"--%>
                        </div>
                    </div>

                </asp:Panel>



            </div>
        </div>

    </section>
    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
            //if (iKeyCode == 47 && iKeyCode == 92) {
            //    return true;
            //}
        }
        //function OnlyAlphabets(e) {
        //    var regex = new RegExp("^[ a-zA-Z]+$");
        //    var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
        //    if (regex.test(str)) {
        //        return true;
        //    }
        //    e.preventDefault();
        //    return false;
        //}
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
            //minDate: new Date(Cyear, Cmonth, Cdate), //Past Dates Not Allowed Future Dates Allowed
            //minDate: date,
            // minDate: new Date(Cyear, Cmonth, Cdate),
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",


        });
        //asp:HiddenField ID="hdnDate2" runat="server"/>
    </script>



    <%-- <script type="text/javascript">
        $(function () {
            var date = new Date();
            var currentDate = date.getDate();
            $('#ContentPlaceHolder1_txtPubDate1').datepicker({
                changeMonth: true,
                changeYear: true,
                endDate: "currentDate",
                maxDate: 0,
                format: "dd/mm/yyyy",
                autoclose: true
                //maxDate: new Date(currentYear, currentMonth, currentDate)

            });
        });

    </script>--%>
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
        function validatedata() {

            if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00" || document.getElementById('<%= ddlProjectName.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlReqNo.ClientID %>').value == "00" || document.getElementById('<%= ddlReqNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisition No', 'error');
                document.getElementById('<%= ddlReqNo.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlPN.ClientID %>').value == "00" || document.getElementById('<%= ddlPN.ClientID %>').value == "") {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPN.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlDDID.ClientID %>').value == "00" || document.getElementById('<%= ddlDDID.ClientID %>').value == "") {
                Message('Error', 'Please Select DD No', 'error');
                document.getElementById('<%= ddlDDID.ClientID %>').focus();
                return false;
            }

            debugger;

            var hdnfilepublished = $("#ContentPlaceHolder1_txtFilepublished").val();
            if (hdnfilepublished == "" || hdnfilepublished == undefined) {
                //var filepublished = $("#ContentPlaceHolder1_filepublished").val();
                var filepublished = document.getElementById('<%= filepublished.ClientID %>');
                if (filepublished == "" || filepublished == null || filepublished == undefined || filepublished.files.length == 0) {
                    Message('Error', 'Please Upload the Published Declaration', 'error');
                    $("#ContentPlaceHolder1_filepublished").val("");

                    return false;
                }


                else if (filepublished != null && typeof (filepublished.files) != undefined) {
                    if (filepublished.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload the Published Declaration (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_filepublished").val("");
                        return false;
                    }
                }


            }






            if (document.getElementById('<%= txtPubDate1.ClientID %>').value == "") {
                Message('Error', 'Please Select Date of Declaration Published', 'error');
               <%-- document.getElementById('<%= txtPubDate1.ClientID %>').focus();--%>
                return false;
            }

            //Gazette
            //if ($('#ContentPlaceHolder1_rdGazette').find('input:checked').length == 0) {
            //    Message('Error', 'Please Select (a) Offical Gazette', 'error');
            //    $('#ContentPlaceHolder1_rdGazette').focus();
            //    return false;
            //}


            //if ($('#ContentPlaceHolder1_rdGazette').find('input:checked').val() == "Y")
            //{

            if (document.getElementById('<%= txtGazetteNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Gazette No', 'error');
                document.getElementById('<%= txtGazetteNo.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate2.ClientID %>').value == "") {
                Message('Error', 'Please Select Offical Gazette of Date of Publication', 'error');
              <%--  document.getElementById('<%= txtPubDate2.ClientID %>').focus();--%>
                return false;
            }

            var hdnfilePf1 = $("#ContentPlaceHolder1_txtfileProof1").val();
            if (hdnfilePf1 == "" || hdnfilePf1 == undefined) {
                //var filePf1 = $("#ContentPlaceHolder1_fileProof1").val();
                var filePf1 = document.getElementById('<%= fileProof1.ClientID %>');
                if (filePf1 == "" || filePf1 == null || filePf1 == undefined || filePf1.files.length == 0) {
                    Message('Error', 'Please Upload  the Offical Gazette of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof1").val("");

                    return false;
                }
                else if (filePf1 != null && filePf1.files != null && filePf1.files.length > 0 && typeof (filePf1.files) != undefined) {

                    if (filePf1.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload  the Offical Gazette of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof1").val("");
                        return false;
                    }

                }
            }

            // }

            //News Paper


            //if ($('#ContentPlaceHolder1_rdNews').find('input:checked').length == 0) {
            //    Message('Error', 'Please Select (b) News Paper (in two daily newspapers being circulated in the locality, of such area of which one shall be in the regional language)', 'error');
            //    $('#ContentPlaceHolder1_rdNews').focus();
            //    return false;
            //}
            //if ($('#ContentPlaceHolder1_rdNews').find('input:checked').val() == "Y") //radio button open function
            //{

            <%--if (document.getElementById('<%= txtnameofnewpapper1.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-1', 'error');
                document.getElementById('<%= txtnameofnewpapper1.ClientID %>').focus();
                return false;
            }--%>
            if (document.getElementById('<%= ddlNewsPaper1.ClientID %>').value == "0" || document.getElementById('<%= ddlNewsPaper1.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the News Paper-1', 'error');
                document.getElementById('<%= ddlNewsPaper1.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPubDate3.ClientID %>').value == "") {
                Message('Error', 'Please Select News Paper-1 of Date of Publication', 'error');
               <%-- document.getElementById('<%= txtPubDate3.ClientID %>').focus();--%>
                return false;
            }

            var hdnfilePf2 = $("#ContentPlaceHolder1_txtfileProof2").val();
            if (hdnfilePf2 == "" || hdnfilePf2 == undefined) {
                //var filePf2 = $("#ContentPlaceHolder1_fileProof2").val();
                var filePf2 = document.getElementById('<%= fileProof2.ClientID %>');
                if (filePf2 == "" || filePf2 == null || filePf2 == undefined || filePf2.files.length == 0) {
                    Message('Error', 'Please Upload the News  Paper-1 of Upload Supporting Proof', 'error');
                    $("#ContentPlaceHolder1_fileProof2").val("");

                    return false;
                }
                else if (filePf2 != null && filePf2.files != null && filePf2.files.length > 0 && typeof (filePf2.files) != undefined) {

                    if (filePf2.files[0].type != "application/pdf") {

                        Message('Error', 'Please Upload the News  Paper-1 of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof2").val("");
                        return false;
                    }

                }
            }





            <%--  if (document.getElementById('<%= txtnameofnewpapper2.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-2', 'error');
                document.getElementById('<%= txtnameofnewpapper2.ClientID %>').focus();
                return false;
            }--%>
            if (document.getElementById('<%= ddlNewsPaper2.ClientID %>').value == "0" || document.getElementById('<%= ddlNewsPaper2.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the News Paper-2', 'error');
                document.getElementById('<%= ddlNewsPaper2.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPubDate4.ClientID %>').value == "") {
                Message('Error', 'Please Select News Paper-2 of Date of Publication', 'error');
               <%-- document.getElementById('<%= txtPubDate4.ClientID %>').focus();--%>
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

                        Message('Error', 'Please  Upload the News Paper-2 of Upload Supporting Proof (.pdf file only)', 'error');
                        $("#ContentPlaceHolder1_fileProof3").val("");
                        return false;
                    }

                }
            }

            // }//Radiobutton close funciton




            //if ($('#ContentPlaceHolder1_rdLocality').find('input:checked').length == 0) {
            //    Message('Error', 'Please Select (c) Locality Publication (in the local language in the Panchayat, Municipality or Municipal Corporation, as the case may be, and in the offices of the District Collector, the Sub-Divisional Magistrate and the Tehsil ) ', 'error');
            //    $('#ContentPlaceHolder1_rdLocality').focus();
            //    return false;
            //}

            //if ($('#ContentPlaceHolder1_rdLocality').find('input:checked').val() == "Y")
            //{
            if (document.getElementById('<%= ddlLocality.ClientID %>').value == "0" || document.getElementById('<%= ddlLocality.ClientID %>').value == "") {
                Message('Error', 'Please Select Locality', 'error');
                document.getElementById('<%= ddlLocality.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPublicationNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Locality Of  Publication No.', 'error');
                document.getElementById('<%= txtPublicationNo.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtPubDate5.ClientID %>').value == "") {
                Message('Error', 'Please Select Locality Of Date of Publication', 'error');
               <%-- document.getElementById('<%= txtPubDate5.ClientID %>').focus();--%>
                    return false;
                }



                var hdnfilePf4 = $("#ContentPlaceHolder1_txtfileProof4").val();
                if (hdnfilePf4 == "" || hdnfilePf4 == undefined) {
                    //var filePf4 = $("#ContentPlaceHolder1_fileProof4").val();
                    var filePf4 = document.getElementById('<%= fileProof4.ClientID %>');
                    if (filePf4 == "" || filePf4 == null || filePf4 == undefined || filePf4.files.length == 0) {
                        Message('Error', 'Please Upload the Locality of Upload Supporting Proof', 'error');
                        $("#ContentPlaceHolder1_fileProof4").val("");

                        return false;
                    }
                    else if (filePf4 != null && filePf4.files != null && filePf4.files.length > 0 && typeof (filePf4.files) != undefined) {

                        if (filePf4.files[0].type != "application/pdf") {

                            Message('Error', 'Please Upload the Locality of Upload Supporting Proof (.pdf file only)', 'error');
                            $("#ContentPlaceHolder1_fileProof4").val("");
                            return false;
                        }

                    }
                }



            //}//radiobutton close funtion


                if ($('#ContentPlaceHolder1_rdWebsite').find('input:checked').length == 0) {
                    Message('Error', 'Please Select (d) Website (uploaded on the website of the appropriate Government)', 'error');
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
                        Message('Error', 'Please Select Website of Date of Publication', 'error');
                    <%--document.getElementById('<%= txtPubDate6.ClientID %>').focus();--%>
                    return false;
                }



                var hdnfilePf5 = $("#ContentPlaceHolder1_txtfileProof5").val();
                if (hdnfilePf5 == "" || hdnfilePf5 == undefined) {
                    //var filePf5 = $("#ContentPlaceHolder1_fileProof5").val();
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
                   <%-- document.getElementById('<%= txtPubDate7.ClientID %>').focus();--%>
                    return false;
                }


                var hdnfilePf6 = $("#ContentPlaceHolder1_txtfileProof6").val();
                if (hdnfilePf6 == "" || hdnfilePf6 == undefined) {
                    //var filePf6 = $("#ContentPlaceHolder1_fileProof6").val();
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

    <script type="text/javascript">
        //rdGazette  txtGazetteNo txtPubDate2 fileProof1
        //$(document).ready(function () {




        //$('#ContentPlaceHolder1_rdGazette').change(function () {
        //    if ($('#ContentPlaceHolder1_rdGazette').find('input:checked').val() == "Y") {
        //        $('#ContentPlaceHolder1_txtGazetteNo').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtPubDate2').attr("disabled", false);
        //        $('#ContentPlaceHolder1_fileProof1').attr("disabled", false);
        //    }
        //    else {
        //        $('#ContentPlaceHolder1_txtGazetteNo').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtGazetteNo').val("");
        //        $('#ContentPlaceHolder1_txtPubDate2').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtPubDate2').val("");
        //        $('#ContentPlaceHolder1_fileProof1').attr("disabled", true);
        //        $('#ContentPlaceHolder1_fileProof1').val("");
        //    }
        //});
        //rdNews txtnameofnewpapper1 txtPubDate3 fileProof2
        //$('#ContentPlaceHolder1_rdNews').change(function () {
        //    if ($('#ContentPlaceHolder1_rdNews').find('input:checked').val() == "Y") {
        //        $('#ContentPlaceHolder1_txtnameofnewpapper1').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtPubDate3').attr("disabled", false);
        //        $('#ContentPlaceHolder1_fileProof2').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtnameofnewpapper2').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtPubDate4').attr("disabled", false);
        //        $('#ContentPlaceHolder1_fileProof3').attr("disabled", false);
        //    }
        //    else {
        //        $('#ContentPlaceHolder1_txtnameofnewpapper1').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtnameofnewpapper1').val("");
        //        $('#ContentPlaceHolder1_txtPubDate3').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtPubDate3').val("");
        //        $('#ContentPlaceHolder1_fileProof2').attr("disabled", true);
        //        $('#ContentPlaceHolder1_fileProof2').val("");
        //        $('#ContentPlaceHolder1_txtnameofnewpapper2').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtnameofnewpapper2').val("");
        //        $('#ContentPlaceHolder1_txtPubDate4').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtPubDate4').val("");
        //        $('#ContentPlaceHolder1_fileProof3').attr("disabled", true);
        //    } $('#ContentPlaceHolder1_fileProof3').val("");
        //});
        //ContentPlaceHolder1_rdLocality ddlLocality txtPubDate5 fileProof4
        //$('#ContentPlaceHolder1_rdLocality').change(function () {
        //    if ($('#ContentPlaceHolder1_rdLocality').find('input:checked').val() == "Y") {
        //        $('#ContentPlaceHolder1_ddlLocality').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtPubDate5').attr("disabled", false);
        //        $('#ContentPlaceHolder1_fileProof4').attr("disabled", false);
        //        $('#ContentPlaceHolder1_txtPublicationNo').attr("disabled", false);
        //    }
        //    else {
        //        $('#ContentPlaceHolder1_ddlLocality').attr("disabled", true);
        //        $('#ContentPlaceHolder1_ddlLocality').val("0");
        //        $('#ContentPlaceHolder1_txtPubDate5').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtPubDate5').val("");
        //        $('#ContentPlaceHolder1_fileProof4').attr("disabled", true);
        //        $('#ContentPlaceHolder1_fileProof4').val("");
        //        $('#ContentPlaceHolder1_txtPublicationNo').attr("disabled", true);
        //        $('#ContentPlaceHolder1_txtPublicationNo').val("");
        //    }
        //});
        //ContentPlaceHolder1_rdWebsite txtWebsite txtPubDate6 fileProof5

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

        //});
    </script>


</asp:Content>
