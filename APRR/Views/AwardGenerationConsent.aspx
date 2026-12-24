<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AwardGenerationConsent.aspx.cs" Inherits="APRR.Views.AwardGenerationConsent" ValidateRequest="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <script src="../Plugins/tinymce/tinymce.min.js"></script>
    <style>
        /*newstyle*/
        #ContentPlaceHolder1_grdPub tbody tr.rpo,
        #ContentPlaceHolder1_grdPub thead tr.rpo {
            background: #003f6f !important;
            color: white !important;
            font-size: 12px;
        }

        #ContentPlaceHolder1_grdDLNC tbody tr.rpo,
        #ContentPlaceHolder1_grdDLNC thead tr.rpo {
            background: #003f6f !important;
            color: white !important;
            font-size: 12px;
        }
    </style>
    <style type="text/css">
        /*.btn.disabled, .btn:disabled, fieldset:disabled .btn {
            color: var(--bs-btn-disabled-color);
            pointer-events: none;
            background-color: var(--bs-btn-disabled-bg);
        }*/
        .clear {
            clear: both;
        }

        /*#ContentPlaceHolder1_grdPub thead tr {
            background: #003f6f !important;
            color: white;
        }

        #ContentPlaceHolder1_grdPub tbody tr {
            background: #003f6f !important;
            color: white;
        }

        #ContentPlaceHolder1_grdDLNC tbody tr {
            background: #003f6f !important;
            color: white;
        }

        #ContentPlaceHolder1_grdDLNC tbody tr {
            background: #003f6f !important;
            color: white;
        }*/

        .aspNetDisabled {
            color: var(--bs-btn-disabled-color);
            pointer-events: none;
            background-color: var(--bs-btn-disabled-bg);
        }

        .textarea.form-control {
            padding-top: 18% !important;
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

        @keyframes spinner {
            to {
                transform: rotate(360deg);
            }
        }

        .spinner:before {
            content: '';
            box-sizing: border-box;
            position: absolute;
            top: 50%;
            left: 50%;
            width: 20px;
            height: 20px;
            margin-top: -10px;
            margin-left: -10px;
            border-radius: 50%;
            border: 2px solid #ccc;
            border-top-color: #333;
            animation: spinner .6s linear infinite;
        }
    </style>
    <style>
        .text-left {
            text-align: center;
        }

        .text-right {
            text-align: right;
        }

        .alert-info table {
            margin: auto;
        }

        .alert-info label {
            margin-left: 5px;
        }

        .formmainheading {
            display: inline-block !important;
            width: auto !important;
        }


        .mb-mr {
            margin: 0px !important;
        }

            .mb-mr input {
                width: 100% !important;
            }

        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }


        .dis {
            background: #e9ecef !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
        }

        .auto-style1 {
            text-decoration: underline;
        }

        .form-control:disabled {
            background-color: #e9ecef;
        }

        .form-control {
            height: 37px;
        }

        .gen {
            margin: auto;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        span.select2-selection {
            height: 36px !important;
        }
    </style>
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



        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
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




        /*.btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }*/

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        #tblDLNC tfoot tr th {
            background: #003f6f !important;
            color: white !important;
            font-size: 20px;
        }

        textarea {
            height: 25em;
        }

        .outer-wrapper {
            height: 530px !important;
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
            tinymce.init({
                mode: "textareas",
                menubar: false,
                theme: "modern",
                //  readonly:1,
                editor_selector: "mceEditor",
                //width: "100%",
                valid_elements: '*[*]',
                //height: 100,
                remove_trailing_brs: false,
                plugins: [
                 "advlist autolink link image lists charmap print preview hr anchor pagebreak spellchecker",
                 "searchreplace wordcount visualblocks visualchars code fullscreen insertdatetime media nonbreaking",
                 "save table contextmenu directionality emoticons template paste textcolor"
                ],
                //content_css: "css/content.css",
                toolbar: "undo redo | bold italic | alignleft aligncenter alignright alignjustify",
                style_formats: [
                { title: 'Bold text', inline: 'b' },
                { title: 'Red text', inline: 'span', styles: { color: '#ff0000' } },
                { title: 'Red header', block: 'h1', styles: { color: '#ff0000' } },
                { title: 'Example 1', inline: 'span', classes: 'example1' },
                { title: 'Example 2', inline: 'span', classes: 'example2' },

                ]
            });
        });
        function Disable() {
            //tinyMCE.editors[$('#ContentPlaceHolder1_txtApportonmentCustom').attr('id')].Disable();
            //tinymce.activeEditor[$('#ContentPlaceHolder1_txtApportonmentCustom').attr('id')].Disable();
            //tinymce.activeEditor.getBody().setAttribute('contenteditable', false);
            //tinyMCE.editors[$('#ContentPlaceHolder1_txtApportonmentCustom').attr('id')].addClass('.pointerEventsNone');
            //tinyMCE.editors[$('#ContentPlaceHolder1_txtSubject').ad
            //tinyMCE.editors[$('#ContentPlaceHolder1_txtApportonmentCustom').attr('id')].addClass('.pointerEventsNone');
            //tinyMCE.activeEditor[$('#ContentPlaceHolder1_txtSubject').attr('id')].setAttribute('contenteditable', false);
            ////tinymce.activeEditor.getBody().setAttribute('contenteditable', false);
            //tinymce.get[$('#ContentPlaceHolder1_txtSubject').attr('id')].controlManager.setDisabled = true;
            // tinyMCE.editors('ContentPlaceHolder1_txtSubject').getBody().setAttribute('contenteditable', false);
            //   tinymce.get('content').setMode('readonly');
            tinymce.init({
                mode: "textareas",
                menubar: false,
                theme: "modern",
                readonly: 1,
                editor_selector: "mceEditor",
                //width: "100%",
                valid_elements: '*[*]',
                //height: 100,
                remove_trailing_brs: false,
                plugins: [
                 "advlist autolink link image lists charmap print preview hr anchor pagebreak spellchecker",
                 "searchreplace wordcount visualblocks visualchars code fullscreen insertdatetime media nonbreaking",
                 "save table contextmenu directionality emoticons template paste textcolor"
                ],
                //content_css: "css/content.css",
                toolbar: "undo redo | bold italic | alignleft aligncenter alignright alignjustify",
                style_formats: [
                { title: 'Bold text', inline: 'b' },
                { title: 'Red text', inline: 'span', styles: { color: '#ff0000' } },
                { title: 'Red header', block: 'h1', styles: { color: '#ff0000' } },
                { title: 'Example 1', inline: 'span', classes: 'example1' },
                { title: 'Example 2', inline: 'span', classes: 'example2' },

                ]
            });
            Filters();
        }
    </script>

    <script type="text/javascript">

        function Filters() {

            $('.tblDatatable').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,

            });

        }
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfSurveyNo" runat="server" />
    <asp:HiddenField ID="hfExtent" runat="server" />
    <asp:HiddenField ID="HiddenField3" runat="server" />
    <asp:HiddenField ID="HiddenField4" runat="server" />
    <%--<asp:TextBox ID="txtDynamic" runat="server" CssClass="form-control"></asp:TextBox>--%>

    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 10px;">
                <div class="row">
                    <div class="clearfix">
                        <div class="col-md-16">
                            <div class="mb-2">
                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">PROCEEDINGS OF THE SUB COLLECTOR & SUB DIVISIONAL MAGISTRATE
                                </h5>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-3" style="padding: 17px 23px">
                                <div class="alert alert-info p-2 mx-auto" style="margin-right: 20px;">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <label>Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>

                                <%--<asp:TextBox ID="txtDynamic" runat="server" Visible="false"></asp:TextBox>--%>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Form C ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlfromc" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Survey No :</label>
                                    <asp:DropDownList ID="ddlSurveyNo" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyNo_SelectedIndexChanged" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3" runat="server" id="divExtent" visible="false">
                                        <label>Extent (In Acres.) :</label>
                                        <asp:TextBox ID="txtExtent" runat="server" CssClass="form-control" AutoComplete="off"></asp:TextBox>
                                    </div>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <%--<asp:AsyncPostBackTrigger ControlID="rbtnlstAGNonAG" EventName="SelectedIndexChanged" />--%>
                        <%--<asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />--%>
                        <asp:PostBackTrigger ControlID="ddlfromc" />
                         <asp:PostBackTrigger ControlID="ddlSurveyNo" />
                    </Triggers>
                </asp:UpdatePanel>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <asp:Panel ID="panelAward" runat="server" Visible="false">
                            <div class="col-md-12 mx-auto">

                                <div class="row">
                                    
                                    <div class="col-sm-3">
                                        <label><strong>Present<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtPresent" runat="server"
                                            CssClass="form-control" MaxLength="75" onkeyup="return AllowSpace(this.id)" AutoComplete="off" onkeypress="validateAlphabets()"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label><strong>Draft Award No<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtAwardNo" runat="server" onkeypress="validateGazette()" Style="margin: 0px;"
                                            CssClass="form-control" MaxLength="50" onkeyup="return AllowSpace(this.id)" AutoComplete="off"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label><strong>RC No.<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtRCNo" runat="server" Style="margin: 0px;"
                                            CssClass="form-control" MaxLength="50" onkeypress="validateGazette()" onkeyup="return AllowSpace(this.id)" AutoComplete="off"></asp:TextBox>
                                    </div>


                                    <div class="col-sm-3">
                                        <label><strong>Date<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" AutoComplete="off"
                                            onkeypress="return false"></asp:TextBox>
                                    </div>
                                </div>


                                <div class="row">
                                    <div class="col-sm-12">
                                        <label><strong>Subject<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtSubject" runat="server"
                                            CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%; width: 100%" AutoComplete="off"></asp:TextBox>
                                    </div>

                                </div>

                                <div class="row">
                                    <div class="col-sm-12">
                                        <label><strong>Read<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtRead" runat="server"
                                            CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%" AutoComplete="off"></asp:TextBox>
                                    </div>

                                </div>
                                <br />
                                <div class="row">
                                    <div class="col-sm-12">
                                        <label><strong>Order<span style="color: red">* </span>:</strong></label>
                                        <asp:TextBox ID="txtCustom" runat="server"
                                            CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%" AutoComplete="off"></asp:TextBox>
                                    </div>

                                </div>
                                <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; margin-top: 10px; display: inline-block;">Order</h6>
                                <%--<h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Order</h6>--%>
                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px;">Form-C Publication Details : </h5>
                            </div>

                            <div class="row" style="margin: 0px;">

                                <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 2px 10px">
                                    <asp:GridView ID="grdPub" ShowHeaderWhenEmpty="true" ShowHeader="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                        AutoGenerateColumns="false" EmptyDataRowStyle-Font-Size="12px" Font-Bold="false" HeaderStyle-CssClass="rpo" EmptyDataRowStyle-Font-Bold="false" EmptyDataRowStyle-HorizontalAlign="Center" class="table table-bordered tblDatatable"
                                        HorizontalAlign="Center">
                                        <%--tbldatatable--%>
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="70px" HeaderStyle-HorizontalAlign="Center"
                                                ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                </ItemTemplate>
                                                <%-- Gazette_No_Date	Village_Ward_Secretariat	Gram_Panchayat_Office
	Tahasildar_Municipal_Office	Name_of_the_NewsPaper_1	Beat_of_Tom_Tom--%>
                                                <%--Convert(varchar(20),Publication_Date_Village_Ward_Secretariat,103) as Publication_Date_Village_Ward_Secretariat,
  Convert(varchar(20),Publication_Date_Gram_Panchayat_Office,103) as Publication_Date_Gram_Panchayat_Office,
   Convert(varchar(20),Publication_Date_Tahsildar_Municipal_Office,103) as Publication_Date_Tahsildar_Municipal_Office,
    Convert(varchar(20),Publication_Date_Tom_Tom,103) as Publication_Date_Tom_Tom--%>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Gazette No. & Date" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("Gazette_No_Date") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Affixed in the Notice Board of the Village Secretariat/ Ward Secretariat">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblID" runat="server" Text='<%# Eval("Publication_Date_Village_Ward_Secretariat") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Affixed in the Notice board of the Grampanchayat Office" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprojectID" runat="server" Text='<%# Eval("Publication_Date_Gram_Panchayat_Office") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Tahsildar Office/ Muncipal Commissioner Office" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Publication_Date_Tahsildar_Municipal_Office") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="News Papers" ItemStyle-HorizontalAlign="Left">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("Name_of_the_NewsPaper_1") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="By Beat of Tom-Tom in the Village" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("Publication_Date_Tom_Tom") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>

                            <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; margin-top: 10px; color: #fff; border-radius: 20px;">Proposed Payment Details: </h5>

                            <div class="row">
                                <div class="col-sm-12">
                                    <label><strong>Proposed Payment Details<span style="color: red">* </span>:</strong></label>
                                    <asp:TextBox ID="txtProposed" runat="server"
                                        CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%" Rows="5" Columns="5" AutoComplete="off"></asp:TextBox>
                                </div>
                            </div>
                            <section>
                                <p style="font-size: 16px; font-family: Poppins;">
                                    Keeping in view of the above, the basic value of the proposed land and the rate requested by the farmers and negotiated value agreed by the farmers are as hereunder:
                                </p>
                            </section>

                            <div class="row" style="margin-top: 10px;">

                                <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 2px 10px">
                                    <asp:GridView ID="grdDLNC" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                        AutoGenerateColumns="false" EmptyDataRowStyle-Font-Size="12px" Font-Bold="false" HeaderStyle-CssClass="rpo" EmptyDataRowStyle-Font-Bold="false" EmptyDataRowStyle-HorizontalAlign="Center" class="table table-bordered tblDatatable"
                                        HorizontalAlign="Center">
                                        <Columns>

                                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="70px" HeaderStyle-HorizontalAlign="Center"
                                                ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <%-- SurveyNo	BasicValue	Marketvalue	WithMultiplication	
                                            Solatium	TotalAmount	Rate_Requested_Farmer	Rate_Proposed_Committee	Excess--%>

                                            <asp:TemplateField HeaderText="Survey  No.">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("SurveyNo") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Extent(In Acres.).">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("AreaUnderRequisition") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Basic value of the Proposed land" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblID" runat="server" Text='<%# Eval("BasicValue") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Market value taken into consideration" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprojectID" runat="server" Text='<%# Eval("Marketvalue") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="With multiplication Factor 1 or 1.25 or 1.5 Compensation per Acre" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("WithMultiplication") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Solatium 100%" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblSolatium" runat="server" Text='<%# Eval("Solatium") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Total Amount has to be Arrived" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblTotalAmount" runat="server" Text='<%# Eval("TotalAmount") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Rate Requested by the Farmers" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRate_Requested_Farmer" runat="server" Text='<%# Eval("Rate_Requested_Farmer") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Rate Proposed by the Committee and Agreed by the Rate as Package Deal" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRate_Proposed_Committee" runat="server" Text='<%# Eval("Rate_Proposed_Committee") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                               <asp:TemplateField HeaderText="Total Amount Payable" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRate_Amount_Payable" runat="server" Text='<%# Eval("Total_amount_payble") %>' />
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Excess" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExcess" runat="server" Text='<%# Eval("Excess") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                            <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Apportionment: </h5>

                            <div class="row mt-2">
                                <div class="col-sm-3">
                                    <label>Survey No <span style="color: red;">*</span>:</label>
                                    <asp:Label ID="lblSurveyNo" runat="server"></asp:Label>
                                </div>
                                <div class="col-sm-7"></div>
                                <div class="col-sm-2">
                                    <label>Extent in Acres :<span style="color: red;">*</span>:</label>
                                    <asp:Label ID="lblExtent" runat="server"></asp:Label>
                                </div>
                            </div>
                            <div class="row mt-1">
                                <div class="col-sm-12" runat="server">
                                    <label><strong>Apportionment<span style="color: red">* </span>:</strong></label>
                                    <asp:TextBox ID="txtApportonmentCustom" runat="server"
                                        CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%" AutoComplete="off"></asp:TextBox>
                                </div>
                            </div>
                            <%-- <div class="row" style="margin-top: 10px">
                                <div class="col-sm-12" style="text-align: right">
                                    <asp:Button ID="btnAdd" runat="server" OnClick="btnAdd_Click" Text="Add" Font-Bold="true" CssClass="btn btn-primary" />
                                </div>
                            </div>--%>
                            <%-- --%>
                            <br />
                            <%-- <asp:UpdatePanel ID="up5" runat="server">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlLabels" runat="server">
                                        </div>
                                    </asp:Panel>
                                    <asp:Panel ID="pnltxtBoxes" runat="server">
                                        <div class="row" runat="server" visible="false">
                                            <div class="col-sm-3">
                                                <label><strong>SurveyNo <span style="color: red">* </span>:</strong></label>
                                                <asp:Label ID="lblSurveyBind" runat="server">
                                                </asp:Label>
                                            </div>
                                            <div class="col-sm-6">
                                            </div>
                                            <div class="col-sm-3">
                                                <label><strong>Extent(In Acres/-) <span style="color: red">* </span>:</strong></label>
                                                <asp:Label ID="lblExtentBind" runat="server">
                                                </asp:Label>
                                            </div>
                                            <div class="col-sm-12" runat="server" visible="false">
                                                <label><strong>Apportionment<span style="color: red">* </span>:</strong></label>
                                                <asp:TextBox ID="txtApportonmentCustom" runat="server"
                                                    CssClass="textarea form-control mceEditor" TextMode="MultiLine" Style="padding-top: 18%" AutoComplete="off"></asp:TextBox>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>--%>
                            <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; margin-top: 10px; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Attraction of provision of Land Ceiling Act: </h5>
                            <section>
                                <p style="font-size: 16px; font-family: Poppins;">
                                    The Subject land of Pattadar covered under Acquisition do not attract by the provisions of AP. Land Reforms (COAH) Act, 1975.
                                </p>
                            </section>
                            <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Deduction of Income Tax: </h5>
                            <section>
                                <p style="font-size: 16px; font-family: Poppins;">
                                    As per section 96 of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act. 2013, no income Tax or Stamp Duty shall be levied on any Award or agreement made under the said Act. The Ministry of Finance Department of Revenue Central Board of Direct Taxes of Government of India, New Delhi have also clarified in their Circular No. 36/2016, Dt: 25.10.2016 that compensation received in respect of award or agreement has been exempted from levy of income-tax vide section 96 of the RFCTLARR Act shall also not be taxable, under the provisions of Income Tax Act. 1961 even if there is no specific provision of exemption for such compensation in the Income-tax Act, 1961. Hence, it is decided not to deduct TDS amount from the awardees.
                                </p>
                            </section>

                            <section>
                                <p style="font-size: 16px; font-family: Poppins;">
                                    The Government has specified that there is no need for Registration of the land acquired, under the said process.
                                </p>
                            </section>


                            <p style="font-size: 16px; float: right; margin-right: 8%; font-family: Poppins;">
                                <span>Sub Collector & Sub  Divisional Megistrate,
                                <br />


                                </span>
                                <br />
                                <asp:Label ID="lblDistName" runat="server"></asp:Label>
                            </p>

                            <div class="clear"></div>

                            <p style="font-size: 16px; font-family: Poppins;">
                                <span>To,<br />
                                    Copy to the Landholder:<br />
                                    <asp:Label ID="lblName" Visible="false" runat="server"></asp:Label>
                                    <asp:Label ID="lblShowName" runat="server"></asp:Label>
                                    <asp:Label ID="lblFname" Visible="false" runat="server"></asp:Label>
                                    <asp:Label ID="lblVillage" Visible="false" runat="server"></asp:Label>

                                    <asp:Label ID="lblMandal" Visible="false" runat="server"></asp:Label><br />
                                    Copy to the Tahsildar
                                    <asp:Label ID="lblTMandal" runat="server"></asp:Label>
                                </span>
                            </p>
                            <div class="row" style="margin-top: 10px">
                                <div class="col-sm-12" style="text-align: right">
                                    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClientClick="return Validations();" OnClick="btnSubmit_Click" Font-Bold="true" CssClass="btn btn-primary" />
                                </div>
                            </div>
                        </asp:Panel>
                    </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnSubmit" />
                    </Triggers>

                </asp:UpdatePanel>

            </div>
        </div>
    </section>
    <style type="text/css">
        .pointerEventsNone {
            pointer-events: none !important;
        }
    </style>
    <%--<script type="text/javascript">

        $("#ContentPlaceHolder1_ddlSurveyNo").change(function () {
            SurveyExtent();
        });
        function SurveyExtent() {
            //ProjectID, AppID, LandType, formcid, SurveyNo
            //ddlProject
            //ddlfromc
            //ddlRequisition
            var Pid = $("#ContentPlaceHolder1_ddlProject").val();
            var AppId = $("#ContentPlaceHolder1_ddlRequisition").val();
            var LandType = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
            var Cid = $("#ContentPlaceHolder1_ddlfromc").val();
            var SurveyNo = $("#ContentPlaceHolder1_ddlSurveyNo").val();

            $.ajax({
                type: "POST",
                url: "AwardGeneration.aspx/GetSurveyLabels",
                data: "{'ProjectID':'" + Pid + "','AppID':'" + AppId + "','LandType':'" + LandType + "','formcid':'" + Cid + "','SurveyNo':'" + SurveyNo + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (data) {
                    var Result = data.d;
                    
                    var Extent = Result[0]['AreaUnderRequisition'];
                    var Name = Result[0]['NameOfPattadhar'];
                    var DistName = Result[0]['DistName'];
                    var CopyName = Result[0]["NameOfPattadhar"].ToString() + " , " + Result[0]["Father_HusbandName"].ToString() + " , " + Result[0]["MandalName"].ToString() + " , " + Result[0]["VillageName"].ToString();
                    var ShowName = CopyName;
                    var Fname = Result[0]['Father_HusbandName'];
                    var MandalName = Result[0]['MandalName'];
                    var Village = Result[0]['VillageName'];
                    var TMandalName = Result[0]['MandalName'];
                    //New
                    $("#ContentPlaceHolder1_txtExtent").html(Extent);
                    $("#ContentPlaceHolder1_lblName").html(Name);
                    $("#ContentPlaceHolder1_lblDistName").html(DistName);
                    $("#ContentPlaceHolder1_lblShowName").html(ShowName);
                    $("#ContentPlaceHolder1_lblFname").html(Fname);
                    $("#ContentPlaceHolder1_lblMandal").html(MandalName);
                    $("#ContentPlaceHolder1_lblVillage").html(Village);
                    $("#ContentPlaceHolder1_lblTMandal").html(TMandalName);
                },

                error: function (response) {
                    var Res = response;
                }
            });
        }
    </script>--%>
    <script type="text/javascript">

        function Validations() {
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG input:radio:checked").val() == undefined) {

                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                return false;
            }

            var Project = $("#ContentPlaceHolder1_ddlProject").val();
            if (Project == "00" || Project == null || Project == undefined) {
                Message('Error', 'Please Select Project', 'error');

                return false;
            }

            var Requisition = $("#ContentPlaceHolder1_ddlRequisition").val();
            if (Requisition == "00" || Requisition == null || Requisition == undefined) {
                Message('Error', 'Please Select Requisition', 'error');

                return false;
            }

            var Formc = $("#ContentPlaceHolder1_ddlfromc").val();
            if (Formc == "00" || Formc == null || Formc == undefined) {
                Message('Error', 'Please Select Form C ID', 'error');

                return false;
            }
            //txtPresent txtAwardNo txtRCNo txtDate txtSubject txtRead txtCustom txtProposed ddlSurveyNo txtApportonmentCustom
            var Present = $("#ContentPlaceHolder1_txtPresent").val();
            if (Present == "" || Present == null || Present == undefined) {
                Message('Error', 'Please Enter Present', 'error');
              
                //$("#ContentPlaceHolder1_txtPresent").val("");
                return false;
            }
            var AwardNo = $("#ContentPlaceHolder1_txtAwardNo").val();
            if (AwardNo == "" || AwardNo == null || AwardNo == undefined) {
                Message('Error', 'Please Enter Draft AwardNo', 'error');
                //$("#ContentPlaceHolder1_txtAwardNo").val("");
                return false;
            }
            var RCNo = $("#ContentPlaceHolder1_txtRCNo").val();
            if (RCNo == "" || RCNo == null || RCNo == undefined) {
                Message('Error', 'Please Enter RCNo', 'error');
                //$("#ContentPlaceHolder1_txtRCNo").val("");
                return false;
            }
            var Date = $("#ContentPlaceHolder1_txtDate").val();
            if (Date == "" || Date == null || Date == undefined) {
                Message('Error', 'Please Select Date', 'error');
                //$("#ContentPlaceHolder1_txtDate").val("");
                return false;
            }
            //var Subject = $("#ContentPlaceHolder1_txtSubject").val();
            var Subject = tinyMCE.editors[$('#ContentPlaceHolder1_txtSubject').attr('id')].getContent();
            //var Subject = tinymce.get("#ContentPlaceHolder1_txtSubject").getContent();
            if (Subject == "" || Subject == null || Subject == undefined) {
                Message('Error', 'Please Enter Subject', 'error');
                ////var re = tinyMCE.editors[$('#ContentPlaceHolder1_txtSubject').attr('id')].focus();
                //$("#ContentPlaceHolder1_txtSubject").val("");
                //document.getElementById("txtSubject").focus();
                return false;
            }
            //txtSubject txtRead txtCustom txtProposed ddlSurveyNo txtApportonmentCustom

            //var Read = $("#ContentPlaceHolder1_txtRead_ifr").val();
            //var Read = tinyMCE.editors[$('#ta').attr("#ContentPlaceHolder1_txtRead")].getContent();
            var Read = tinyMCE.editors[$('#ContentPlaceHolder1_txtRead').attr('id')].getContent();
            if (Read == "" || Read == null || Read == undefined) {
                Message('Error', 'Please Enter Read', 'error');
                //$("#ContentPlaceHolder1_txtRead").val("");
                <%--document.getElementById('<%= txtRead.ClientID %>').scrollTop();--%>
                return false;
            }
            var Order = tinyMCE.editors[$('#ContentPlaceHolder1_txtCustom').attr('id')].getContent();
            if (Order == "" || Order == null || Order == undefined) {
                Message('Error', 'Please Enter Order', 'error');
                // $("#ContentPlaceHolder1_txtCustom").val("");
                return false;
            }
            var Proposed = tinyMCE.editors[$('#ContentPlaceHolder1_txtProposed').attr('id')].getContent();
            if (Proposed == "" || Proposed == null || Proposed == undefined) {
                Message('Error', 'Please Enter Proposed Payment Details', 'error');
                //("#ContentPlaceHolder1_txtProposed").val("");
                return false;
            }
            var SurveyNo = $("#ContentPlaceHolder1_ddlSurveyNo").val();
            if (SurveyNo == "00" || SurveyNo == null || SurveyNo == undefined) {
                Message('Error', 'Please Select SurveyNo', 'error');
                //$("#ContentPlaceHolder1_ddlSurveyNo").val("");
                return false;
            }
            var Apportionment = tinyMCE.editors[$('#ContentPlaceHolder1_txtApportonmentCustom').attr('id')].getContent();
            if (Apportionment == "" || Apportionment == null || Apportionment == undefined) {
                Message('Error', 'Please Enter Apportionment', 'error');
                //("#ContentPlaceHolder1_txtProposed").val("");
                return false;
            }


        }
    </script>

    <script type="text/javascript">
      
            var date = new Date();
            var currentDate = date.getDate();
            $('[id*=txtDate]').datepicker({
                changeMonth: true,
                changeYear: true,

                maxDate: 0,
                dateFormat: "dd/mm/yy",
                autoclose: true,
                yearRange: "-100:+0",
                //maxDate: new Date(currentYear, currentMonth, currentDate)

            });
     
    </script>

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

        }
    </script>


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


    </script>

</asp:Content>



