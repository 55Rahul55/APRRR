<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewDraftPNLAO.aspx.cs" Inherits="APRR.Views.ViewDraftPNLAO" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-group {
            position: relative;
        }

        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }

        .outerCon {
            overflow: hidden;
        }

        #ContentPlaceHolder1_pnlupload input {
            margin-bottom: 0px;
        }

        .outerCon iframe {
            width: inherit;
            height: inherit;
            overflow-x: hidden;
            overflow-y: scroll;
        }

            .outerCon iframe::-webkit-scrollbar {
                display: none;
            }

        .icon {
            display: none;
        }
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/
        #ContentPlaceHolder1_txtremarks {
            height: 453px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom: 10px;
        }
        /*body {
            height: 100vh;
        }*/
        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
        }

        #ContentPlaceHolder1_grd1 thead th {
            padding: 15px !important;
        }

        .hl {
            color: #fff !important;
            font-weight: bold !important;
            background: #ff7600;
            border-color: #ff7600;
            background-color: #ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
        }

        #ContentPlaceHolder1_grdstatus tbody tr:first-child,
        #ContentPlaceHolder1_grdstatus tbody tr:first-child:hover th {
            background: #2c587e !important;
            color: #fff;
        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/

        #ContentPlaceHolder1_ddlforwardto {
            float: left;
            width: 70%;
        }

        .btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        textarea {
            height: 25em;
        }

        .outer-wrapper {
            height: 530px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfSignEnable" runat="server" />
    <section class="contact-box">
        <asp:UpdatePanel ID="up1" runat="server" class="container">
            <ContentTemplate>


                <asp:Panel ID="pnlform" runat="server">

                    <div class="container-fluid">
                        <div class="registrationform">
                            <div class="col-md-12 nomar">

                                <div class="">
                                    <div class="forms1 text_align_center" style="border: 2px solid #2c587e; border-radius: 5px; margin-bottom: 2px">
                                        <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>

                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg st">
                                                <label class="formlabel st">Project Name:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-3 f1bg st">
                                                <label class="formlabel st">Requisition No.:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:DropDownList ID="ddlappno" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlapp_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-pdr" style="padding-right: 0px">
                                    <asp:Panel ID="pnlgrid" runat="server" Visible="false">
                                        <div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px; padding: 10px 0px">




                                            <div class="">
                                                <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found" Width="100%"
                                                    AutoGenerateColumns="false" class="table table-bordered table-hover"
                                                    HorizontalAlign="Center" OnPreRender="gvPNLAO_PreRender" Style="margin-bottom: 0px" OnRowDataBound="gvPNLAO_RowDataBound" OnRowCommand="gvPNLAO_RowCommand">

                                                    <Columns>

                                                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                                            <ItemTemplate>
                                                                <span>
                                                                    <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                                    <%# Container.DataItemIndex+1 %>
                                                                </span>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>


                                                        <asp:TemplateField HeaderText="PN ID">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblPNId" runat="server" Width="120" Text='<%#Eval("PNID") %>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>



                                                        <%--                                                <asp:TemplateField HeaderText="PN DATE">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNDate" runat="server" Width="150" Text='<%#Eval("PN_Date") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                                        <asp:TemplateField HeaderText="Status">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblstatus" runat="server"></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="View / Download PN">
                                                            <ItemTemplate>

                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                            <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("PN_FilePath") %>' />
                                                                            <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="English"></asp:HyperLink><br />

                                                                        </td>
                                                                        <td>
                                                                            <asp:HiddenField ID="hdnpathtelugu" runat="server" Value='<%#Eval("TeluguPNdraftpath") %>' />
                                                                            <asp:HyperLink ID="hypnlinktelugu" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Telugu"></asp:HyperLink>


                                                                        </td>
                                                                    </tr>
                                                                </table>





                                                                <%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                        <asp:TemplateField HeaderText="Remarks" ItemStyle-HorizontalAlign="Center">
                                                            <ItemTemplate>
                                                                <asp:HiddenField ID="hdnflag" runat="server" Value='<%#Eval("LAO_PN_Draft_Flag") %>' />
                                                                <asp:LinkButton ID="lnkviewadd" runat="server" CssClass="btn btn-primary" CommandName="ViewPN" CommandArgument='<%# Eval("PNID") %>'></asp:LinkButton>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                    </Columns>
                                                </asp:GridView>
                                                <asp:Panel ID="pnlupload" runat="server" Visible="false">

                                                    <div class="row" style="margin-top: 10px">
                                                        <div class="col-md-10">
                                                            <div class="form-group viewbtn">
                                                                <label class="formlabel">LAO Inspection Report<span style="color: red">*</span>:</label>
                                                                <asp:HyperLink ID="hyLAO_Inspection" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                                <asp:FileUpload ID="file_LAO_Inspection" runat="server" CssClass="form-control" />

                                                            </div>

                                                        </div>
                                                        <div class="col-md-10">
                                                            <div class="form-group viewbtn">
                                                                <label class="formlabel">Field Verification Report<span style="color: red">*</span>:</label>
                                                                <asp:HyperLink ID="hyField_Verification" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                                <asp:FileUpload ID="file_Field_Verification" runat="server" CssClass="form-control" />
                                                            </div>
                                                        </div>
                                                        <div class="col-md-10">
                                                            <div class="form-group viewbtn">
                                                                <label class="formlabel">Surveyors Field Verification Report<span style="color: red">*</span>:</label>
                                                                <asp:HyperLink ID="hySurveyors_Field_Verification" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                                <asp:FileUpload ID="file_Surveyors_Field_Verification" runat="server" CssClass="form-control" />
                                                            </div>
                                                        </div>
                                                        <div class="col-md-10">
                                                            <div class="form-group viewbtn">
                                                                <label class="formlabel">Combined Sketch<span style="color: red">*</span>:</label>
                                                                <asp:HyperLink ID="hyCombined_Sketch" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                                <asp:FileUpload ID="file_Combined_Sketch" runat="server" CssClass="form-control" />
                                                            </div>
                                                        </div>
                                                        <div class="col-md-10">
                                                            <div class="form-group viewbtn">
                                                                <label class="formlabel">RSR/FLR<span style="color: red">*</span>:</label>
                                                                <asp:HyperLink ID="hyRSRFLR" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                                <asp:FileUpload ID="file_RSRFLR" runat="server" CssClass="form-control" />
                                                            </div>
                                                        </div>

                                                    </div>

                                                    <div id="divothers" runat="server" visible="false">
                                                        <div class="row">
                                                            <div class="col-md-10">
                                                                <div class="form-group viewbtn">
                                                                    <label class="formlabel">Any Other Documents</label>
                                                                    <asp:HyperLink ID="hyother" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" Autocomplete="off">View / Download</asp:HyperLink>
                                                                    <asp:TextBox ID="txtothersupload" runat="server" CssClass="form-control"></asp:TextBox>
                                                                </div>
                                                            </div>
                                                            <div class="col-md-10">
                                                                <div class="form-group">
                                                                    <label class="formlabel" style="visibility: hidden;">If Others</label>

                                                                    <asp:FileUpload ID="file_Others" runat="server" CssClass="form-control" />
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </asp:Panel>

                                            </div>


                                        </div>
                                    </asp:Panel>
                                </div>
                                <div class="col-md-6">
                                    <asp:HiddenField ID="hfpnid" runat="server" />
                                    <asp:HiddenField ID="hfuserid" runat="server" />
                                    <asp:HiddenField ID="hfrole" runat="server" />
                                    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px; padding: 10px; height: 530px !important">
                                            <asp:LinkButton ID="lnkviewpdf" runat="server" CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>

                                            <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>


                                            <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">


                                                <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control"
                                                    AutoComplete="off" TextMode="MultiLine" MaxLength="550"></asp:TextBox>
                                                <asp:Panel ID="pnlsign" runat="server">
                                                    <div style="height: 467px; overflow: auto; width: 100%; background-color: #b1f0b1; border-color: #309330; border-style: solid; border-width: thick; position: relative;">
                                                        <br />

                                                        <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                                                    </div>
                                                </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%"  class="" style="overflow:hidden;height:562px"  seamless="seamless"></iframe>--%>
                                            </div>


                                        </div>
                                    </asp:Panel>

                                </div>
                                <div class="col-md-12">
                                    <div class="row">



                                        <div class="col-md-4">
                                        </div>
                                        <div class="col-md-8" style="margin-top: 10px">
                                            <div>




                                                <div>
                                                    <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" Style="float: right;"
                                                        OnClick="lnkback_Click"></asp:LinkButton>
                                                    <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward PN to Collector" style="display: none; float: right; margin-right: 15px" />
                                                    <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                        OnClick="btnaccept_Click" Style="display: none; float: right; margin-right: 15px"></asp:Button>
                                                </div>

                                                <asp:HiddenField ID="hdnstatus" runat="server" />
                                                <asp:HiddenField ID="hdnregid" runat="server" />
                                                <asp:HiddenField ID="hdnfilepath" runat="server" />
                                                <asp:HiddenField ID="hdnflow" runat="server" />
                                                <asp:HiddenField ID="hdnsplflag" runat="server" />
                                            </div>
                                        </div>





                                    </div>
                                </div>
                            </div>


                            <!-- <div class="row">
                                <div class="col-md-4"></div>
                                <div class="col-md-8">
                                    <div style="margin: auto; float: right">
                                        <h5 style="margin-top: 10px; float: left; margin-right: 10px">
                                            <asp:Label ID="lblstatus" runat="server" ForeColor="Green" Visible="false">Approved</asp:Label>

                                        </h5>
                                    </div>
                                </div>
                            </div>-->
                        </div>
                        <asp:HiddenField ID="hfname" runat="server" />
                        <asp:HiddenField ID="hfdesignation" runat="server" />
                </asp:Panel>

            </ContentTemplate>
            <Triggers>

                <asp:PostBackTrigger ControlID="ddlappno" />
                <asp:PostBackTrigger ControlID="ddlProjectName" />
                <asp:PostBackTrigger ControlID="btnaccept" />
                <asp:PostBackTrigger ControlID="lnkaddnotes" />
                <asp:PostBackTrigger ControlID="lnkback" />
                <asp:PostBackTrigger ControlID="lnkviewpdf" />
                <asp:PostBackTrigger ControlID="gvPNLAO" />
            </Triggers>
        </asp:UpdatePanel>
        <div class="modal fade" id="TokenLoomPopUp" tabindex="-1" role="dialog" aria-labelledby="memberModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5>Token Validation</h5>
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal" aria-label="Close" id="popup3">
                            <span aria-hidden="true">X</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="form-group" style="display: none">
                            <label for="ddlTokens">Tokens</label>
                            <div class="input-group mb-3">
                                <select class="form-control" id="ddlTokens">
                                    <option>Select Device</option>
                                </select>
                                <%--<div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="Button2" onclick="callListCHProvider();">Refresh</button>
                </div>--%>
                            </div>
                        </div>
                        <asp:HiddenField ID="hdntokentype" runat="server" />
                        <asp:HiddenField ID="hdnKeyID" runat="server" />
                        <asp:HiddenField ID="hdnbtntype" runat="server" />
                        <label id="lblTokenID" style="display: none"></label>
                        <asp:HiddenField ID="hdntokenID" runat="server" />
                        <div class="form-group">
                            <label for="tokenPassword">Password</label>
                            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
                        </div>


                        <div class="form-group">

                            <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style="background: #007bff !important; color: #fff !important;"
                                onclick="callSign();" value="Sign" />

                        </div>
                        <div class="form-group" id="sdContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <textarea class="form-control" id="signedData"></textarea>
                            <asp:HiddenField ID="hdnUserData" runat="server" />
                            <button class="form-control btn-dark" onclick="copyFunction('#signedData');">Copy Signed Data</button>
                        </div>
                        <div class="form-group" id="sdPdfContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <asp:HiddenField ID="hdnsignedData" runat="server" />
                        </div>

                    </div>

                </div>
            </div>
        </div>
    </section>
    <script src="CustomJS/ValidateToken.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
        $(function () {


            $("#btnforward").click(function () {
                var file_LAO_Inspection = document.getElementById('<%= file_LAO_Inspection.ClientID %>');
                if (file_LAO_Inspection.value == "" || file_LAO_Inspection.value == null) {
                    Message('Error', 'Please Upload LAO Inspection Report', 'error');
                    document.getElementById('<%= file_LAO_Inspection.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (file_LAO_Inspection != null && file_LAO_Inspection.files != null && file_LAO_Inspection.files.length > 0 && typeof (file_LAO_Inspection.files) != undefined) {
                    if (file_LAO_Inspection.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }
                }

                var file_Field_Verification = document.getElementById('<%= file_Field_Verification.ClientID %>');
                if (file_Field_Verification.value == "" || file_Field_Verification.value == null) {
                    Message('Error', 'Please Upload Field Verification Report', 'error');
                    document.getElementById('<%= file_Field_Verification.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (file_Field_Verification != null && file_Field_Verification.files != null && file_Field_Verification.files.length > 0 && typeof (file_Field_Verification.files) != undefined) {
                    if (file_Field_Verification.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }
                }

                var file_Surveyors_Field_Verification = document.getElementById('<%= file_Surveyors_Field_Verification.ClientID %>');
                if (file_Surveyors_Field_Verification.value == "" || file_Surveyors_Field_Verification.value == null) {
                    Message('Error', 'Please Upload Surveyors Field Verification Report', 'error');
                    document.getElementById('<%= file_Surveyors_Field_Verification.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (file_Surveyors_Field_Verification != null && file_Surveyors_Field_Verification.files != null && file_Surveyors_Field_Verification.files.length > 0 && typeof (file_Surveyors_Field_Verification.files) != undefined) {
                    if (file_Surveyors_Field_Verification.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }
                }
                var file_Combined_Sketch = document.getElementById('<%= file_Combined_Sketch.ClientID %>');
                if (file_Combined_Sketch.value == "" || file_Combined_Sketch.value == null) {
                    Message('Error', 'Please Upload Combined Sketch', 'error');
                    document.getElementById('<%= file_Combined_Sketch.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (file_Combined_Sketch != null && file_Combined_Sketch.files != null && file_Combined_Sketch.files.length > 0 && typeof (file_Combined_Sketch.files) != undefined) {
                    if (file_Combined_Sketch.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }
                }
                var file_RSRFLR = document.getElementById('<%= file_RSRFLR.ClientID %>');
                if (file_RSRFLR.value == "" || file_RSRFLR.value == null) {
                    Message('Error', 'Please Upload RSR/FLR', 'error');
                    document.getElementById('<%= file_RSRFLR.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (file_RSRFLR != null && file_RSRFLR.files != null && file_RSRFLR.files.length > 0 && typeof (file_RSRFLR.files) != undefined) {
                    if (file_RSRFLR.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                        e.preventDefault();
                        return false;
                    }
                }
                if (document.getElementById('<%= txtothersupload.ClientID %>').value !== "") {
                    var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                    var other = document.getElementById('<%= txtothersupload.ClientID %>').value;
                    if (file_Others.value == "" || file_Others.value == null) {
                        Message('Error', 'Please Upload ' + other + '', 'error');
                        document.getElementById('<%= file_Others.ClientID %>').focus();
                            e.preventDefault();
                            return false;
                        }
                        else if (file_Others != null && file_Others.files != null && file_Others.files.length > 0 && typeof (file_Others.files) != undefined) {
                            if (file_Others.files[0].type != "application/pdf") {
                                Message('Error', 'Please Upload Document file .pdf file only', 'error');
                                e.preventDefault();
                                return false;
                            }
                        }
                    }
                var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                if (file_Others.value !== "") {
                    if (document.getElementById('<%= txtothersupload.ClientID %>').value == "") {
                        Message('Error', 'Please Enter if Others', 'error');
                        document.getElementById('<%= txtothersupload.ClientID %>').focus();
                            return false;
                        }
                    }
                if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Remarks', 'error');
                    document.getElementById('<%= txtremarks.ClientID %>').focus();
                    return false;
                }
               <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want ' + $(this).val(),
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {
                        object.status = true;

                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                            $('#tokenPassword').val('');
                            callListCHProvider();
                            //callListCertificate();
                            document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        }
                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                            $("[id*=btnaccept]").click();
                        }

                    }
                })

            });
            $("#btnclarify").click(function () {
                if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Remarks', 'error');
                    document.getElementById('<%= txtremarks.ClientID %>').focus();
                          return false;
                      }
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want to Approve',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {
                        object.status = true;

                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                            $('#tokenPassword').val('');
                            callListCHProvider();
                            //callListCertificate();
                            document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "R";
                        }
                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                            $("[id*=btnreject]").click();
                        }

                    }
                })

            });
            $("#btnlao").click(function () {
                if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Remarks', 'error');
                    document.getElementById('<%= txtremarks.ClientID %>').focus();
                        return false;
                    }
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want Forward to LAO',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {
                        object.status = true;

                        $("[id*=btnfowardLAO]").click();

                    }
                })

            });
        });




    </script>
    <script>
        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
                if (document.getElementById('<%= hdnsplflag.ClientID %>').value == "Y") {
                    $("#btnforward").val("Sign & Forward PN to Special Collector");
                }
                else {
                    $("#btnforward").val("Sign & Forward PN to Collector");
                }
            }
            else {

                $("#btnforward").css("display", "none");
            }
        }
    </script>
</asp:Content>
