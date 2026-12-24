<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AwardEnquiryNoticeProfarmaGenaration.aspx.cs" Inherits="APRR.Views.AwardEnquiryNoticeProfarmaGenaration" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
        Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
    <style>
        .type-land table{margin:auto;width:100%;line-height:33px;background:#b6effb !important;border-radius:5px}
        .type-land label{
            margin-left:5px;
        }
        .type-land td{
            padding-left:5px;
        }
        .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
        }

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
            padding-top: 15px !important;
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
        #ContentPlaceHolder1_GrdAppro textarea {
            margin: 0px !important;
        }

        table#ContentPlaceHolder1_GrdAppro {
            border-color: #a7a3a3 !important;
        }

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
    </style>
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



                                <h5 style="text-align: center; font-size: 20px;">Award Enquiry Notice 
                                      

                                    <br class="auto-style1" />
                                </h5>

                            </div>
                            <br />
                        </div>
                    </div>

                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                             <div class="col-sm-3 type-land">
                                 <label>Land Type <span style="color: red">*</span>:</label>
                                <asp:RadioButtonList ID="rdosixblandtyp" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rdosixblandtyp_SelectedIndexChanged">
                                    <asp:ListItem  Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                    <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlprojectname" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlprojectname_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlreqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlreqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                           
                            <div class="col-sm-3">
                                <label>PN ID<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlpnid" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlpnid_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                
                                <label>DD ID <span style="color: red; font-weight: bold">*</span>:</label>
                                <asp:DropDownList ID="ddlDDID" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Survey No<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlsurveyno" runat="server" CssClass="form-control select2" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                           
                            <div class="col-sm-3" style="text-align: left">
                                <asp:Button ID="btnGenerate" runat="server" class="btn btn-primary mt-4" Text="Get Details" OnClientClick="return validatedata();" OnClick="btnGenerate_Click" />&nbsp;
                            </div>
                        </div>



                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />
                        <asp:PostBackTrigger ControlID="ddlreqNo" />
                        <asp:PostBackTrigger ControlID="ddlpnid" />
                        <asp:PostBackTrigger ControlID="btnGenerate" />
                        <asp:PostBackTrigger ControlID="ddlsurveyno" />
                    </Triggers>
                </asp:UpdatePanel>
                <div class="row">
                    <div class="table-responsive">
                        <div id="divdt" runat="server"> 
                            <div style="width: 100%;" align="center">
                                <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%"
                                    DocumentMapWidth="100%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                    BackColor="#dbdbdb" ShowParameterPrompts="true">
                                </rsweb:ReportViewer>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <script>
        function validatedata() {

            if ($('#ContentPlaceHolder1_rdosixblandtyp').find('input:checked').length == 0) {
                Message('Error', 'Please Select Land Type', 'error');
                $('#ContentPlaceHolder1_rdosixblandtyp').focus();
                return false;
            }
            if (document.getElementById('<%= ddlprojectname.ClientID %>').value == "00" || document.getElementById('<%= ddlprojectname.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlprojectname.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlreqNo.ClientID %>').value == "00" || document.getElementById('<%= ddlreqNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlreqNo.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlpnid.ClientID %>').value == "00" || document.getElementById('<%= ddlpnid.ClientID %>').value == "") {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlpnid.ClientID %>').focus();
                return false;
            }
             if (document.getElementById('<%= ddlDDID.ClientID %>').value == "00" || document.getElementById('<%= ddlDDID.ClientID %>').value == "") {
                Message('Error', 'Please Select DD ID', 'error');
                document.getElementById('<%= ddlpnid.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlsurveyno.ClientID %>').value == "00" || document.getElementById('<%= ddlsurveyno.ClientID %>').value == "") {
                Message('Error', 'Please Select Survey No.', 'error');
                document.getElementById('<%= ddlsurveyno.ClientID %>').focus();
                return false;
            }
           

            return true;
        }
    </script>
</asp:Content>
