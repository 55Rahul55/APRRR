<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormIXnew.aspx.cs" Inherits="APRR.Views.FormIXnew" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        span.select2-selection {
            height: 36px !important;
        }

        .aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
            color: #fff;
        }

        .landtoland h6 {
            color: #fff;
            background: #003f6f;
            width: 300px;
            padding: 5px;
            margin-top: 10px;
            margin: auto;
            border-radius: 15px;
            margin-bottom: 15px;
        }
        /*#ContentPlaceHolder1_txtremarks {
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
        }*/
        .mb-pd {
            width: 75%;
        }

            .mb-pd label {
                margin-left: 5px;
            }

        .txtheight {
            height: 0px !important;
        }

        .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
        }

        .card-style1 {
            padding-top: 15px !important;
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

        #ContentPlaceHolder1_pnlform h5 {
            font-size: 16px;
        }

        #ContentPlaceHolder1_pnlform strong {
            font-size: 14px !important;
        }

        #ContentPlaceHolder1_pnlform textarea {
            margin-bottom: 0px !important;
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

            .outer-wrapper table td .form-control {
                margin-bottom: 0px !important;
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

            .mb-input input {
                margin-bottom: 5px;
                width: 100% !important;
            }

            .mb-input {
                display: block !important;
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
        /*table header with size increase */
        /*.outer-wrapper th{
            white-space:nowrap !important;
        }*/
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfSignEnable" runat="server" />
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



                                <h5 style="text-align: center; font-size: 20px;">FORM IX
                                      <br />

                                    [See rule-26 read with Sections 23 & 30 of the Act (30 of 2013)]
                                                 <br />



                                    <span class="auto-style1" style="margin-top: 15px">Land Acquisition Award
                                          
                                    </span>

                                    <br class="auto-style1" />
                                </h5>

                            </div>

                        </div>
                    </div>

                </div>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-4"></div>
                            <div class="col-md-4" style="text-align: center">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-4"></div>
                        </div>
                        <div class="row">
                            <asp:HiddenField ID="hdnsplflag" runat="server" />
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN ID<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>DD No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Award No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlaward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlaward_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Survey No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlsurveyno" runat="server" CssClass="form-control select2" AutoPostBack="true"
                                    OnSelectedIndexChanged="ddlsurveyno_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <%--    <div class="col-sm-3">
                        <label>Rc. No <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcno" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                    </div>--%>
                            <%--  <div class="col-sm-3">
                        <label>Date <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcdate" runat="server" CssClass="form-control rcdtp" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                    </div>--%>
                        </div>
                        <asp:Panel ID="pnlform" runat="server" Visible="false" CssClass="">


                            <div class="row m-0">

                                <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Publication of Declaration  (U/s 19 of the RFCT in LAR&R ACT, 2013) </h5>

                            </div>
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Land Acquisition Case No.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtlandacqcaseno" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" ReadOnly="true" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Date <span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtlandacqdate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Gazette No.<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtGazetteNo" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Date of Publication<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtGazetteNodateofpublication" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Name of the News Paper-1<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtnameofnewpapper1" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Date of Publication<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtnewspapper1date" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" ReadOnly="true" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Name of the News Paper-2<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtnameofnewpapper2" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Date of Publication<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtnewspapper2date" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" ReadOnly="true" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Locality publication<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtLocalitypublication" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Date of Publication<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtLocalitypublicationdate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" ReadOnly="true" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label><strong>Particulars of abatement of Government Revenue, or of the capitalized value paid</strong>:</label>
                                    <asp:TextBox ID="txtabatementpaid" runat="server" CssClass="form-control decimal"
                                        Autocomplete="off"></asp:TextBox>
                                </div>

                                <div class="col-sm-3">
                                    <label>Details of Notice Published Under Sec 21(l)<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtnoticepublished" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Notice Issued Under Sec 21(l)<span style="color: red">*</span>:</label>
                                    <asp:TextBox ID="txtNoticeissued" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label><strong>The date from which the abatement takes effect</strong>:</label>
                                    <asp:TextBox ID="txtabatementdate" runat="server" CssClass="form-control dtp"
                                        AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label><strong>Date on which possession was taken U/s. 38(1) & 40(1) of Act of 30/2013</strong>:</label>
                                    <asp:TextBox ID="txtpossessiondate" runat="server" CssClass="form-control dtp"
                                        Autocomplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                            </div>

                            <div class="row m-0">

                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; color: #fff; margin-top: 10px">List of Land Owner's Interested</h5>

                            </div>
                            <div class="row">

                                <div class="col-md-12">
                                    <div class="forms1 btn-font outer-wrapper pnform table-responsive" style="border: 2px solid #2c587e; border-radius: 5px; padding: 10px 5px; overflow-x: auto">
                                        <asp:GridView ID="GrdAppro" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="false" OnPreRender="GrdAppro_PreRender" OnRowDataBound="GrdAppro_RowDataBound" ShowHeaderWhenEmpty="true">
                                            <Columns>
                                                <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                                    <ItemTemplate>
                                                        <%# Container.DataItemIndex+1 %>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblname" runat="server" Width="130px" Text='<%# Eval("Name_Address_IntrstedPersion") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:BoundField DataField="Land_Parcel_SurveyNo" HeaderText="R.S.No." ItemStyle-HorizontalAlign="Left" ItemStyle-Width="50px" />
                                                <asp:BoundField DataField="Extent" HeaderText="Extent (in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="80px" />
                                                <asp:BoundField DataField="Finel_Market_Value" HeaderText="Market Value (in Rs.)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="100px" />
                                                <%--     <asp:TemplateField HeaderText="Extent of Land to Land Provided (Acrs)" ItemStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtextentltol" runat="server" CssClass="form-control decimal"
                                                            AutoComplete="off" MaxLength="20" Width="150px" Text='<%# Eval("Land_Land_Provided_Extent") %>'></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Extent of Developed Land Offered (Acrs)" ItemStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtextentdeveloped" runat="server" CssClass="form-control decimal"
                                                            AutoComplete="off" MaxLength="20" Width="150px" Text='<%# Eval("Developed_Land_Offered_Extent") %>'></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Net Area for which Compensation to be paid (Acrs)" ItemStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtnetarea" runat="server" CssClass="form-control decimal"
                                                            AutoComplete="off" MaxLength="20" Width="150px" Text='<%# Eval("NetArea_Compensation_To_Be_Paid") %>'></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                                <asp:TemplateField HeaderText="Total Amount Payable (Rs.)" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtamountpayable" runat="server" CssClass="form-control decimal"
                                                            AutoComplete="off" MaxLength="20" Width="150px" Text='<%# Eval("Total_Amount_Payable") %>' onkeypress="javascript:return CheckZeroSeries(this.id);" ReadOnly="true"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtaadhar" runat="server" CssClass="form-control"
                                                            AutoComplete="off" MaxLength="12" Width="130px" Text='<%# Eval("Aadhar_No") %>' onkeypress="javascript:return isNumber(event)" ReadOnly="true"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Bank Account No" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtbankacc" runat="server" CssClass="form-control"
                                                            AutoComplete="off" MaxLength="20" Width="180px" Text='<%# Eval("Bank_Account_No") %>' onkeypress="javascript:return isNumber(event)"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="IFSC Code" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtifsccode" runat="server" CssClass="form-control ifsc"
                                                            AutoComplete="off" MaxLength="20" Width="110px" Text='<%# Eval("IFSC_Code") %>' onkeypress="javascript:return allowAlphaNumericSpace(event)"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Name of the Bank" ItemStyle-Width="1000px">
                                                    <ItemTemplate>
                                                        <asp:HiddenField ID="hdnbank" runat="server" Value='<%# Eval("BankName") %>' />
                                                        <asp:DropDownList ID="ddlbank" runat="server" Width="200px" CssClass="form-control"></asp:DropDownList>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Branch" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:TextBox ID="txtbranch" runat="server" CssClass="form-control"
                                                            AutoComplete="off" MaxLength="20" Width="200px" Text='<%# Eval("Branch") %>' onkeypress="javascript:return OnlyAlphabets(event)"></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Nature of Interest" ItemStyle-Width="500px">
                                                    <ItemTemplate>
                                                        <asp:HiddenField ID="hdnDistrictID" runat="server" Value='<%# Eval("DistrictID") %>' />
                                                        <asp:HiddenField ID="hdnProjectID" runat="server" Value='<%# Eval("ProjectID") %>' />
                                                        <asp:HiddenField ID="hdnRequisitionNo" runat="server" Value='<%# Eval("RequisitionNo") %>' />
                                                        <asp:HiddenField ID="hdnPIN" runat="server" Value='<%# Eval("PIN") %>' />
                                                        <asp:HiddenField ID="hdnDD_Id" runat="server" Value='<%# Eval("DD_Id") %>' />

                                                        <asp:HiddenField ID="hdnFinel_Market_Value" runat="server" Value='<%# Eval("Finel_Market_Value") %>' />
                                                        <asp:HiddenField ID="hdnExtent" runat="server" Value='<%# Eval("Extent") %>' />
                                                        <asp:HiddenField ID="hdnAward_No" runat="server" Value='<%# Eval("Award_No") %>' />
                                                        <asp:HiddenField ID="hdnLand_Parcel" runat="server" Value='<%# Eval("Land_Parcel") %>' />
                                                        <asp:HiddenField ID="hdnLand_Parcel_SurveyNo" runat="server" Value='<%# Eval("Land_Parcel_SurveyNo") %>' />
                                                        <asp:HiddenField ID="hdnApp1_Child_DD_AutoID" runat="server" Value='<%# Eval("App1_Child_DD_AutoID") %>' />
                                                        <asp:Label ID="lblApp1_Child_DD_AutoID" Visible="false" runat="server" Text='<%# Eval("App1_Child_DD_AutoID") %>' />
                                                        <asp:TextBox ID="txtref" runat="server" CssClass="form-control txtpros txtheight" Width="200px"
                                                            AutoComplete="off" TextMode="MultiLine" Text='<%# Eval("Description") %>'></asp:TextBox>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                    </div>

                                </div>


                            </div>

                            <asp:Panel ID="pnlremarks" runat="server" Style="margin-top: 10px">

                                <asp:HiddenField ID="hfddid" runat="server" />

                                <asp:HiddenField ID="hfregid" runat="server" />
                                <div class="row">
                                    <div class="col-md-12">

                                        <label>a. Apportionment<span style="color: red">*</span>:</label>
                                        <div>

                                            <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">


                                                <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control txtpros"
                                                    AutoComplete="off" TextMode="MultiLine"></asp:TextBox>



                                            </div>


                                        </div>



                                    </div>
                                </div>

                                <div class="row" style="margin-top: 10px">
                                    <div class="col-md-12">
                                        <label style="float: left; margin-right: 20px;">b. Referred to LARR Authority under Section 64 of LARR Act <span style="color: red">*</span> :</label>
                                        <%--<asp:CheckBox ID="chkreferred" runat="server" />--%>
                                        <asp:RadioButtonList ID="rbtnlstreferred" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>
                                        <div>

                                            <div>


                                                <asp:TextBox ID="txtreferred" runat="server" CssClass="form-control txtpros"
                                                    AutoComplete="off" TextMode="MultiLine" Style="display: none;"></asp:TextBox>



                                            </div>


                                            <%--<div id="divpayment" runat="server" style="display: none;">
                                                <label>&nbsp;&nbsp; Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act:</label>

                                                <asp:TextBox ID="txtpayment" runat="server" CssClass="form-control txtpros"
                                                    AutoComplete="off" TextMode="MultiLine" MaxLength="1000"></asp:TextBox>



                                            </div>--%>
                                        </div>



                                    </div>
                                </div>

                                <div class="row" style="margin-top: 10px">
                                    <div class="col-md-12">
                                        <label style="float: left; margin-right: 20px;">&nbsp;&nbsp; Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act:</label>
                                        <%--<asp:CheckBox ID="chkpayment" runat="server" />--%>
                                        <asp:RadioButtonList ID="rbtnlstpayment" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>

                                        <div id="divpayment" runat="server" style="display: none;">


                                            <asp:TextBox ID="txtpayment" runat="server" CssClass="form-control txtpros"
                                                AutoComplete="off" TextMode="MultiLine" MaxLength="1000" onkeypress="javascript:return CheckZeroSeries(this.id);"></asp:TextBox>

                                            <div class="row" style="margin-top: 10px">
                                                <div class="col-sm-4">
                                                    <label>Name & Address of the LARR Authority<span style="color: red">*</span>:</label>
                                                    <asp:TextBox ID="txtnameaddress" runat="server" CssClass="form-control" MaxLength="300"></asp:TextBox>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>Amount Deposited<span style="color: red">*</span>:</label>
                                                    <asp:TextBox ID="txtamtdeposited" runat="server" CssClass="form-control decimal" MaxLength="20" onkeypress="javascript:return CheckZeroSeries(this.id);"></asp:TextBox>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label>Reference of Deposit<span style="color: red">*</span>:</label>
                                                    <asp:TextBox ID="txtReferenceofDeposit" runat="server" CssClass="form-control decimal" MaxLength="100" onkeypress="javascript:return CheckZeroSeries(this.id);"></asp:TextBox>
                                                </div>
                                            </div>

                                        </div>






                                    </div>
                                </div>


                                <div class="row">
                                    <div class="col-md-12">
                                        <label style="float: left; margin-right: 20px;">
                                            c. Land to Land under Schedule II of 2 of RFCT LARR Act <span style="color: red">*</span> :</label>
                                        <%--<asp:CheckBox ID="chklandtoland" runat="server" />--%>
                                        <asp:RadioButtonList ID="rbtnlstlandtoland" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>



                                    </div>
                                </div>

                                <div id="divlandtoland" runat="server" style="display: none; margin-top: 10px">

                                    <div class="row">
                                        <div class="col-md-6">
                                            <div class="col-md-12 landtoland">
                                                <h6 class="text-center">Details of Land being Acquired</h6>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <label>District  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtDistrictacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>Mandal </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtMandalacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Name of the Village </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtvillagenameacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Sy.No  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSyNoacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Extent (Acrs)  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtExtentacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>



                                                <div class="col-md-6">
                                                    <label>East  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtEastacq2" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>West  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtWestacq2" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>North  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtNorthacq2" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>South  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSouthacq2" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>





                                            </div>

                                        </div>


                                        <div class="col-md-6">
                                            <div class="col-md-12 landtoland">
                                                <h6 class="text-center">Details of Land to Land Provided</h6>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <label>District  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%--<asp:TextBox ID="txtDistrictprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlDistrictprov2" runat="server" CssClass="form-control">
                                                    </asp:DropDownList>
                                                </div>


                                                <div class="col-md-6">
                                                    <label>Mandal </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%-- <asp:TextBox ID="txtMandalprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlMandalprov2" runat="server" CssClass="form-control" AutoPostBack="true"
                                                        OnSelectedIndexChanged="ddlMandalprov2_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Name of the Village </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%--<asp:TextBox ID="txtvillagenameprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlvillagenameprov2" runat="server" CssClass="form-control" AutoPostBack="true"
                                                        OnSelectedIndexChanged="ddlvillagenameprov2_SelectedIndexChanged">
                                                        <asp:ListItem>Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Sy.No  </label>
                                                </div>
                                                <div class="col-md-6" style="margin-bottom: 25px">
                                                    <%--<asp:TextBox ID="txtSyNoprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlSyNoprov2" runat="server" CssClass="form-control select2" Width="290">
                                                        <asp:ListItem>Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Extent (Acrs)  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtExtentprov2" runat="server" CssClass="form-control"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                                                        TargetControlID="txtExtentprov2" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </div>



                                                <div class="col-md-6">
                                                    <label>East  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtEastprov2" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>West  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtWestprov2" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>North  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtNorthprov2" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>South  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSouthprov2" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>


                                            </div>
                                        </div>
                                    </div>





                                </div>


                                <div class="row">
                                    <div class="col-md-12">
                                        <label style="float: left; margin-right: 20px;">d. Offer for Developed Land under Schedule II of 3 of RFCT LARR Act acquired for urbanization <span style="color: red">*</span> :</label>
                                        <%--<asp:CheckBox ID="chkdevloped" runat="server" />--%>

                                        <asp:RadioButtonList ID="rbtnlstdevloped" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>


                                    </div>
                                </div>

                                <div id="divdeveloped" runat="server" style="display: none; margin-top: 10px">
                                    <div class="row ">

                                        <div class="col-md-6">
                                            <div class="col-md-12 landtoland">
                                                <h6 class="text-center">Details of Land being Acquired</h6>
                                            </div>
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <label>District  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtDistrictacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>Mandal </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtMandalacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Name of the Village </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtvillagenameacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Sy.No  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSyNoacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>Extent (Acrs)  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtExtentacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>East  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtEastacq3" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>West  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtWestacq3" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>North  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtNorthacq3" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>South  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSouthacq3" runat="server" ReadOnly="true" CssClass="form-control"></asp:TextBox>
                                                </div>


                                            </div>
                                        </div>


                                        <div class="col-md-6 landtoland">
                                            <div class="col-md-12">
                                                <h6 class="text-center">Details of Land to Land Provided</h6>
                                            </div>
                                            <dsiv class="row">

                                                <div class="col-md-6">
                                                    <label>District  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%--<asp:TextBox ID="txtDistrictprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlDistrictprov3" runat="server" CssClass="form-control">
                                                    </asp:DropDownList>
                                                </div>


                                                <div class="col-md-6">
                                                    <label>Mandal </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%--<asp:TextBox ID="txtMandalprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlMandalprov3" runat="server" CssClass="form-control" AutoPostBack="true"
                                                        OnSelectedIndexChanged="ddlMandalprov3_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>Name of the Village </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <%--<asp:TextBox ID="txtvillagenameprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlvillagenameprov3" runat="server" CssClass="form-control" AutoPostBack="true"
                                                        OnSelectedIndexChanged="ddlvillagenameprov3_SelectedIndexChanged">
                                                        <asp:ListItem>Select</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>Sy.No  </label>
                                                </div>
                                                <div class="col-md-6" style="margin-bottom: 25px">
                                                    <%--<asp:TextBox ID="txtSyNoprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                    <asp:DropDownList ID="ddlSyNoprov3" runat="server" CssClass="form-control select2" Width="290">
                                                        <asp:ListItem>Select</asp:ListItem>
                                                    </asp:DropDownList>

                                                </div>



                                                <div class="col-md-6">
                                                    <label>Extent (Acrs)  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtExtentprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                                        TargetControlID="txtExtentprov3" ValidChars="0123456789.">
                                                    </ajax:FilteredTextBoxExtender>
                                                </div>

                                                <div class="col-md-6">
                                                    <label>East  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtEastprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>West  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtWestprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>North  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtNorthprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>
                                                <div class="col-md-6">
                                                    <label>South  </label>
                                                </div>
                                                <div class="col-md-6">
                                                    <asp:TextBox ID="txtSouthprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                </div>

                                            </dsiv>

                                        </div>

                                    </div>


                                </div>
                            </asp:Panel>


                            <div class="row" style="margin-top: 10px">
                                <div class="d-flex justify-content-end mb-input">
                                    <asp:Button ID="btnGenerate" runat="server" class="btn btn-primary" Text="Generate Form -IX & Forward to Collector" OnClientClick="return validatedata();" OnClick="btnGenerate_Click" Style="margin-right: 15px" />
                                    <asp:Button ID="btnclear" runat="server" class="btn btn-danger" Text="Clear" OnClick="btnclear_Click" />
                                    <%--<asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                                </div>
                            </div>

                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />
                        <asp:PostBackTrigger ControlID="ddlReqNo" />
                        <asp:PostBackTrigger ControlID="ddlPN" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                        <asp:PostBackTrigger ControlID="btnGenerate" />
                        <asp:PostBackTrigger ControlID="btnclear" />
                        <asp:PostBackTrigger ControlID="ddlaward" />
                        <asp:PostBackTrigger ControlID="ddlsurveyno" />
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />

                        <asp:PostBackTrigger ControlID="ddlDistrictprov2" />
                        <asp:PostBackTrigger ControlID="ddlMandalprov2" />
                        <asp:PostBackTrigger ControlID="ddlvillagenameprov2" />
                        <asp:PostBackTrigger ControlID="ddlSyNoprov2" />

                        <asp:PostBackTrigger ControlID="ddlDistrictprov3" />
                        <asp:PostBackTrigger ControlID="ddlMandalprov3" />
                        <asp:PostBackTrigger ControlID="ddlvillagenameprov3" />
                        <asp:PostBackTrigger ControlID="ddlSyNoprov3" />

                    </Triggers>
                </asp:UpdatePanel>


            </div>
        </div>

    </section>
    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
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

        $('.rcdtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //onSelect: function (datetext) {
            //    //console.log($(this).val());
            //    //var datetypevar = $(".rcdtp").datepicker('getDate');
            //    //var copydate = $.datepicker.formatDate('dd/mm/yyyy', datetypevar);
            //    $("#ContentPlaceHolder1_txtlandacqdate").val(datetext);
            //}
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
        $(".rcdtp").on("change", function () {
            $("#ContentPlaceHolder1_txtlandacqdate").val($(this).val());
        })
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
            var filter = /[A-Za-z ]/;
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

        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
                !(code > 64 && code < 91) && // upper alpha (A-Z)
                !(code > 96 && code < 123)) { // lower alpha (a-z)
                e.preventDefault();
            }
        }
        function AllowSpace(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == " ") {
                // alert('First Letter should not start with Space and Special Characters');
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
            var filter = /[0-9 ]/;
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
        function CheckZeroSeries(id) {
            var Firstval = $('#' + id).val().replace(/[\s\0\n\r]/g, "");
            if (Firstval.indexOf(0) == "0" || Firstval.indexOf(0) == 0) {
                Message('Error', 'Enter Valid Amount', 'error');

                $('#' + id).val("");
                $('#' + id).focus();
                return false;
            }
        }
        $(function () {
            //$("#ContentPlaceHolder1_chkreferred").change(function () { //rbtnlstreferred

            if ($('#ContentPlaceHolder1_rbtnlstreferred input:checked').val() == "Y") {
                $("#ContentPlaceHolder1_txtreferred").css("display", "block");
                //$("#ContentPlaceHolder1_divpayment").css("display", "block"); //divpayment
            }
            else {
                $("#ContentPlaceHolder1_txtreferred").css("display", "none");
                //$("#ContentPlaceHolder1_divpayment").css("display", "none"); //divpayment
            }

            if ($('#ContentPlaceHolder1_rbtnlstpayment input:checked').val() == "Y") {
                //$("#ContentPlaceHolder1_txtpayment").css("display", "block");
                $("#ContentPlaceHolder1_divpayment").css("display", "block"); //divpayment
            }
            else {
                //$("#ContentPlaceHolder1_txtpayment").css("display", "none");
                $("#ContentPlaceHolder1_divpayment").css("display", "none"); //divpayment
            }

            if ($('#ContentPlaceHolder1_rbtnlstlandtoland input:checked').val() == "Y") {
                $("#ContentPlaceHolder1_divlandtoland").css("display", "block");
            }
            else {
                $("#ContentPlaceHolder1_divlandtoland").css("display", "none");
            }
            if ($('#ContentPlaceHolder1_rbtnlstdevloped input:checked').val() == "Y") {
                $("#ContentPlaceHolder1_divdeveloped").css("display", "block");
            }
            else {
                $("#ContentPlaceHolder1_divdeveloped").css("display", "none");
            }


            $("#ContentPlaceHolder1_rbtnlstreferred").change(function () { //
                debugger;
                document.getElementById('<%= txtreferred.ClientID %>').value = "";
                //if ($(this).is(":checked")) {
                if ($('#ContentPlaceHolder1_rbtnlstreferred input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_txtreferred").css("display", "block");

                    //$("#ContentPlaceHolder1_txtpayment").css("display", "block"); //divpayment
                    //$("#ContentPlaceHolder1_divpayment").css("display", "block"); //divpayment
                }
                else {



                    $("#ContentPlaceHolder1_txtreferred").css("display", "none");


                    //$("#ContentPlaceHolder1_txtpayment").css("display", "none");
                    //$("#ContentPlaceHolder1_divpayment").css("display", "none"); //divpayment
                }

            });
            $("#ContentPlaceHolder1_rbtnlstpayment").change(function () {
                document.getElementById('<%= txtpayment.ClientID %>').value = "";
                document.getElementById('<%= txtnameaddress.ClientID %>').value = "";
                document.getElementById('<%= txtamtdeposited.ClientID %>').value = "";
                document.getElementById('<%= txtReferenceofDeposit.ClientID %>').value = "";
                if ($('#ContentPlaceHolder1_rbtnlstpayment input:checked').val() == "Y") {
                    //$("#ContentPlaceHolder1_txtpayment").css("display", "block");
                    $("#ContentPlaceHolder1_divpayment").css("display", "block"); //divpayment
                }
                else {
                    //$("#ContentPlaceHolder1_txtpayment").css("display", "none");


                    $("#ContentPlaceHolder1_divpayment").css("display", "none"); //divpayment
                }

            })

            //
            //$("#ContentPlaceHolder1_chklandtoland").change(function () {

            $("#ContentPlaceHolder1_rbtnlstlandtoland").change(function () { //
                //if ($(this).is(":checked")) {
                debugger;
                document.getElementById('<%= ddlMandalprov2.ClientID %>').value = "";
                document.getElementById('<%= ddlvillagenameprov2.ClientID %>').value = "";
                document.getElementById('<%= ddlSyNoprov2.ClientID %>').value = "";
                $('#<%= ddlSyNoprov2.ClientID %> option').remove();// = "";
                document.getElementById('<%= txtExtentprov2.ClientID %>').value = "";

                document.getElementById('<%= txtEastprov2.ClientID %>').value = "";
                document.getElementById('<%= txtWestprov2.ClientID %>').value = "";
                document.getElementById('<%= txtNorthprov2.ClientID %>').value = "";
                document.getElementById('<%= txtSouthprov2.ClientID %>').value = "";
                if ($('#ContentPlaceHolder1_rbtnlstlandtoland input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_divlandtoland").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_divlandtoland").css("display", "none");
                }

            })
            //$("#ContentPlaceHolder1_chkdevloped").change(function () {
            $("#ContentPlaceHolder1_rbtnlstdevloped").change(function () { //
                document.getElementById('<%= ddlMandalprov3.ClientID %>').value = "";
                document.getElementById('<%= ddlvillagenameprov3.ClientID %>').value = "";
                document.getElementById('<%= ddlSyNoprov3.ClientID %>').value = "";
                $('#<%= ddlSyNoprov3.ClientID %> option').remove();// = "";
                document.getElementById('<%= txtExtentprov3.ClientID %>').value = "";

                document.getElementById('<%= txtEastprov3.ClientID %>').value = "";
                document.getElementById('<%= txtWestprov3.ClientID %>').value = "";
                document.getElementById('<%= txtNorthprov3.ClientID %>').value = "";
                document.getElementById('<%= txtSouthprov3.ClientID %>').value = "";
                //if ($(this).is(":checked")) {
                if ($('#ContentPlaceHolder1_rbtnlstdevloped input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_divdeveloped").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_divdeveloped").css("display", "none");
                }

            })
        });
    </script>
    <script>
        $(document).ready(function () {

            $(".ifsc").change(function () {
                var inputvalues = $(this).val();
                var reg = /[A-Z|a-z]{4}[0][a-zA-Z0-9]{6}$/;
                if (inputvalues.match(reg)) {
                    return true;
                }
                else {
                    $(".ifsc").val("");
                    Message('Error', 'Please Enter Valid IFSC code', 'error');


                    return false;
                }
            });

        });
        function validatedata() {


            if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00" || document.getElementById('<%= ddlProjectName.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlReqNo.ClientID %>').value == "00" || document.getElementById('<%= ddlReqNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisition No.', 'error');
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

            if (document.getElementById('<%= ddlaward.ClientID %>').value == "00" || document.getElementById('<%= ddlaward.ClientID %>').value == "") {
                Message('Error', 'Please Select Award No.', 'error');
                document.getElementById('<%= ddlaward.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= ddlsurveyno.ClientID %>').value == "00" || document.getElementById('<%= ddlsurveyno.ClientID %>').value == "") {
                Message('Error', 'Please Select Survey No.', 'error');
                document.getElementById('<%= ddlsurveyno.ClientID %>').focus();
                return false;
            }
            <%--    if (document.getElementById('<%= txtrcno.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Rc. No', 'error');
                document.getElementById('<%= txtrcno.ClientID %>').focus();
                return false;
             }--%>
            <%--   if (document.getElementById('<%= txtrcdate.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Rc. Date', 'error');
                document.getElementById('<%= txtrcdate.ClientID %>').focus();
                return false;
             }--%>
            if (document.getElementById('<%= txtlandacqcaseno.ClientID %>').value == "") {
                Message('Error', 'Please Enter Land Acquisition Case No', 'error');
                document.getElementById('<%= txtlandacqcaseno.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtlandacqdate.ClientID %>').value == "") {
                Message('Error', 'Please Enter Land Acquisition Date', 'error');
                document.getElementById('<%= txtlandacqdate.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= txtGazetteNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Gazette No', 'error');
                document.getElementById('<%= txtGazetteNo.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtGazetteNodateofpublication.ClientID %>').value == "") {
                Message('Error', 'Please Enter Gazette Date of Publication', 'error');
                document.getElementById('<%= txtGazetteNodateofpublication.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtnameofnewpapper1.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-1', 'error');
                document.getElementById('<%= txtnameofnewpapper1.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtnewspapper1date.ClientID %>').value == "") {
                Message('Error', 'Please Enter News Paper-1 Date of Publication', 'error');
                document.getElementById('<%= txtnewspapper1date.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtnameofnewpapper2.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the News Paper-2', 'error');
                document.getElementById('<%= txtnameofnewpapper2.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtnewspapper2date.ClientID %>').value == "") {
                Message('Error', 'Please Enter News Paper-2 Date of Publication', 'error');
                document.getElementById('<%= txtnewspapper2date.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtLocalitypublication.ClientID %>').value == "") {
                Message('Error', 'Please Enter Locality publication', 'error');
                document.getElementById('<%= txtLocalitypublication.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').value == "") {
                Message('Error', 'Please Enter Locality Date of Publication', 'error');
                document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtnoticepublished.ClientID %>').value == "") {
                Message('Error', 'Please Select Details of Notice Published Under Sec 21(l)', 'error');
                document.getElementById('<%= txtnoticepublished.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtNoticeissued.ClientID %>').value == "") {
                Message('Error', 'Please Select Notice Issued Under Sec 21(l)', 'error');
                document.getElementById('<%= txtNoticeissued.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').value == "") {
                Message('Error', 'Please Enter Locality Date of Publication', 'error');
                document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').focus();
                return false;
            }
            var chkgrid = true;

            $("#ContentPlaceHolder1_GrdAppro tr").each(function () {
                var txtextentltol = $(this).closest('tr').find('[id*=txtextentltol]').val();
                var txtextentdeveloped = $(this).closest('tr').find('[id*=txtextentdeveloped]').val();
                var txtnetarea = $(this).closest('tr').find('[id*=txtnetarea]').val();
                var txtamountpayable = $(this).closest('tr').find('[id*=txtamountpayable]').val();
                var txtaadhar = $(this).closest('tr').find('[id*=txtaadhar]').val();
                var txtbankacc = $(this).closest('tr').find('[id*=txtbankacc]').val();

                var txtifsccode = $(this).closest('tr').find('[id*=txtifsccode]').val();
                var ddlbank = $(this).closest('tr').find('[id*=ddlbank]').val();
                var txtbranch = $(this).closest('tr').find('[id*=txtbranch]').val();
                var txtref = $(this).closest('tr').find('[id*=txtref]').val();

                if (txtextentltol == '' || txtextentdeveloped == '' || txtnetarea == '' || txtamountpayable == '' || txtaadhar == '' || txtbankacc == '' || txtifsccode == '' || ddlbank == '' || txtbranch == '' || txtref == '') {
                    if (txtextentltol == '') {
                        Message('Error', 'Please Enter Extent of Land to Land Provided (Acrs)', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtextentdeveloped == '') {
                        Message('Error', 'Please Enter Extent of Developed Land Offered (Acrs)', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtnetarea == '') {
                        Message('Error', 'Please Enter Net Area for which Compensation to be paid (Acrs)', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtamountpayable == '') {
                        Message('Error', 'Please Enter Total Amount Payable (Rs.)', 'error');
                        chkgrid = false;
                        return false;
                    }
                    //if (txtaadhar == '') {
                    //    Message('Error', 'Please Enter Aadhaar No', 'error');
                    //    chkgrid = false;
                    //    return false;
                    //}
                    if (txtbankacc == '') {
                        Message('Error', 'Please Enter Bank Account No', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtifsccode == '') {
                        Message('Error', 'Please Enter IFSC Code', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (ddlbank == '') {
                        Message('Error', 'Please Enter Name of the Bank', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtbranch == '') {
                        Message('Error', 'Please Enter Branch', 'error');
                        chkgrid = false;
                        return false;
                    }
                    if (txtref == '') {
                        Message('Error', 'Please Enter Nature of Interest', 'error');
                        chkgrid = false;
                        return false;
                    }
                }
            });
            if (chkgrid == false) {

                Message('Error', 'Please Enter All Feilds in List of Land Owners Interested', 'error');

                return false;

            }
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter APPORTIONMENT', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
                return false;
            }
            //if ($("#ContentPlaceHolder1_chkreferred").is(":checked")) {
            if ($('#ContentPlaceHolder1_rbtnlstreferred').find('input:checked').length == 0) {
                Message('Error', 'Please Select Referred to LARR Authority under Section 64 of LARR Act', 'error');
                document.getElementById('<%= txtreferred.ClientID %>').focus();
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstreferred').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstreferred').find('input:checked').val() == "Y") {
                if (document.getElementById('<%= txtreferred.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Referred to LARR Authority under Section 64 of LARR Act', 'error');
                    document.getElementById('<%= txtreferred.ClientID %>').focus();
                    return false;
                }

                <%--if (document.getElementById('<%= txtpayment.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                    document.getElementById('<%= txtpayment.ClientID %>').focus();
                    return false;
                }--%>
            }
            <%--if ($("#ContentPlaceHolder1_chkpayment").is(":checked")) {
                if (document.getElementById('<%= txtpayment.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                    document.getElementById('<%= txtpayment.ClientID %>').focus();
                    return false;
                }
            }--%>
            if ($('#ContentPlaceHolder1_rbtnlstpayment').find('input:checked').length == 0) {
                Message('Error', 'Please Select Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                //document.getElementById('<%= txtpayment.ClientID %>').focus();
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstpayment').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstpayment').find('input:checked').val() == "Y") {

                if (document.getElementById('<%= txtpayment.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                    document.getElementById('<%= txtpayment.ClientID %>').focus();
                    return false;
                }

                if (document.getElementById('<%= txtnameaddress.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Name & Address of the LARR Authority', 'error');
                    document.getElementById('<%= txtnameaddress.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtamtdeposited.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Amount Deposited', 'error');
                    document.getElementById('<%= txtamtdeposited.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtReferenceofDeposit.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Reference of Deposit', 'error');
                    document.getElementById('<%= txtReferenceofDeposit.ClientID %>').focus();
                    return false;
                }
            }


            //if ($("#ContentPlaceHolder1_chklandtoland").is(":checked")) {
            if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length == 0) {
                Message('Error', 'Please Select Land to Land under Schedule II of 2 of RFCT LARR Act', 'error');
                document.getElementById('<%= txtreferred.ClientID %>').focus();
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').val() == "Y") {
                if (document.getElementById('<%= ddlDistrictprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    document.getElementById('<%= ddlDistrictprov2.ClientID %>').focus();
                    return false;
                }

                if (document.getElementById('<%= ddlMandalprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    document.getElementById('<%= ddlMandalprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= ddlvillagenameprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    document.getElementById('<%= ddlvillagenameprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= ddlSyNoprov2.ClientID %>').value == "" || document.getElementById('<%= ddlSyNoprov2.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    document.getElementById('<%= ddlSyNoprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    document.getElementById('<%= txtExtentprov2.ClientID %>').focus();
                    return false;
                }

                if (document.getElementById('<%= txtEastprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter East', 'error');
                    document.getElementById('<%= txtEastprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtWestprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter West', 'error');
                    document.getElementById('<%= txtWestprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtNorthprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter North', 'error');
                    document.getElementById('<%= txtNorthprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtSouthprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter South', 'error');
                    document.getElementById('<%= txtSouthprov2.ClientID %>').focus();
                    return false;
                }


            }

            //if ($("#ContentPlaceHolder1_chkdevloped").is(":checked")) {
            if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length == 0) {
                Message('Error', 'Please Select Offer for Developed Land under Schedule II of 3 of RFCT LARR Act', 'error');
                document.getElementById('<%= txtreferred.ClientID %>').focus();
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').val() == "Y") {

                if (document.getElementById('<%= ddlDistrictprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    document.getElementById('<%= ddlDistrictprov3.ClientID %>').focus();
                    return false;
                }

                if (document.getElementById('<%= ddlMandalprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    document.getElementById('<%= ddlMandalprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= ddlvillagenameprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    document.getElementById('<%= ddlvillagenameprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= ddlSyNoprov3.ClientID %>').value == "" || document.getElementById('<%= ddlSyNoprov3.ClientID %>').value == "00") {
                    Message('Error', 'Please Enter Sy.No', 'error');
                    document.getElementById('<%= ddlSyNoprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    document.getElementById('<%= txtExtentprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtEastprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter East', 'error');
                    document.getElementById('<%= txtEastprov2.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtWestprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter West', 'error');
                    document.getElementById('<%= txtWestprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtNorthprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter North', 'error');
                    document.getElementById('<%= txtNorthprov3.ClientID %>').focus();
                    return false;
                }
                if (document.getElementById('<%= txtSouthprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter South', 'error');
                    document.getElementById('<%= txtSouthprov3.ClientID %>').focus();
                    return false;
                }

            }




            <%--     if (document.getElementById('<%= txtabatementpaid.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Particulars of abatement of Government Revenue, or of the capitalized value paid', 'error');
                document.getElementById('<%= txtabatementpaid.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtabatementdate.ClientID %>').value == "") {
                  Message('Error', 'Please Enter The date from which the abatement takes effect', 'error');
                document.getElementById('<%= txtabatementdate.ClientID %>').focus();
                return false;
              }
             if (document.getElementById('<%= txtpossessiondate.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Date on which possession was taken U/s. 38(1) & 40(1) of Act of 30/2013.', 'error');
                document.getElementById('<%= txtpossessiondate.ClientID %>').focus();
                return false;
             }--%>
            return true;
        }
    </script>
</asp:Content>
