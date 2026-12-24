<%@ Page Title="" Language="C#" MasterPageFile="~/Views/AppendixLAO.Master" AutoEventWireup="true" CodeBehind="Appendix2_CO.aspx.cs" Inherits="APRR.Views.Appendix2_CO" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-control {
            margin-bottom: 20px;
            height: 40px;
        }
        
        .on-lable label {
            float: left;
            width: 70%;
        }

        label {
            font-weight: 600;
            font-size: 15px;
            height: 50px;
            padding: 5px;
            padding-left: 8px;
        }

        .backs {
            background: #0000001f !important;
            overflow: hidden;
        }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 5px;
        }

        .remarks .form-control {
            height: 52px;
        }

        .file-s {
            margin-bottom: 20px;
        }

            .file-s input {
                width: 100%;
                padding: 2px;
            }

        .contact-box table td {
            padding: 5px 10px !important;
        }

        .contact-box table tr {
            background: #fff !important;
        }
    </style>
    <style>
        .ajax__calendar.ajax_calendar_container {
            z-index: 100 !important;
        }

        .ajax__calendar_body {
            height: 200px !important;
        }

        /*.main-content {
            overflow: visible !important;
        }*/

        .ajax__calendar_dayname {
            width: 5px !important;
        }


        .ajax__calendar_container {
            width: 15% !important;
        }
        /*all days*/
        .ajax__calendar {
            width: 130% !important;
        }

        .ajax__calendar_body {
            width: 100% !important;
        }

        .ajax__calendar_container TABLE {
            width: 100% !important;
        }

        .ajax__calendar_days {
            width: 100% !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix - II </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>

                        <div class="row">
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Name of the Project <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtProjectName" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                    <asp:TextBox ID="txtProjId" runat="server" Visible="false"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Name of the Department / Government/ Company,Local Authority,Institution <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtDeptName" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Purpose of Acquisition(in detail) <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtPurposeofAcquisition" TextMode="MultiLine" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition21" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>

                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition21">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label>Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksofReqisition21" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>

                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition21a" runat="server" RepeatDirection="Horizontal" Class="table-y">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition21a">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label>Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksRequisition21a" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>


                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Whether the requisition is filed u/s 2(2)(a) or (b) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisition22ab" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisition22ab">
                                        <div class="row">
                                            <div class="col-sm-4">
                                                <div class="backs">
                                                    <label>Remarks <span style="color: red">*</span>:</label>
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtRemarksRequisition22ab" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtManyFamiliesareaffected" runat="server" TextMode="Number" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">

                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Whether the requisition is filed u/s 40 of the Act <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:RadioButtonList ID="radionrequisitionAct40" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                        <asp:ListItem Value="N">No</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>

                                <div class="col-md-4">
                                    <div id="divRadionrequisitionAct40">

                                        <div class="row">
                                            <div class="col-sm-4 on-lable">
                                                <div class="backs">
                                                    <label id="lblRadionrequisitionAct40"></label>
                                                    <span style="color: red">*</span>:
                                                </div>
                                            </div>
                                            <div class="col-sm-8 remarks">
                                                <asp:TextBox ID="txtWhatground" runat="server" CssClass="form-control"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="row">

                                    <div class="col-sm-5" style="padding-right: 0px;">
                                        <div class="backs">
                                            <label>Has the land to be acquired already been taken over from the owners by private negotiation? <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" style="margin-left: 10px;">
                                        <asp:RadioButtonList ID="radiolandtobeacquiredalready" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>

                                    <div class="col-md-4">
                                        <div id="DivRemarksRadiolandtobeacquiredalready">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="backs">
                                                        <label>Reasons <span style="color: red">*</span>:</label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-8 remarks">
                                                    <asp:TextBox ID="txtRemarksLandtobeacquiredalready" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>

                                    </div>

                                </div>
                                <div id="DivRadiolandtobeacquiredalready">
                                    <div class="row">
                                        <div class="col-sm-5">
                                            <div class="backs">
                                                <label>On What Date <span style="color: red">*</span>:</label>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <asp:TextBox ID="txtWhatDate" runat="server" CssClass="form-control"></asp:TextBox>
                                            <ajax:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy"
                                                OnClientDateSelectionChanged="CheckDate" TargetControlID="txtWhatDate">
                                            </ajax:CalendarExtender>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-5">
                                            <div class="backs">
                                                <label>On what terms(state the terms of negotiation in short)<span style="color: red">*</span>:</label>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <asp:TextBox ID="txtWhatterms" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-5">
                                            <div class="backs">
                                                <label>Please Attach the copy of terms of negotiation<span style="color: red">*</span>:</label>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <div class="file-s">
                                                <asp:FileUpload ID="FileAttachofnegotiation" runat="server" />
                                            </div>
                                        </div>
                                        <div class="col-sm-4">
                                            <asp:TextBox ID="txtNegotiationFilePath" Visible="false" MaxLength="50" runat="server">
                                            </asp:TextBox>
                                            <asp:HyperLink ID="btntxtNegotiationFilePath" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                        </div>
                                        <%--<div class="col-sm-4">
                                            <div id="divFilenegotiation" runat="server">
                                                <table class="table table-bordered">
                                                    <thead>
                                                        <tr>
                                                            <td>File Name</td>
                                                            <td>Action</td>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <asp:Label ID="lblFilenegotiation" runat="server"></asp:Label>
                                                                <asp:HiddenField ID="hiddenFilenegotiation" runat="server" />
                                                            </td>
                                                            <td>
                                                                <asp:Button ID="btnFilenegotiation" runat="server" OnClick="btnFilenegotiation_Click" Text="View" />
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </table>
                                            </div>
                                        </div>--%>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-5" style="padding-right: 0px">
                                        <div class="backs">
                                            <label>Date of issue of administrative approval for the project<span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" style="margin-left: 10px">
                                        <asp:TextBox ID="txtDateofadministrativeapproval" runat="server" CssClass="form-control"></asp:TextBox>
                                        <ajax:CalendarExtender ID="CalendarExtender2" runat="server" Format="dd/MM/yyyy" 
                                            OnClientDateSelectionChanged="CheckDate" TargetControlID="txtDateofadministrativeapproval"></ajax:CalendarExtender>

                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-5" style="padding-right: 0px">
                                        <div class="backs">
                                            <label>Please Attach the administrative approval copy of the project<span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" style="padding-right: 0px">
                                        <div class="file-s" style="margin-left: 10px">
                                            <asp:FileUpload ID="FileUploadadministrativeapproval" runat="server" />
                                        </div>

                                    </div>
                                    <div class="col-sm-4">
                                        <asp:TextBox ID="txtAdminprojectFilePath" Visible="false" MaxLength="50" runat="server">
                                        </asp:TextBox>
                                        <asp:HyperLink ID="btnAdminFilePath" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                    </div>
                                    <%-- <div class="col-sm-4">
                                        <div id="divFileAdminApprove" runat="server">
                                            <table class="table table-bordered">
                                                <thead>
                                                    <tr>
                                                        <td>File Name</td>
                                                        <td>Action</td>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td>
                                                            <asp:Label ID="lblFileAdminApprove" runat="server"></asp:Label>
                                                            <asp:HiddenField ID="hiddenFileAdminApprove" runat="server" />
                                                        </td>
                                                        <td>
                                                            <asp:Button ID="btnFileAdminApprove" OnClick="btnFileAdminApprove_Click" runat="server" Text="View" />
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>
                                    </div>--%>
                                </div>
                                <div class="row">

                                    <div class="col-sm-5" style="padding-right: 0px">
                                        <div class="backs">
                                            <label>if requisition is field after 6 weeks from the date of administrative approval for the project <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:RadioButtonList ID="radiorequisitionisfieldafter" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>

                                    <div class="col-md-4">
                                        <div id="Divradiorequisitionisfieldafter">
                                            <div class="row">
                                                <div class="col-sm-4">
                                                    <div class="backs">
                                                        <label>Remarks <span style="color: red">*</span>:</label>
                                                    </div>
                                                </div>
                                                <div class="col-sm-8 remarks">
                                                    <asp:TextBox ID="txtRemarksrequisitionisfieldafter" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-5" style="padding-right: 0px">
                                        <div class="backs">
                                            <label>Reasons for delay in filling requisition <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" style="margin-left: 10px">
                                        <asp:TextBox ID="txtResonsfordelayinfilingrequisition" TextMode="MultiLine" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-5" style="padding-right: 0px">
                                        <div class="backs">
                                            <label>By what time possession of the land is required <span style="color: red">*</span>:</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" style="margin-left: 10px">
                                        <asp:TextBox ID="txtpossessionofthelandisrequried" runat="server" CssClass="form-control"></asp:TextBox>
                                        <ajax:CalendarExtender ID="CalendarExtender3" runat="server" OnClientDateSelectionChanged="CheckDate" Format="dd/MM/yyyy" TargetControlID="txtpossessionofthelandisrequried"></ajax:CalendarExtender>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="float-end">
                                    <asp:Button ID="btnBack" runat="server" class="btn btn-primary" Text="Back" OnClick="btnBack_Click" />
                                    <%--<asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save & Continue" OnClick="btnSave_Click" OnClientClick="return validate();" />--%>
                                    <asp:Button ID="btnNext" runat="server" CssClass="btn btn-primary" Text="Next" OnClick="btnNext_Click" />
                                </div>
                            </div>
                    </ContentTemplate>
                    <Triggers>
                      <%--  <asp:PostBackTrigger ControlID="btnSave" />--%>
                        <%-- <asp:PostBackTrigger ControlID="btnFileAdminApprove" />
                        <asp:PostBackTrigger ControlID="btnFilenegotiation" />--%>
                    </Triggers>
                </asp:UpdatePanel>


            </div>
        </div>

    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(function () {
            if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'Y') {
                $('#divRadionrequisition21').show();
            }
            else if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'N') {
                $('#divRadionrequisition21').show();
            }
            else {
                $('#divRadionrequisition21').hide();
            }
            if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() == 'Y') {
                $('#divRadionrequisition21').show();
            }
            else if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() == 'N') {
                $('#divRadionrequisition21').show();
            }
            else {
                $('#divRadionrequisition21a').hide();
            }
            if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'Y') {
                $('#divRadionrequisition22ab').show();
            }
            else if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'N') {
                $('#divRadionrequisition22ab').show();
            }
            else {
                $('#divRadionrequisition22ab').hide();
            }

            if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                $('#lblRadionrequisitionAct40').text("");
                $('#lblRadionrequisitionAct40').text("On What ground?");
                $('#divRadionrequisitionAct40').show();
            }
            else if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'N') {
                $('#lblRadionrequisitionAct40').text("");
                $('#divRadionrequisitionAct40').show();
                $('#lblRadionrequisitionAct40').text("Remarks");
            }
            else {
                $('#divRadionrequisitionAct40').hide();
            }
            if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                $('#DivRadiolandtobeacquiredalready').show();
                $('#DivRemarksRadiolandtobeacquiredalready').hide();
            }
            else if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                $('#DivRadiolandtobeacquiredalready').hide();
                $('#DivRemarksRadiolandtobeacquiredalready').show();
            }
            else {
                $('#DivRadiolandtobeacquiredalready').hide();
                $('#DivRemarksRadiolandtobeacquiredalready').hide();
            }

            if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                $('#Divradiorequisitionisfieldafter').show();
            }
            else if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                $('#Divradiorequisitionisfieldafter').show();
            }
            else {

                $('#Divradiorequisitionisfieldafter').hide();
            }

            $('#<%=radionrequisition21.ClientID%> input').change(function () {
                debugger;
                if ($("#<%=radionrequisition21.ClientID%> input:checked").val() == 'Y') {
                    $('#divRadionrequisition21').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value = "";
                }
                else {
                    $('#divRadionrequisition21').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value = "";
                }
            });
            $('#<%=radionrequisition21a.ClientID%> input').change(function () {
                debugger;
                if ($('#<%=radionrequisition21.ClientID%> input:checked').val() == 'Y') {
                    $('#divRadionrequisition21a').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value = "";
                }
                else {
                    $('#divRadionrequisition21a').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value = "";
                }
            });
            $('#<%=radionrequisition22ab.ClientID%> input').change(function () {
                debugger;
                if ($('#<%=radionrequisition22ab.ClientID%> input:checked').val() == 'Y') {
                    $('#divRadionrequisition22ab').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value = "";
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value = "";
                    $('#divRadionrequisition22ab').show();
                }
            });
            $('#<%=radionrequisitionAct40.ClientID%> input').change(function () {
                debugger;
                $('#lblRadionrequisitionAct40').text("");
                if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                    document.getElementById('ContentPlaceHolder1_txtWhatground').value = "";
                    $('#lblRadionrequisitionAct40').text("");
                    $('#lblRadionrequisitionAct40').text("On What ground?");
                    $('#divRadionrequisitionAct40').show();
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtWhatground').value = "";
                    $('#lblRadionrequisitionAct40').text("");
                    $('#divRadionrequisitionAct40').show();
                    $('#lblRadionrequisitionAct40').text("Remarks");
                }
            });
            $('#<%=radiolandtobeacquiredalready.ClientID%> input').change(function () {
                debugger;
                if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                    document.getElementById('ContentPlaceHolder1_txtWhatDate').value = "";
                    document.getElementById('ContentPlaceHolder1_txtWhatterms').value = "";
                    document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value = "";
                    document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value = "";
                    $('#DivRadiolandtobeacquiredalready').show();
                    $('#DivRemarksRadiolandtobeacquiredalready').hide();
                }
                else {
                    document.getElementById('ContentPlaceHolder1_txtWhatDate').value = "";
                    document.getElementById('ContentPlaceHolder1_txtWhatterms').value = ""
                    document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value = "";
                    document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value = ""
                    $('#DivRadiolandtobeacquiredalready').hide();
                    $('#DivRemarksRadiolandtobeacquiredalready').show();
                }
            });
            $('#<%=radiorequisitionisfieldafter.ClientID%> input').change(function () {
                debugger;
                if ($('#<%=radiorequisitionisfieldafter.ClientID%> input:checked').val() == 'Y') {
                    $('#Divradiorequisitionisfieldafter').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value = "";
                }
                else {
                    $('#Divradiorequisitionisfieldafter').show();
                    document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value = "";
                }
            });
        });
        function validate() {
            debugger;
            if (document.getElementById('ContentPlaceHolder1_txtPurposeofAcquisition').value == "") {
                Message('Error', 'Please Enter Purpose of Acquisition(in detail) ', 'error');
                document.getElementById('ContentPlaceHolder1_txtPurposeofAcquisition').focus();
                return false;
            }
            if ($('#ContentPlaceHolder1_radionrequisition21').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control', 'error');
                $('#ContentPlaceHolder1_radionrequisition21').focus();
                return false;
            }
            if ($("#<%=radionrequisition21.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksofReqisition21').value == "") {
                    Message('Error', 'Please Enter Remarks of Whether the requisition is filed u/s 2(1) of the act by the Government / Department for its own use hold and control', 'error');
                    $('#ContentPlaceHolder1_txtRemarksofReqisition21').focus();
                    return false;
                }
            }

            if ($('#ContentPlaceHolder1_radionrequisition21a').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisition21a').focus();
                return false;
            }
            if ($("#<%=radionrequisition21a.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksRequisition21a').value == "") {
                    Message('Error', 'Please Enter Remarks of  Whether the requisition is filed u/s 2(1)(a) to 2(1)(f) of the Act', 'error');
                    $('#ContentPlaceHolder1_txtRemarksRequisition21a').focus();
                    return false;
                }
            }
            if ($('#ContentPlaceHolder1_radionrequisition22ab').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 2(2)(a) or (b) of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisition22ab').focus();
                return false;
            }
            if ($("#<%=radionrequisition22ab.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksRequisition22ab').value == "") {
                    Message('Error', 'Please Enter Remarks of  Whether the requisition is filed u/s 2(2)(a) or (b) of the Act', 'error');
                    $('#ContentPlaceHolder1_txtRemarksRequisition22ab').focus();
                    return false;
                }
            }
            if (document.getElementById('ContentPlaceHolder1_txtManyFamiliesareaffected').value == "") {
                Message('Error', 'Please Enter How Many Families are affected as described u/s 3(c)(i) to(vi) of the Act ', 'error');
                document.getElementById('ContentPlaceHolder1_txtManyFamiliesareaffected').focus();
                return false;
            }
            if ($('#ContentPlaceHolder1_radionrequisitionAct40').find('input:checked').length == 0) {
                Message('Error', 'Please Select Whether the requisition is filed u/s 40 of the Act', 'error');
                $('#ContentPlaceHolder1_radionrequisitionAct40').focus();
                return false;
            }
            if ($("#<%=radionrequisitionAct40.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtWhatground').value == "") {
                    if ($('#<%=radionrequisitionAct40.ClientID%> input:checked').val() == 'Y') {
                        Message('Error', 'Please Enter on What ground?  ', 'error');
                    }
                    else {
                        Message('Error', 'Please Enter on Remarks  ', 'error');

                    }
                    document.getElementById('ContentPlaceHolder1_txtWhatground').focus();
                    return false;
                }
            }

            if ($('#ContentPlaceHolder1_radiolandtobeacquiredalready').find('input:checked').length == 0) {
                Message('Error', 'Please Select Has the land to be acquired already been taken over from the owners by private negotiation?', 'error');
                $('#ContentPlaceHolder1_radiolandtobeacquiredalready').focus();
                return false;
            }
            if ($("#<%=radiolandtobeacquiredalready.ClientID%> input:checked").val() != '') {

                if ($('#<%=radiolandtobeacquiredalready.ClientID%> input:checked').val() == 'Y') {
                    if (document.getElementById('ContentPlaceHolder1_txtWhatDate').value == "") {
                        Message('Error', 'Please Select on What Date ', 'error');
                        document.getElementById('ContentPlaceHolder1_txtWhatDate').focus();
                        return false;
                    }
                    if (document.getElementById('ContentPlaceHolder1_txtWhatterms').value == "") {
                        Message('Error', 'Please Enter On what terms(state the terms of negotiation in short) ', 'error');
                        document.getElementById('ContentPlaceHolder1_txtWhatterms').focus();
                        return false;
                    }
                    var y = document.getElementById('<%=FileAttachofnegotiation.ClientID %>').value;
                    if (y == '' && document.getElementById('ContentPlaceHolder1_txtNegotiationFilePath').value == "") {
                        Message('Error', 'Please Attach the copy of terms of negotiation', 'error');
                        document.getElementById('<%=FileAttachofnegotiation.ClientID %>').focus();
                        return false;
                    }
                }
                else {
                    if (document.getElementById('ContentPlaceHolder1_txtRemarksLandtobeacquiredalready').value == "") {
                        Message('Error', 'Please Enter Remarks of Has the land to be acquired already been taken over from the owners by private negotiation?', 'error');
                        $('#ContentPlaceHolder1_txtRemarksRequisition21a').focus();
                        return false;
                    }

                }


            }

            if (document.getElementById('ContentPlaceHolder1_txtDateofadministrativeapproval').value == "") {
                Message('Error', 'Please Select Date of issue of administrative approval for the project ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDateofadministrativeapproval').focus();
                return false;
            }
            //if ($('#ContentPlaceHolder1_FileUploadadministrativeapproval').find('input:checked').length == 0) {
            //    Message('Error', 'Please Attach the administrative approval copy of the project', 'error');
            //    $('#ContentPlaceHolder1_FileUploadadministrativeapproval').focus();
            //    return false;
            //}
            var x = document.getElementById('<%=FileUploadadministrativeapproval.ClientID %>').value;
            if (x == '' && document.getElementById('ContentPlaceHolder1_txtAdminprojectFilePath').value == "") {
                Message('Error', 'Please Attach the administrative approval copy of the project', 'error');
                document.getElementById('<%=FileUploadadministrativeapproval.ClientID %>').focus();
                return false;
            }
            if ($('#ContentPlaceHolder1_radiorequisitionisfieldafter').find('input:checked').length == 0) {
                Message('Error', 'Please Select if requisition is field after 6 weeks from the date of administrative approval for the project', 'error');
                $('#ContentPlaceHolder1_radiorequisitionisfieldafter').focus();
                return false;
            }
            if ($("#<%=radiorequisitionisfieldafter.ClientID%> input:checked").val() != '') {
                if (document.getElementById('ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').value == "") {
                    Message('Error', 'Please Enter Remarks of  if requisition is field after 6 weeks from the date of administrative approval for the project', 'error');
                    $('#ContentPlaceHolder1_txtRemarksrequisitionisfieldafter').focus();
                    return false;
                }
            }

            if (document.getElementById('ContentPlaceHolder1_txtResonsfordelayinfilingrequisition').value == "") {
                Message('Error', 'Please Enter Reasons for delay in filing requisition', 'error');
                document.getElementById('ContentPlaceHolder1_txtResonsfordelayinfilingrequisition').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtpossessionofthelandisrequried').value == "") {
                Message('Error', 'Please Select By what time possession of the land is requried', 'error');
                document.getElementById('ContentPlaceHolder1_txtpossessionofthelandisrequried').focus();
                return false;
            }
        }
        function CheckDate(sender, args) {
            debugger;
            var d = new Date();
            var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
            //var today = "6-20-2021";
            if (new Date(sender._selectedDate) > new Date(d)) {
                alert('Future dates not allowed');
                sender._selectedDate = new Date(d);
                sender._textbox.set_Value(sender._selectedDate.format(sender._format));
            }

        }

    </script>
    <style>
        .tabbed.round ul li.app2,
        .tabbed.round ul li.app2:before,
        .tabbed.round ul li.app2:after {
            background: #ed9841 !important;
        }
    </style>
    <script type="text/javascript">
        $('app1a').removeClassName('active');
        $('app1b').removeClassName('active');
        $('app3').removeClassName('active');
    </script>
</asp:Content>
