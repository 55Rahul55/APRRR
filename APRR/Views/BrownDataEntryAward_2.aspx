<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataEntryAward_2.aspx.cs" Inherits="APRR.Views.BrownDataEntryAward_2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <%--<script src="../assets/bootstrap.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>

    <style>
        .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
        }
    </style>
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

        .grdtable th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        .groupHeader {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvLandtoland tbody tr:first-child {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        ##ContentPlaceHolder1_gvLandtoland tbody tr th {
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

        .empty-row td {
            text-align: center;
            vertical-align: middle;
            font-weight: bold;
            padding: 10px;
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

        /*     .table tbody,
        .table tbody tr,
        .table tbody tr td {
            background: #fff !important;
        }*/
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--<ajax:ToolkitScriptManager ID="aj1" runat="server"></ajax:ToolkitScriptManager>--%>
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true" />
    <section class="contact-box">


        <asp:HiddenField ID="hdnDistrict" runat="server" />
        <asp:HiddenField ID="hdnrowid" runat="server" />
        <asp:HiddenField ID="hdnawardno" runat="server" />
        <asp:HiddenField ID="hdnmandal" runat="server" />
        <asp:HiddenField ID="hdnvillage" runat="server" />
        <div class="container">
            <div class="card-style1" style="padding: 3%;">
                <div class="row">
                    <div class="clearfix">
                        <div class="col-md-16">
                            <div class="mb-2">



                                <h5 style="text-align: center; font-size: 20px;">
                                    <span class="auto-style1" style="margin-top: 15px">Land Acquisition Award
                                    </span>
                                    <br class="auto-style1" />
                                </h5>
                            </div>

                        </div>
                    </div>

                </div>
                <div class="row text-end">
                    <div class="col-md-12">

                        <asp:Button ID="btnNew" runat="server" CssClass="pull-right btn btn-primary" OnClick="btnNew_Click" Text="Back"></asp:Button>
                    </div>
                </div>
                <%--  <asp:UpdatePanel ID="up1" runat="server"  >
            <ContentTemplate>--%>
                <!--Section Basic Details Starts-->
                <div class="row mt-4">
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtProjectName" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                        <%--  <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                                </asp:DropDownList>--%>
                    </div>

                    <div class="col-sm-3">
                        <label>Name of the LAO <span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtNameOfTheLao" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Award No. <span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtAwardNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Award Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDateOfIssue" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition taken in accordance with<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqTakenWith" runat="server" CssClass="form-control" >
                            <asp:ListItem Value="" >Select</asp:ListItem>
                             <asp:ListItem Value="RFCT LARR Act 2013" >RFCT LARR Act 2013</asp:ListItem>
                             <asp:ListItem Value="LA Act 1894" >LA Act 1894</asp:ListItem>
                        </asp:DropDownList>
                        <%--<asp:TextBox runat="server" ID="txtReqTakenWith" CssClass="form-control" Autocomplete="off"></asp:TextBox>--%>
                    </div>
                </div>
                <!--Section Basic Details Ends-->

                <div class="row m-0">
                    <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">PN Details</h5>
                </div>

                <!--Section PN Details Starts-->
                <div class="row">
                    <div class="col-sm-3">
                        <label>PN No.<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPnNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>

                    <div class="col-sm-3">
                        <label>PN Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPnIssuedDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication Gazette Number<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPNPublicationGazetteNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication Gazette Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPNPublicationDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                </div>
                <div class="row">
                    <%--  <div class="col-sm-3">
                        <label>Locality of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtLocalityOfPublication" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication No<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPublicationNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>--%>
                    <div class="col-sm-3">
                        <label>Locality Publication Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtLocalityPublicationDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication News paper-1<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPNPublicationNewsPaper" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtdateofpublicationn1" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication News paper-2<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtPNPublicationNewsPaper2" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtdateofpublicationn2" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Upload PN:</label>
                        <asp:HiddenField ID="hdnuploadpnpath" runat="server" />
                        <asp:FileUpload runat="server" ID="fluploadPNFile" CssClass="form-control" />
                        <asp:HyperLink ID="hlpnfile" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                    </div>
                </div>
                <!--Section PN Details Ends-->
                <div class="row m-0">
                    <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Declaration Details</h5>
                </div>


                <!--Section DD Details Starts-->
                <div class="row">
                    <div class="col-sm-3">
                        <label>Declaration No<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Declaration Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDIssuedDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication Gazette Number<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationGzteNumber" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>

                    <div class="col-sm-3">
                        <label>Publication Gazette Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                </div>
                <div class="row">
                    <%--  <div class="col-sm-3">
                        <label>Locality of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDLocalityOfPublication" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication No<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationNo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>--%>
                    <div class="col-sm-3">
                        <label>Locality Publication Date<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDLocalityPublicationDate" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication News paper-1<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationNewsPaper" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationdateNewsPapern1" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Publication News paper-2<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationNewsPaper2" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date of Publication<span style="color: red">*</span>:</label>
                        <asp:TextBox runat="server" ID="txtDDPublicationdateNewsPapern2" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                    </div>

                    <div class="col-sm-3">
                        <label>Upload Declaration:</label>
                        <asp:HiddenField ID="hdnuploadDeclarationPath" runat="server" />
                        <asp:FileUpload runat="server" ID="fluploadDeclarationFile" CssClass="form-control" />
                        <asp:HyperLink ID="hldeclarationFile" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                    </div>
                </div>

                <div class="row m-0">
                    <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Land Details</h5>
                </div>

                <!--Section Land Details Starts-->
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <!--Land Details Entry Starts-->
                        <div class="bg-primary bg-opacity-25 px-3 py-3 rounded">
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>District<span style="color: red">*</span>:</label>
                                    <asp:DropDownList runat="server" ID="ddlDistrict" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3">
                                    <label>Mandal<span style="color: red">*</span>:</label>
                                    <asp:DropDownList runat="server" ID="ddlMandal" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3">
                                    <label>Village<span style="color: red">*</span>:</label>
                                    <asp:DropDownList runat="server" ID="ddlVillage" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3">
                                    <label>Survey No. & Sub Division<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtSurveyNoSubDivision" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Extent (in Acres)<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtExtentInAcres" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Classification<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtClassification" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Land Type<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtLandType" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Name Of The Owner/Interested Person<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtNameOfIntrstPerson" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>

                            </div>


                            <div class="row">
                                <div class="col-sm-3">
                                    <label>Nature Of Interest:</label>
                                    <asp:TextBox runat="server" ID="txtNatureOfIntrest" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Bank Account No.:</label>
                                    <asp:TextBox runat="server" ID="txtBankAccountNo" CssClass="form-control" Autocomplete="off" onkeypress="javascript:return OnlyNumber(event)" MaxLength="18"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Name Of The Bank:</label>
                                    <asp:DropDownList runat="server" ID="ddlNameOfTheBank" CssClass="form-control" Autocomplete="off">
                                    </asp:DropDownList>
                                </div>
                                <div class="col-sm-3">
                                    <label>IFSC Code:</label>
                                    <asp:TextBox runat="server" ID="txtIFSCCode" CssClass="form-control ifsc" Autocomplete="off" MaxLength="11"></asp:TextBox>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-sm-3 mt-4">
                                    <label>Branch:</label>
                                    <asp:TextBox runat="server" ID="txtBranch" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3">
                                    <label>Amount allowed towards trees, structures or any other immovable things (Rs.):</label>
                                    <asp:TextBox runat="server" ID="txtAmountfrTreesImmThings" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-3 mt-3">
                                    <label>Amount allowed for crops (Rs.):</label>
                                    <asp:TextBox runat="server" ID="txtAmountForCrops" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                                </div>

                                <div class="col-sm-3">
                                    <label>Damages under section 23 and 30 of Act 30 of 2013 (Rs.):</label>
                                    <asp:TextBox runat="server" ID="txtDamages" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>

                                </div>
                                <div class="col-sm-3">
                                    <label>Basic Value<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtBasicValue" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>

                                </div>
                                <div class="col-sm-3">
                                    <label>Final Award Amount<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtFinalAwardAmount" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>

                                </div>


                                     <%-- Added Payment radio buttons (06-05-2026)--%> 

                                 <div class="col-sm-3">
                                    <label>Payment Mode<span style="color: red">*</span>:</label>
                                     <asp:RadioButton ID="RadioButton1" runat="server" Text="Yes" GroupName="PaymentMode" />
                                     <asp:RadioButton ID="RadioButton2" runat="server" Text="No"  GroupName="PaymentMode"/>

                                </div>


                            </div>
                            <div class="row text-end">
                                <div class="col-md-12">
                                    <asp:LinkButton ID="lnkadd" runat="server" CssClass="btn btn-primary" OnClick="lnkadd_Click" OnClientClick="return validatelanddetails()" Text="Add" Style="margin-top: 45px;"></asp:LinkButton>

                                </div>
                            </div>
                        </div>
                        <!--Land Details Entry Ends-->
                        <div class="row">

                            <div class="col-md-12">
                                <div class="forms1 btn-font outer-wrapper pnform table-responsive">
                                    <asp:GridView ID="GrdAppro" runat="server" CssClass="table table-bordered grdtable tbldatatablenew" Width="100%" AutoGenerateColumns="false" ShowHeaderWhenEmpty="true" OnPreRender="GrdAppro_PreRender" OnRowCreated="GrdAppro_RowCreated" Visible="false">
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                                <ItemTemplate>
                                                    <%# Container.DataItemIndex+1 %>
                                                    <asp:HiddenField ID="hdnDistrictID" runat="server" Value='<%# Eval("Land_District") %>' />
                                                    <asp:HiddenField ID="hdnMandalID" runat="server" Value='<%# Eval("Land_Mandal") %>' />
                                                    <asp:HiddenField ID="hdnVillageid" runat="server" Value='<%# Eval("Land_Village") %>' />
                                                    <asp:HiddenField ID="hndBankid" runat="server" Value='<%# Eval("Land_Bank_Name") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="District" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDistrict" runat="server" Width="130px" Text='<%# Eval("Land_District_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Mandal" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLand_Mandal" runat="server" Width="130px" Text='<%# Eval("Land_Mandal_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Village" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLand_Village" runat="server" Width="130px" Text='<%# Eval("Land_Village_Name") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="50px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblname" runat="server" Width="130px" Text='<%# Eval("Land_Name_Interested_Person") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField DataField="Land_SurveyNo" HeaderText="Survey No." ItemStyle-HorizontalAlign="Left" ItemStyle-Width="50px" />
                                            <asp:BoundField DataField="Land_Extent" HeaderText="Extent (in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="80px" />
                                            <asp:BoundField DataField="Land_Type" HeaderText="Land Type" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="80px" />
                                            <asp:BoundField DataField="Land_Classification" HeaderText="Classification" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="80px" />
                                            <asp:BoundField DataField="Land_Nature_Interest" HeaderText="Nature of Interest" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="80px" />

                                            <asp:TemplateField HeaderText="Bank Account No" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLand_Bank_AC_No" runat="server" Width="130px" Text='<%# Eval("Land_Bank_AC_No") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Name of the Bank" ItemStyle-Width="1000px">
                                                <ItemTemplate>

                                                    <asp:Label ID="lblLand_Bank_Name" runat="server" Width="130px" Text='<%# Eval("Land_Bank_Name") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="IFSC Code" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLand_IFSC_Code" runat="server" Width="130px" Text='<%# Eval("Land_IFSC_Code") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Branch" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLand_Branch" runat="server" Width="130px" Text='<%# Eval("Land_Branch") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>



                                            <asp:TemplateField HeaderText="Amount allowed for trees, houses or any other immovable things (Rs.)" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAmount_allowed_trees_houses_other" runat="server" Width="130px" Text='<%# Eval("Amount_allowed_trees_houses_other") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Amount allowed for crops (Rs.)" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAmount_allowed_crops" runat="server" Width="130px" Text='<%# Eval("Amount_allowed_crops") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Damages under section 23 and 30 of Act 30 of 2013 (Rs.)" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblBasic_Damage_under_sec_23_30" runat="server" Width="130px" Text='<%# Eval("Basic_Damage_under_sec_23_30") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Basic Value" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblBasicValue" runat="server" Width="130px" Text='<%# Eval("Basic_value") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Final Award Amount" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblFinalAwardAmount" runat="server" Width="130px" Text='<%# Eval("Finel_Award_Amount") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>

                                         <%--   Added Payment Mode in Grid View (07-05-2026)--%>

                                            <asp:TemplateField HeaderText="Payment Mode" ItemStyle-Width="200px">
                                           <ItemTemplate>
                                               <asp:Label ID="lblPaymentMode"
                                                   runat="server"
                                                   Width="130px"
                                                   Text='<%# Eval("Payment_Mode") %>'>
                                               </asp:Label>
                                           </ItemTemplate>
                                       </asp:TemplateField>
                                             

                                            <asp:TemplateField HeaderText="Action">

                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="DeleteDetails" class="btn btn-danger"
                                                        Text="Delete"></asp:LinkButton>
                                                </ItemTemplate>

                                            </asp:TemplateField>


                                        </Columns>
                                    </asp:GridView>
                                </div>

                            </div>


                        </div>
                        <div class="row">
                    <div class="offset-md-2 col-md-3 text-end">
                        <label>Total Extent :</label>
                        
                    </div>
                    <div class="col-md-3">
                        <asp:TextBox runat="server" ID="txtTotalExtentnew" CssClass="form-control" AutoComplete="off" ReadOnly="true"></asp:TextBox>
                    </div>
                    <div class="offset-md-2 col-md-3 text-end">
                        <label>Total Award Amount :</label>
                        
                    </div>
                    <div class="col-md-3">
                        <asp:TextBox runat="server" ID="txtTotalAwardAmountnew" CssClass="form-control" AutoComplete="off" ReadOnly="true"></asp:TextBox>
                    </div>
                </div>
                    </ContentTemplate>

                </asp:UpdatePanel>
                <!--Section Land Details Ends-->
                <!--Section Market Value Starts-->
                <!--Added for hiding the market value starts-->
                <%--<div class="row m-0">
                    <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Market Value</h5>
                </div>--%>

                <div runat="server" visible="false">
                    <div class="row">
                        <div class="col-sm-6 text-end">
                            <label>Market Value per Acre (Rs)<span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-4">
                            <asp:TextBox runat="server" ID="txtMarketValuePerAcre" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-6 text-end">
                            <label>Multiplication Factor for Market Value<span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-4">
                            <asp:DropDownList ID="ddlMultiplicationFactor" runat="server" CssClass="form-control">
                            </asp:DropDownList>

                        </div>
                    </div>

                    <div class="row">
                        <div class="col-sm-6 text-end">
                            <label>Additional compensation on the market value under section 30(3) (Rs.):</label>
                        </div>
                        <div class="col-sm-4">
                            <asp:TextBox runat="server" ID="txtAdditionalCompensation" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                        </div>
                    </div>


                    <div class="row mt-5">
                        <div class="col-sm-6 text-end">
                            <label>Particulars of abatement of Government Revenue, or of the capitalized value paid, the date from which the abatement takes effect:</label>
                        </div>
                        <div class="col-sm-4">
                            <asp:TextBox runat="server" ID="txtParticularOfAbatement" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                        </div>
                    </div>
                </div>
                <!--Added for hiding the market value starts-->
                

                <div class="row alert alert-primary mt-3" style="margin: 0px; padding: 5px;">
                    <div class="col-sm-6">
                        <label>Apportionment of the amount of compensation<span style="color: red">*</span>:</label>
                    </div>
                    <%--<div class="col-sm-4">
                        <asp:TextBox runat="server" ID="txtApportionmentCmpstn" CssClass="form-control"></asp:TextBox>
                    </div>--%>
                </div>
                <div class="row" style="margin-top: 10px">
                    <div class="col-sm-12">
                        <asp:TextBox ID="txtApportionmentCmpstn" runat="server" CssClass="form-control txtpros"
                            AutoComplete="off" TextMode="MultiLine"></asp:TextBox>
                    </div>
                </div>
                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                    <div class="col-sm-6">
                        <label id="lblReferredto" runat="server">Referred to LARR Authority under Section 64 of LARR Act </label><span style="color: red">*</span>:
                    </div>
                    <div class="col-sm-3">
                        <asp:RadioButtonList ID="rbtnRefferedToLarr" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>
                <div class="row" style="margin-top: 10px"></div>
                <!--Section Reffered to Larr authority Starts-->
                <%--<div class="row" style="margin-top: 10px">
                    <asp:TextBox ID="txtReferredToLarr" runat="server" CssClass="form-control txtpros"
                        AutoComplete="off" TextMode="MultiLine" Style="display: none;"></asp:TextBox>

                </div>--%>

                <!--Section Reffered to Larr authority Ends-->

                <!--Section Payment Of Compensation Starts-->
                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                    <div class="col-sm-7">
                        <label id="lblpaymentcompensation" runat="server">Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act</label><span style="color: red">*</span> :
                    </div>
                    <div class="col-sm-3">
                        <asp:RadioButtonList ID="rbtnPaymentOfCmpstn" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                </div>
                <div style="margin-top: 10px">

                    <div id="divpayment" runat="server" style="display: none;">

                        <div class="row">
                            <div class="col-sm-12">
                                <asp:TextBox ID="txtPaymentOfCmpstn" runat="server" CssClass="form-control txtpros"
                                    AutoComplete="off" TextMode="MultiLine"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                <label id="lblnameaddress" runat="server">Name & Address of the LARR Authority</label><span style="color: red">*</span>:
                                <asp:TextBox runat="server" ID="txtNameAddressLARRAuthority" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Amount Deposited (Rs)<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtAmountDepositedRs" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Reference Of Deposit<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtReferenceOfDeposit" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                            </div>
                        </div>

                    </div>
                </div>

                <asp:Panel ID="pnl2013" runat="server">          
                    <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                    <div class="col-md-12">
                        <label style="float: left; margin-right: 20px;">
                            Land to Land under Schedule II of 2 of RFCT LARR Act <span style="color: red">*</span> :</label>
                        <%--<asp:CheckBox ID="chklandtoland" runat="server" />--%>
                        <asp:RadioButtonList ID="rbtnlstlandtoland" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>
                <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                    <ContentTemplate>
                        <div style="margin-top: 10px">

                            <div id="divlandtoland" runat="server" style="display: none;">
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
                                                <asp:DropDownList runat="server" ID="ddlDistrict_LandBeingAccUnderScheme2" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_LandBeingAccUnderScheme2_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>

                                            <div class="col-md-6">
                                                <label>Mandal </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:DropDownList runat="server" ID="ddlMandal_LandBeingAccUnderScheme2" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_LandBeingAccUnderScheme2_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Name of the Village </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:DropDownList runat="server" ID="ddlVillage_LandBeingAccUnderScheme2" CssClass="form-control"></asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Sy.No  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtSyNoacq2" runat="server" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Extent (Acrs)  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtExtentacq2" runat="server" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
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
                                                <asp:DropDownList ID="ddlDistrict_Land2LandUnderScheme2" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_Land2LandUnderScheme2_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>


                                            <div class="col-md-6">
                                                <label>Mandal </label>
                                            </div>
                                            <div class="col-md-6">
                                                <%-- <asp:TextBox ID="txtMandalprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                <asp:DropDownList ID="ddlMandal_Land2LandUnderScheme2" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_Land2LandUnderScheme2_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Name of the Village </label>
                                            </div>
                                            <div class="col-md-6">
                                                <%--<asp:TextBox ID="txtvillagenameprov2" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                <asp:DropDownList ID="ddlvillageName_Land2LandUnderScheme2" runat="server" CssClass="form-control">
                                                    <asp:ListItem>Select</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Sy.No  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtSyNoprov2" runat="server" CssClass="form-control" Autocomplete="off"></asp:TextBox>

                                            </div>
                                            <div class="col-md-6">
                                                <label>Extent (Acrs)  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtExtentprov2" runat="server" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                                                <%--<ajax:filteredtextboxextender id="FilteredTextBoxExtender12" runat="server" enabled="True"
                                                targetcontrolid="txtExtentprov2" validchars="0123456789.">
                                            </ajax:filteredtextboxextender>--%>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                                <div class="row text-center">
                                    <div class="col-md-12">
                                        <asp:LinkButton ID="lnkaddlandtoland" runat="server" Text="Add" CssClass="btn btn-primary" OnClientClick="return validatelandtoland();" OnClick="lnkaddlandtoland_Click"></asp:LinkButton>
                                    </div>
                                </div>
                                <br />
                                <div class="row">
                                    <asp:GridView ID="gvLandtoland" runat="server" AutoGenerateColumns="False"
                                        OnRowCreated="gvLandtoland_RowCreated" ShowHeaderWhenEmpty="true" EmptyDataRowStyle-CssClass="empty-row" EmptyDataText="No Records Found" CssClass="table table-bordered grdtable">

                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                                <ItemTemplate>
                                                    <%# Container.DataItemIndex+1 %>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:BoundField HeaderText="District" DataField="LBA_2_District_Name" />
                                            <asp:BoundField HeaderText="Mandal" DataField="LBA_2_Mandal_Name" />
                                            <asp:BoundField HeaderText="Village" DataField="LBA_2_Village_Name" />
                                            <asp:BoundField HeaderText="Sy.No" DataField="LBA_2_SyNo" />
                                            <asp:BoundField HeaderText="Extent (Acrs)" DataField="LBA_2_Extent" />


                                            <asp:BoundField HeaderText="District" DataField="LLP_2_District_Name" />
                                            <asp:BoundField HeaderText="Mandal" DataField="LLP_2_Mandal_Name" />
                                            <asp:BoundField HeaderText="Village" DataField="LLP_2_Village_Name" />
                                            <asp:BoundField HeaderText="Sy.No" DataField="LLP_2_SyNo" />
                                            <asp:BoundField HeaderText="Extent (Acrs)" DataField="LLP_2_Extent" />
                                            <asp:TemplateField>

                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnklandtolandRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="lnklandtolandRemove_Click" class="btn btn-danger"
                                                        Text="Delete"></asp:LinkButton>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>





                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>

                <!--Section Land2Land Under Scheme 2 Ends-->

                <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                    <div class="col-md-12">
                        <label style="float: left; margin-right: 20px;">Offer for Developed Land under Schedule II of 3 of RFCT LARR Act acquired for urbanization <span style="color: red">*</span> :</label>
                        <%--<asp:CheckBox ID="chkdevloped" runat="server" />--%>

                        <asp:RadioButtonList ID="rbtnlstdevloped" runat="server" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>


                    </div>
                </div>
                <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                    <ContentTemplate>
                        <div style="margin-top: 10px">
                            <div id="divdeveloped" runat="server" style="display: none;">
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
                                                <asp:DropDownList runat="server" CssClass="form-control" ID="ddlDistrictLandBeignAccr" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrictLandBeignAccr_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>

                                            <div class="col-md-6">
                                                <label>Mandal </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:DropDownList runat="server" CssClass="form-control" ID="ddlMandalLandBeingAccr" AutoPostBack="true" OnSelectedIndexChanged="ddlMandalLandBeingAccr_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Name of the Village </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:DropDownList runat="server" ID="ddlVillageLandBeingAccr" CssClass="form-control"></asp:DropDownList>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Sy.No  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtSyNoacq3" runat="server" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Extent (Acrs)  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtExtentacq3" runat="server" CssClass="form-control decimal" Autocomplete="off"></asp:TextBox>
                                            </div>



                                        </div>
                                    </div>


                                    <div class="col-md-6 landtoland">
                                        <div class="col-md-12">
                                            <h6 class="text-center">Details of Land to Land Provided</h6>
                                        </div>
                                        <div class="row">

                                            <div class="col-md-6">
                                                <label>District  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <%--<asp:TextBox ID="txtDistrictprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                <asp:DropDownList ID="ddlDistrict_Land2LandProv4" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_Land2LandProv4_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>


                                            <div class="col-md-6">
                                                <label>Mandal </label>
                                            </div>
                                            <div class="col-md-6">
                                                <%--<asp:TextBox ID="txtMandalprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                <asp:DropDownList ID="ddlMandal_Land2LandProv4" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_Land2LandProv4_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>

                                            <div class="col-md-6">
                                                <label>Name of the Village </label>
                                            </div>
                                            <div class="col-md-6">
                                                <%--<asp:TextBox ID="txtvillagenameprov3" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                                <asp:DropDownList ID="ddlvillageName_Land2LandProv4" runat="server" CssClass="form-control">
                                                    <asp:ListItem>Select</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>

                                            <div class="col-md-6">
                                                <label>Sy.No  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtSyNoprov3" runat="server" CssClass="form-control"></asp:TextBox>
                                                <%--    <asp:DropDownList ID="ddlSyNoprov3" runat="server" CssClass="form-control select2" Width="290">
                                                <asp:ListItem>Select</asp:ListItem>
                                            </asp:DropDownList>--%>
                                            </div>



                                            <div class="col-md-6">
                                                <label>Extent (Acrs)  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtExtentprov3" runat="server" CssClass="form-control decimal"></asp:TextBox>
                                                <%--<ajax:filteredtextboxextender id="FilteredTextBoxExtender1" runat="server" enabled="True"
                                                targetcontrolid="txtExtentprov3" validchars="0123456789.">
                                            </ajax:filteredtextboxextender>--%>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                                <div class="row text-center">
                                    <div class="col-md-12">
                                        <asp:LinkButton ID="lnkdevlandadd" runat="server" Text="Add" CssClass="btn btn-primary" OnClientClick="return validatedevelopland();" OnClick="lnkdevlandadd_Click"></asp:LinkButton>
                                    </div>
                                </div>
                                <br />
                                <div class="row">
                                    <asp:GridView ID="gvdevland" runat="server" AutoGenerateColumns="False"
                                        OnRowCreated="gvdevland_RowCreated" ShowHeaderWhenEmpty="true" EmptyDataRowStyle-CssClass="empty-row" CssClass="table table-bordered grdtable" EmptyDataText="No Records Found" OnPreRender="gvdevland_PreRender">

                                        <Columns>

                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                                <ItemTemplate>
                                                    <%# Container.DataItemIndex+1 %>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:BoundField HeaderText="District" DataField="LBA_3_District_Name" />
                                            <asp:BoundField HeaderText="Mandal" DataField="LBA_3_Mandal_Name" />
                                            <asp:BoundField HeaderText="Village" DataField="LBA_3_Village_Name" />
                                            <asp:BoundField HeaderText="Sy.No" DataField="LBA_3_SyNo" />
                                            <asp:BoundField HeaderText="Extent (Acrs)" DataField="LBA_3_Extent" />


                                            <asp:BoundField HeaderText="District" DataField="LLP_3_District_Name" />
                                            <asp:BoundField HeaderText="Mandal" DataField="LLP_3_Mandal_Name" />
                                            <asp:BoundField HeaderText="Village" DataField="LLP_3_Village_Name" />
                                            <asp:BoundField HeaderText="Sy.No" DataField="LLP_3_SyNo" />
                                            <asp:BoundField HeaderText="Extent (Acrs)" DataField="LLP_3_Extent" />
                                            <asp:TemplateField>

                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnklandprovidedremove" runat="server" OnClientClick="return confirm('Do you want to Delete this record?');" OnClick="lnklandprovidedremove_Click" class="btn btn-danger"
                                                        Text="Delete"></asp:LinkButton>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <%--<asp:PostBackTrigger ControlID="lnkdevlandadd" />--%>
                    </Triggers>
                </asp:UpdatePanel>
                <!--Date Of Procession & Under Section Starts-->
                    </asp:Panel>


                <!--Date Of Procession & Under Section Ends-->
                <asp:UpdatePanel ID="up4" runat="server">
                    <ContentTemplate>
                        <!--Section PDf Upload Starts-->
                        <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                            <div class="col-md-12">
                                <label style="float: left; margin-right: 20px;">Is Possession Taken <span style="color: red">*</span> :</label>
                                <%--<asp:CheckBox ID="chkdevloped" runat="server" />--%>

                                <asp:RadioButtonList ID="rdpossessiontaken" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                    <asp:ListItem Value="N">No</asp:ListItem>
                                </asp:RadioButtonList>


                            </div>
                        </div>

                        <div id="divpossession" runat="server" style="display: none">
                            <div class="row">
                                <div class="col-sm-6">
                                    <label>Date on which possession was taken :</label>
                                    <asp:TextBox runat="server" ID="txtDatePossessionTaken" CssClass="form-control dtp" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label>Possession taken by (Officer Name)<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtpossessionofficername" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-10">
                                    <label>If under Section 40(1), the number and date of the order of Government or the District Collector, as the case may be, giving authority to do so<span style="color: red">*</span>:</label>
                                    <asp:TextBox runat="server" ID="txtDateAuthorityToDoSo" CssClass="form-control" Autocomplete="off"></asp:TextBox>
                                </div>
                                <div class="col-sm-6">
                                    <label>Possession Copy (.pdf only)<span style="color: red">*</span>:</label>
                                    <asp:HiddenField ID="hndpossessiondocpath" runat="server" />
                                    <asp:FileUpload runat="server" ID="flpossessiondoc" CssClass="form-control" />
                                    <asp:HyperLink ID="hlpossessioncopypath" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                                <div class="col-sm-6">
                                    <label>Panchanama Copy (.pdf only)<span style="color: red">*</span>:</label>
                                    <asp:HiddenField ID="hdnpanchanampath" runat="server" />
                                    <asp:FileUpload runat="server" ID="flpanchanamacopy" CssClass="form-control" />
                                    <asp:HyperLink ID="hlpanchnama" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                                </div>
                            </div>

                        </div>
                        <div class="col-sm-6">
                            <label>Proceedings Copy (.pdf only)<span style="color: red">*</span>:</label>
                            <asp:HiddenField ID="hdnpath" runat="server" />
                            <asp:FileUpload runat="server" ID="flProceedingsCopy" CssClass="form-control" />
                            <asp:HyperLink ID="h1Proceedingscopy" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>

                        </div>

                        <div class="row text-center">
                            <div class="col-md-12">
                                <asp:LinkButton ID="lnksave" runat="server" Text="Save" CssClass="btn btn-primary" OnClientClick="return validatesave()" OnClick="lnksave_Click"></asp:LinkButton>
                                <input id="btnsubmit" type="button" class="btn btn-success" value="Submit" onclick="return Validationsubmit();" />
                                <asp:LinkButton ID="lnksubmit" runat="server" Text="Submit" CssClass="btn btn-success" Style="display: none" OnClick="lnksubmit_Click"></asp:LinkButton>
                                <asp:LinkButton ID="lnkcancel" runat="server" Text="Cancel" CssClass="btn btn-danger" OnClick="lnkcancel_Click"></asp:LinkButton>

                            </div>
                        </div>
                        <!--Section PDf Upload Ends-->
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="lnksave" />
                        <asp:PostBackTrigger ControlID="lnksubmit" />
                        <asp:PostBackTrigger ControlID="lnkcancel" />
                    </Triggers>
                </asp:UpdatePanel>

                <%--  </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="lnkadd" />
                     <asp:PostBackTrigger ControlID="ddlDistrict" />
                          <asp:PostBackTrigger ControlID="ddlMandal" />
                          <asp:PostBackTrigger ControlID="ddlDistrict_LandBeingAccUnderScheme2" />
                          <asp:PostBackTrigger ControlID="ddlMandal_LandBeingAccUnderScheme2" />
                          <asp:PostBackTrigger ControlID="ddlDistrict_Land2LandUnderScheme2" />
                          <asp:PostBackTrigger ControlID="ddlMandal_Land2LandUnderScheme2" />
                         <asp:PostBackTrigger ControlID="ddlDistrictLandBeignAccr" />
                          <asp:PostBackTrigger ControlID="ddlMandalLandBeingAccr" />
                          <asp:PostBackTrigger ControlID="ddlDistrict_Land2LandProv4" />
                          <asp:PostBackTrigger ControlID="ddlMandal_Land2LandProv4" />
                        <asp:PostBackTrigger ControlID="lnkaddlandtoland" />
                    </Triggers>
                </asp:UpdatePanel>--%>
            </div>
        </div>



    </section>
    <script>
        $(document).ready(function () {


        });
        // fires on full load
        Sys.Application.add_load(function () {
            InitMyFunctions();  // your function
            initDT();
        });

        // fires after UpdatePanel async postback
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function () {
            InitMyFunctions();
            BindDT();// re-bind events
            //$('.tbldatatablenew').dataTable({
            //    "oLanguage": {
            //        "sEmptyTable": "No Records Found"
            //    },
            //    bPaginate: true,

            //});
            //validatelandtoland();
            //validatedevelopland();
        });
        function initDT() {
            var tbl = $('.tbldatatablenew');

            if ($.fn.DataTable.isDataTable(tbl)) {
                tbl.DataTable().destroy();
            }

            tbl.DataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                responsive: true
            });
        }
        function BindDT() {
            if ($('.tbldatatablenew').hasClass('dataTable')) {
                $('.tbldatatablenew').DataTable().destroy();
            }

            $('.tbldatatablenew').dataTable({
                "oLanguage": { "sEmptyTable": "No Records Found" },
                bPaginate: true
            });
        }

        //Increased the decimals limit to five decimals (08-05-26)
        function InitMyFunctions() {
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
                        if ($this.val().substring($this.val().indexOf('.')).length > 6) {
                            $this.val($this.val().substring(0, $this.val().indexOf('.') + 6));
                        }
                    }, 1);
                }

                if ((text.indexOf('.') != -1) &&
                    (text.substring(text.indexOf('.')).length > 5) &&
                    (event.which != 0 && event.which != 8) &&
                    ($(this)[0].selectionStart >= text.length - 5)) {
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
                dateFormat: "dd-mm-yy",
                autoclose: true,
                yearRange: "-100:+0",
                //maxDate: new Date(currentYear, currentMonth, currentDate)

            });

            $('.rcdtp').datepicker({
                changeMonth: true,
                changeYear: true,
                endDate: "currentDate",
                maxDate: 0,
                dateFormat: "dd-mm-yy",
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
            });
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
            $("#ContentPlaceHolder1_rbtnRefferedToLarr").change(function () { //
              <%-- document.getElementById('<%= txtReferredToLarr.ClientID %>').value = "";
               
                --%>
                if ($('#ContentPlaceHolder1_rbtnRefferedToLarr input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_txtReferredToLarr").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_txtReferredToLarr").css("display", "none");
                }

            })
            $("#ContentPlaceHolder1_rdpossessiontaken").change(function () { //
              <%-- document.getElementById('<%= txtReferredToLarr.ClientID %>').value = "";
               
                --%>
                if ($('#ContentPlaceHolder1_rdpossessiontaken input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_divpossession").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_divpossession").css("display", "none");
                }

            })

            $("#ContentPlaceHolder1_rbtnPaymentOfCmpstn").change(function () {
                document.getElementById('<%= txtPaymentOfCmpstn.ClientID %>').value = "";
                document.getElementById('<%= txtNameAddressLARRAuthority.ClientID %>').value = "";
                document.getElementById('<%= txtAmountDepositedRs.ClientID %>').value = "";
                document.getElementById('<%= txtReferenceOfDeposit.ClientID %>').value = "";
                if ($('#ContentPlaceHolder1_rbtnPaymentOfCmpstn input:checked').val() == "Y") {
                    //$("#ContentPlaceHolder1_txtpayment").css("display", "block");
                    $("#ContentPlaceHolder1_divpayment").css("display", "block"); //divpayment
                }
                else {
                    //$("#ContentPlaceHolder1_txtpayment").css("display", "none");


                    $("#ContentPlaceHolder1_divpayment").css("display", "none"); //divpayment
                }

            })

            $("#ContentPlaceHolder1_rbtnlstlandtoland").change(function () { //
                //if ($(this).is(":checked")) {
                debugger;


                if ($('#ContentPlaceHolder1_rbtnlstlandtoland input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_divlandtoland").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_divlandtoland").css("display", "none");
                }

            })

            $("#ContentPlaceHolder1_rbtnlstdevloped").change(function () { //

                if ($('#ContentPlaceHolder1_rbtnlstdevloped input:checked').val() == "Y") {
                    $("#ContentPlaceHolder1_divdeveloped").css("display", "block");
                }
                else {



                    $("#ContentPlaceHolder1_divdeveloped").css("display", "none");
                }

            })
            $("#ContentPlaceHolder1_ddlReqTakenWith").change(function () { //

                if ($(this).val() === "LA Act 1894") {
                    $("#ContentPlaceHolder1_pnl2013").css("display", "none");
                    $("#ContentPlaceHolder1_lblnameaddress").text("Name & Address of the Civil Court");
                    $("#ContentPlaceHolder1_lblReferredto").text("Referred to Civil Court under Section 18 of LA Act 1894");
                    $("#ContentPlaceHolder1_lblpaymentcompensation").text("Payment of Compensation/Deposit of same in Civil Court under Section 18 of LA Act 1894");
                }
                else {
                    $("#ContentPlaceHolder1_pnl2013").css("display", "block");
                    $("#ContentPlaceHolder1_lblnameaddress").text("Name & Address of the LARR Authority");
                    $("#ContentPlaceHolder1_lblReferredto").text("Referred to LARR Authority under Section 64 of LARR Act");
                    $("#ContentPlaceHolder1_lblpaymentcompensation").text("Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act");
                }
            })
        }
    </script>
    <script type="text/javascript">
        function validatelandtoland() {
            if (document.getElementById('<%= ddlDistrict_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Details of Land being Acquired District', 'error');
                return false;
            }

            if (document.getElementById('<%= ddlMandal_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Details of Land being Acquired Mandal', 'error');
                return false;
            }
            if (document.getElementById('<%= ddlVillage_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Details of Land being Acquired Village', 'error');
                return false;
            }
            if (document.getElementById('<%= txtSyNoacq2.ClientID %>').value == "" || document.getElementById('<%= txtSyNoacq2.ClientID %>').value == "00") {
                Message('Error', 'Please Enter Details of Land being Acquired Sy.No', 'error');
                return false;
            }
            if (document.getElementById('<%= txtExtentacq2.ClientID %>').value == "") {
                Message('Error', 'Please Enter Extent (Acrs)', 'error');
                return false;
            }
            //Land to Land
            if (document.getElementById('<%= ddlDistrict_Land2LandUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the District', 'error');
                return false;
            }

            if (document.getElementById('<%= ddlMandal_Land2LandUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Mandal', 'error');
                return false;
            }
            if (document.getElementById('<%= ddlvillageName_Land2LandUnderScheme2.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Village', 'error');
                return false;
            }
            if (document.getElementById('<%= txtSyNoprov2.ClientID %>').value == "" || document.getElementById('<%= txtSyNoprov2.ClientID %>').value == "00") {
                Message('Error', 'Please Select Sy.No', 'error');
                return false;
            }
            if (document.getElementById('<%= txtExtentprov2.ClientID %>').value == "") {
                Message('Error', 'Please Enter Extent (Acrs)', 'error');
                return false;
            }
        }
        function validatedevelopland() {
            if (document.getElementById('<%= ddlDistrictLandBeignAccr.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the District', 'error');
                return false;
            }

            if (document.getElementById('<%= ddlMandalLandBeingAccr.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Mandal', 'error');
                return false;
            }
            if (document.getElementById('<%= ddlVillageLandBeingAccr.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Village', 'error');
                return false;
            }
            if (document.getElementById('<%= txtSyNoacq3.ClientID %>').value == "" || document.getElementById('<%= txtSyNoacq3.ClientID %>').value == "00") {
                Message('Error', 'Please Enter Sy.No', 'error');
                return false;
            }
            if (document.getElementById('<%= txtExtentacq3.ClientID %>').value == "") {
                Message('Error', 'Please Enter Extent (Acrs)', 'error');
                return false;
            }
            //Land to Land
            if (document.getElementById('<%= ddlDistrict_Land2LandProv4.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the District', 'error');
                return false;
            }

            if (document.getElementById('<%= ddlMandal_Land2LandProv4.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Mandal', 'error');
                return false;
            }
            if (document.getElementById('<%= ddlvillageName_Land2LandProv4.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Village', 'error');
                return false;
            }
            if (document.getElementById('<%= txtSyNoprov3.ClientID %>').value == "" || document.getElementById('<%= txtSyNoprov3.ClientID %>').value == "00") {
                Message('Error', 'Please Select Sy.No', 'error');
                return false;
            }
            if (document.getElementById('<%= txtExtentprov3.ClientID %>').value == "") {
                Message('Error', 'Please Enter Extent (Acrs)', 'error');
                return false;
            }
        }
        function validatelanddetails() {
            var ddlDistrict = $('#<%= ddlDistrict.ClientID %>').val();
            if (ddlDistrict == "" || ddlDistrict == "00" || ddlDistrict == null || ddlDistrict == undefined) {
                Message('Error', 'Please Select District Name', 'error');
                return false;
            }
            var ddlMandal = $('#<%= ddlMandal.ClientID %>').val();
            if (ddlMandal == "" || ddlMandal == "00" || ddlMandal == null || ddlMandal == undefined) {
                Message('Error', 'Please Select Mandal Name', 'error');
                return false;
            }
            var ddlVillage = $('#<%= ddlVillage.ClientID %>').val();
            if (ddlVillage == "" || ddlVillage == "00" || ddlVillage == null || ddlVillage == undefined) {
                Message('Error', 'Please Select Village Name', 'error');
                return false;
            }
            var txtSurveyNoSubDivision = $('#<%= txtSurveyNoSubDivision.ClientID %>').val();
            if (txtSurveyNoSubDivision == "" || txtSurveyNoSubDivision == null || txtSurveyNoSubDivision == undefined) {
                Message('Error', 'Please Enter Survey Number & Sub-Division', 'error');
                return false;
            }
            var txtExtentInAcres = $('#<%= txtExtentInAcres.ClientID %>').val();
            if (txtExtentInAcres == "" || txtExtentInAcres == null || txtExtentInAcres == undefined) {
                Message('Error', 'Please Enter Extent In Acres', 'error');
                return false;
            }
            var txtClassification = $('#<%= txtClassification.ClientID %>').val();
            if (txtClassification == "" || txtClassification == null || txtClassification == undefined) {
                Message('Error', 'Please Enter Classification', 'error');
                return false;
            }

            var txtLandType = $('#<%= txtLandType.ClientID %>').val();
            if (txtLandType == "" || txtLandType == null || txtLandType == undefined) {
                Message('Error', 'Please Enter Land Type', 'error');
                return false;
            }
            var txtNameOfIntrstPerson = $('#<%= txtNameOfIntrstPerson.ClientID %>').val();
            if (txtNameOfIntrstPerson == "" || txtNameOfIntrstPerson == null || txtNameOfIntrstPerson == undefined) {
                Message('Error', 'Please Enter Name Of the Owner/Interested Person', 'error');
                return false;
            }
            <%--var txtNatureOfIntrest = $('#<%= txtNatureOfIntrest.ClientID %>').val();
            if (txtNatureOfIntrest == "" || txtNatureOfIntrest == null || txtNatureOfIntrest == undefined) {
                Message('Error', 'Please Enter Nature Of Intrest', 'error');
                return false;
            }
            var txtBankAccountNo = $('#<%= txtBankAccountNo.ClientID %>').val();
            if (txtBankAccountNo == "" || txtBankAccountNo == null || txtBankAccountNo == undefined) {
                Message('Error', 'Please Enter Bank Account Number', 'error');
                return false;
            }
            var ddlNameOfTheBank = $('#<%= ddlNameOfTheBank.ClientID %>').val();
            if (ddlNameOfTheBank == "" || ddlNameOfTheBank == "00" || ddlNameOfTheBank == null || ddlNameOfTheBank == undefined) {
                Message('Error', 'Please Select Name Of The Bank', 'error');
                return false;
            }
            var txtIFSCCode = $('#<%= txtIFSCCode.ClientID %>').val();
            if (txtIFSCCode == "" || txtIFSCCode == null || txtIFSCCode == undefined) {
                Message('Error', 'Please Enter IFSC Code', 'error');
                return false;
            }
            var txtBranch = $('#<%= txtBranch.ClientID %>').val();
            if (txtBranch == "" || txtBranch == null || txtBranch == undefined) {
                Message('Error', 'Please Enter Branch', 'error');
                return false;
            }
            var txtAmountfrTreesImmThings = $('#<%= txtAmountfrTreesImmThings.ClientID %>').val();
            if (txtAmountfrTreesImmThings == "" || txtAmountfrTreesImmThings == null || txtAmountfrTreesImmThings == undefined) {
                Message('Error', 'Please Enter Amount allowed for trees, houses or any other immovable things (Rs.)', 'error');
                return false;
            }
            var txtAmountForCrops = $('#<%= txtAmountForCrops.ClientID %>').val();
            if (txtAmountForCrops == "" || txtAmountForCrops == null || txtAmountForCrops == undefined) {
                Message('Error', 'Please Enter Amount Allowed For Crops', 'error');
                return false;
            }--%>
            var txtBasicValue = $('#<%= txtBasicValue.ClientID %>').val();
            if (txtBasicValue == "" || txtBasicValue == null || txtBasicValue == undefined) {
                Message('Error', 'Please Enter Basic Value', 'error');
                return false;
            }
            var txtFinalAwardAmount = $('#<%= txtFinalAwardAmount.ClientID %>').val();
            if (txtFinalAwardAmount == "" || txtFinalAwardAmount == null || txtFinalAwardAmount == undefined) {
                Message('Error', 'Please Enter Final Award Amount', 'error');
                return false;
            }
        }

        function validatesave() {
            var ddlProjectName = $('#<%= txtProjectName.ClientID %>').val();
            if (ddlProjectName == "" || ddlProjectName == "00" || ddlProjectName == null || ddlProjectName == undefined) {
                Message('Error', 'Please Enter Name Of The Project', 'error');
                return false;
            }

            var txtNameOfTheLao = $('#<%= txtNameOfTheLao.ClientID %>').val();
            if (txtNameOfTheLao == "" || txtNameOfTheLao == null || txtNameOfTheLao == undefined) {
                Message('Error', 'Please Enter Name Of the LAO', 'error');
                return false;
            }
            var txtAwardNo = $('#<%= txtAwardNo.ClientID %>').val();
            if (txtAwardNo == "" || txtAwardNo == null || txtAwardNo == undefined) {
                Message('Error', 'Please Enter Award Number', 'error');
                return false;
            }
            var txtDateOfIssue = $('#<%= txtDateOfIssue.ClientID %>').val();
            if (txtDateOfIssue == "" || txtDateOfIssue == null || txtDateOfIssue == undefined) {
                Message('Error', 'Please Enter Award Date', 'error');
                return false;
            }
            var ddlReqTakenWith = $('#<%= ddlReqTakenWith.ClientID %>').val();
            if (ddlReqTakenWith == "" || ddlReqTakenWith == "00" || ddlReqTakenWith == null || ddlReqTakenWith == undefined) {
                Message('Error', 'Please Select Requisition taken in accordance with', 'error');
                return false;
            }
           <%-- var txtPnNo = $('#<%= txtPnNo.ClientID %>').val();
            if (txtPnNo == "" || txtPnNo == null || txtPnNo == undefined) {
                Message('Error', 'Please Enter PN Number', 'error');
                return false;
            }--%>
            <%--var value = $("input[id*='rbtnRefferedToLarr']:checked").val();
            if (value === "Y") {
                var txtReferredToLarr = $('#<%= txtReferredToLarr.ClientID %>').val();
                if (txtReferredToLarr == "" || txtReferredToLarr == null || txtReferredToLarr == undefined) {
                    Message('Error', 'Please Enter Referred to LARR Authority under Section 64 of LARR Act', 'error');
                    return false;
                }
            }--%>

            var rbtnPaymentOfCmpstn = $("input[id*='rbtnPaymentOfCmpstn']:checked").val();
            if (rbtnPaymentOfCmpstn === "Y") {
                var txtPaymentOfCmpstn = $('#<%= txtPaymentOfCmpstn.ClientID %>').val();
                if (txtPaymentOfCmpstn == "" || txtPaymentOfCmpstn == null || txtPaymentOfCmpstn == undefined) {
                    Message('Error', 'Please Enter Referred to LARR Authority under Section 64 of LARR Act', 'error');
                    return false;
                }
                var txtNameAddressLARRAuthority = $('#<%= txtNameAddressLARRAuthority.ClientID %>').val();
                if (txtNameAddressLARRAuthority == "" || txtNameAddressLARRAuthority == null || txtNameAddressLARRAuthority == undefined) {
                    Message('Error', 'Please Enter Name & Address of the LARR Authority', 'error');
                    return false;
                }
                var txtAmountDepositedRs = $('#<%= txtAmountDepositedRs.ClientID %>').val();
                if (txtAmountDepositedRs == "" || txtAmountDepositedRs == null || txtAmountDepositedRs == undefined) {
                    Message('Error', 'Please Enter Amount Deposited (Rs)', 'error');
                    return false;
                }
                var txtReferenceOfDeposit = $('#<%= txtReferenceOfDeposit.ClientID %>').val();
                if (txtReferenceOfDeposit == "" || txtReferenceOfDeposit == null || txtReferenceOfDeposit == undefined) {
                    Message('Error', 'Please Enter Reference Of Deposit', 'error');
                    return false;
                }
            }

            var rbtnlstlandtoland = $("input[id*='rbtnlstlandtoland']:checked").val();
            if (rbtnlstlandtoland == "Y") {
               <%-- var gvLandtoland = $('#<%= gvLandtoland.ClientID %>');
                if (gvLandtoland.length <= 0) {
                    Message('Error', 'Please Add At-least one Land Details', 'error');
                    return false;
                }--%>
                var gv = $('#<%= gvLandtoland.ClientID %>');

                var rowCount = gv.find("tbody tr").length;


                if (rowCount < 3) {
                    Message('Error', 'Please Add At-least one Land to Land under Schedule II of 2 of RFCT LARR Act details', 'error');
                    return false;
                }
               <%--   var ddlDistrict_LandBeingAccUnderScheme2 = $('#<%= ddlDistrict_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlDistrict_LandBeingAccUnderScheme2 == "" || ddlDistrict_LandBeingAccUnderScheme2 == null || ddlDistrict_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired District', 'error');
                      return false;
                  }
                  var ddlMandal_LandBeingAccUnderScheme2 = $('#<%= ddlMandal_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlMandal_LandBeingAccUnderScheme2 == "" || ddlMandal_LandBeingAccUnderScheme2 == null || ddlMandal_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired Mandal', 'error');
                      return false;
                  }
                  var ddlVillage_LandBeingAccUnderScheme2 = $('#<%= ddlVillage_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlVillage_LandBeingAccUnderScheme2 == "" || ddlVillage_LandBeingAccUnderScheme2 == null || ddlVillage_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired Village', 'error');
                      return false;
                  }
                  var txtSyNoacq2 = $('#<%= txtSyNoacq2.ClientID %>').val();
                  if (txtSyNoacq2 == "" || txtSyNoacq2 == null || txtSyNoacq2 == undefined) {
                      Message('Error', 'Please enter Details of Land being Acquired Survey No', 'error');
                      return false;
                  }
                  var txtExtentacq2 = $('#<%= txtExtentacq2.ClientID %>').val();
                  if (txtExtentacq2 == "" || txtExtentacq2 == null || txtExtentacq2 == undefined) {
                      Message('Error', 'Please enter Details of Land being Acquired Extent in Acres', 'error');
                      return false;
                  }

                  var ddlDistrict_Land2LandUnderScheme2 = $('#<%= ddlDistrict_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlDistrict_Land2LandUnderScheme2 == "" || ddlDistrict_Land2LandUnderScheme2 == null || ddlDistrict_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided District', 'error');
                      return false;
                  }
                  var ddlMandal_Land2LandUnderScheme2 = $('#<%= ddlMandal_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlMandal_Land2LandUnderScheme2 == "" || ddlMandal_Land2LandUnderScheme2 == null || ddlMandal_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided Mandal', 'error');
                      return false;
                  }
                  var ddlvillageName_Land2LandUnderScheme2 = $('#<%= ddlvillageName_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlvillageName_Land2LandUnderScheme2 == "" || ddlvillageName_Land2LandUnderScheme2 == null || ddlvillageName_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided Village', 'error');
                      return false;
                  }
                  var txtSyNoprov2 = $('#<%= txtSyNoprov2.ClientID %>').val();
                  if (txtSyNoprov2 == "" || txtSyNoprov2 == null || txtSyNoprov2 == undefined) {
                      Message('Error', 'Please enter Details of Land to Land Provided Survey No', 'error');
                      return false;
                  }
                  var txtExtentprov2 = $('#<%= txtExtentprov2.ClientID %>').val();
                  if (txtExtentprov2 == "" || txtExtentprov2 == null || txtExtentprov2 == undefined) {
                      Message('Error', 'Please enter Details of Land to Land Provided Extent in Acres', 'error');
                      return false;
                  }--%>
            }
            var rbtnlstdevloped = $("input[id*='rbtnlstdevloped']:checked").val();
            if (rbtnlstdevloped == "Y") {
                var gv = $('#<%= gvdevland.ClientID %>');

                var rowCount = gv.find("tbody tr").length;

                if (rowCount < 3) {
                    Message('Error', 'Please Add At-least one Offer for Developed Land under Schedule II of 3 of RFCT LARR Act acquired for urbanization details', 'error');
                    return false;
                }
              <%--  var gvdevland = $('#<%= gvdevland.ClientID %>');
                if (gvdevland.length <= 0) {
                    Message('Error', 'Please Add At-least one Land Details', 'error');
                    return false;
                }--%>
               <%--   var ddlDistrict_LandBeingAccUnderScheme2 = $('#<%= ddlDistrict_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlDistrict_LandBeingAccUnderScheme2 == "" || ddlDistrict_LandBeingAccUnderScheme2 == null || ddlDistrict_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired District', 'error');
                      return false;
                  }
                  var ddlMandal_LandBeingAccUnderScheme2 = $('#<%= ddlMandal_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlMandal_LandBeingAccUnderScheme2 == "" || ddlMandal_LandBeingAccUnderScheme2 == null || ddlMandal_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired Mandal', 'error');
                      return false;
                  }
                  var ddlVillage_LandBeingAccUnderScheme2 = $('#<%= ddlVillage_LandBeingAccUnderScheme2.ClientID %>').val();
                  if (ddlVillage_LandBeingAccUnderScheme2 == "" || ddlVillage_LandBeingAccUnderScheme2 == null || ddlVillage_LandBeingAccUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land being Acquired Village', 'error');
                      return false;
                  }
                  var txtSyNoacq2 = $('#<%= txtSyNoacq2.ClientID %>').val();
                  if (txtSyNoacq2 == "" || txtSyNoacq2 == null || txtSyNoacq2 == undefined) {
                      Message('Error', 'Please enter Details of Land being Acquired Survey No', 'error');
                      return false;
                  }
                  var txtExtentacq2 = $('#<%= txtExtentacq2.ClientID %>').val();
                  if (txtExtentacq2 == "" || txtExtentacq2 == null || txtExtentacq2 == undefined) {
                      Message('Error', 'Please enter Details of Land being Acquired Extent in Acres', 'error');
                      return false;
                  }

                  var ddlDistrict_Land2LandUnderScheme2 = $('#<%= ddlDistrict_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlDistrict_Land2LandUnderScheme2 == "" || ddlDistrict_Land2LandUnderScheme2 == null || ddlDistrict_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided District', 'error');
                      return false;
                  }
                  var ddlMandal_Land2LandUnderScheme2 = $('#<%= ddlMandal_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlMandal_Land2LandUnderScheme2 == "" || ddlMandal_Land2LandUnderScheme2 == null || ddlMandal_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided Mandal', 'error');
                      return false;
                  }
                  var ddlvillageName_Land2LandUnderScheme2 = $('#<%= ddlvillageName_Land2LandUnderScheme2.ClientID %>').val();
                  if (ddlvillageName_Land2LandUnderScheme2 == "" || ddlvillageName_Land2LandUnderScheme2 == null || ddlvillageName_Land2LandUnderScheme2 == undefined) {
                      Message('Error', 'Please select Details of Land to Land Provided Village', 'error');
                      return false;
                  }
                  var txtSyNoprov2 = $('#<%= txtSyNoprov2.ClientID %>').val();
                  if (txtSyNoprov2 == "" || txtSyNoprov2 == null || txtSyNoprov2 == undefined) {
                      Message('Error', 'Please enter Details of Land to Land Provided Survey No', 'error');
                      return false;
                  }
                  var txtExtentprov2 = $('#<%= txtExtentprov2.ClientID %>').val();
                  if (txtExtentprov2 == "" || txtExtentprov2 == null || txtExtentprov2 == undefined) {
                      Message('Error', 'Please enter Details of Land to Land Provided Extent in Acres', 'error');
                      return false;
                  }--%>
            }
        }

        function Validationsubmit() {

            var ddlProjectName = $('#<%= txtProjectName.ClientID %>').val();
            if (ddlProjectName == "" || ddlProjectName == "00" || ddlProjectName == null || ddlProjectName == undefined) {
                Message('Error', 'Please Select Name Of The Project', 'error');
                return false;
            }

            var txtNameOfTheLao = $('#<%= txtNameOfTheLao.ClientID %>').val();
            if (txtNameOfTheLao == "" || txtNameOfTheLao == null || txtNameOfTheLao == undefined) {
                Message('Error', 'Please Enter Name Of the LAO', 'error');
                return false;
            }
            var txtAwardNo = $('#<%= txtAwardNo.ClientID %>').val();
            if (txtAwardNo == "" || txtAwardNo == null || txtAwardNo == undefined) {
                Message('Error', 'Please Enter Award Number', 'error');
                return false;
            }
            var txtDateOfIssue = $('#<%= txtDateOfIssue.ClientID %>').val();
            if (txtDateOfIssue == "" || txtDateOfIssue == null || txtDateOfIssue == undefined) {
                Message('Error', 'Please Enter Award Date', 'error');
                return false;
            }
            var ddlReqTakenWith = $('#<%= ddlReqTakenWith.ClientID %>').val();
            if (ddlReqTakenWith == "" || ddlReqTakenWith == "00" || ddlReqTakenWith == null || ddlReqTakenWith == undefined) {
                Message('Error', 'Please Select Requisition taken in accordance with', 'error');
                return false;
            }
            var txtPnNo = $('#<%= txtPnNo.ClientID %>').val();
            if (txtPnNo == "" || txtPnNo == null || txtPnNo == undefined) {
                Message('Error', 'Please Enter PN Number', 'error');
                return false;
            }
            var txtPnIssuedDate = $('#<%= txtPnIssuedDate.ClientID %>').val();
            if (txtPnIssuedDate == "" || txtPnIssuedDate == null || txtPnIssuedDate == undefined) {
                Message('Error', 'Please Enter PN Date', 'error');
                return false;
            }
            var txtPNPublicationGazetteNo = $('#<%= txtPNPublicationGazetteNo.ClientID %>').val();
            if (txtPNPublicationGazetteNo == "" || txtPNPublicationGazetteNo == null || txtPNPublicationGazetteNo == undefined) {
                Message('Error', 'Please Enter PN Publication Gazette No.', 'error');
                return false;
            }
            var txtPNPublicationDate = $('#<%= txtPNPublicationDate.ClientID %>').val();
            if (txtPNPublicationDate == "" || txtPNPublicationDate == null || txtPNPublicationDate == undefined) {
                Message('Error', 'Please Select Publication Gazette Date', 'error');
                return false;
            }
         <%--   var txtLocalityOfPublication = $('#<%= txtLocalityOfPublication.ClientID %>').val();
            if (txtLocalityOfPublication == "" || txtLocalityOfPublication == null || txtLocalityOfPublication == undefined) {
                Message('Error', 'Please Enter Locality Of Publication', 'error');
                return false;
            }
            var txtPublicationNo = $('#<%= txtPublicationNo.ClientID %>').val();
            if (txtPublicationNo == "" || txtPublicationNo == null || txtPublicationNo == undefined) {
                Message('Error', 'Please Enter Publication Number', 'error');
                return false;
            }--%>
            var txtLocalityPublicationDate = $('#<%= txtLocalityPublicationDate.ClientID %>').val();
            if (txtLocalityPublicationDate == "" || txtLocalityPublicationDate == null || txtLocalityPublicationDate == undefined) {
                Message('Error', 'Please Enter Locality Publication Date', 'error');
                return false;
            }
            var txtPNPublicationNewsPaper = $('#<%= txtPNPublicationNewsPaper.ClientID %>').val();
            if (txtPNPublicationNewsPaper == "" || txtPNPublicationNewsPaper == null || txtPNPublicationNewsPaper == undefined) {
                Message('Error', 'Please Enter PN Publication News Paper-1', 'error');
                return false;
            }
            var txtdateofpublicationn1 = $('#<%= txtdateofpublicationn1.ClientID %>').val();
            if (txtdateofpublicationn1 == "" || txtdateofpublicationn1 == null || txtdateofpublicationn1 == undefined) {
                Message('Error', 'Please Select PN Date of Publication for News Paper-1', 'error');
                return false;
            }
            var txtPNPublicationNewsPaper2 = $('#<%= txtPNPublicationNewsPaper2.ClientID %>').val();
            if (txtPNPublicationNewsPaper2 == "" || txtPNPublicationNewsPaper2 == null || txtPNPublicationNewsPaper2 == undefined) {
                Message('Error', 'Please Enter PN Publication News Paper-2', 'error');
                return false;
            }
            var txtdateofpublicationn2 = $('#<%= txtdateofpublicationn2.ClientID %>').val();
            if (txtdateofpublicationn2 == "" || txtdateofpublicationn2 == null || txtdateofpublicationn2 == undefined) {
                Message('Error', 'Please Select PN Date of Publication for News Paper-2', 'error');
                return false;
            }
            var txtDDNo = $('#<%= txtDDNo.ClientID %>').val();
            if (txtDDNo == "" || txtDDNo == null || txtDDNo == undefined) {
                Message('Error', 'Please Enter Declaration Number', 'error');
                return false;
            }
            var txtDDIssuedDate = $('#<%= txtDDIssuedDate.ClientID %>').val();
            if (txtDDIssuedDate == "" || txtDDIssuedDate == null || txtDDIssuedDate == undefined) {
                Message('Error', 'Please Enter Declaration Date', 'error');
                return false;
            }
            var txtDDPublicationGzteNumber = $('#<%= txtDDPublicationGzteNumber.ClientID %>').val();
            if (txtDDPublicationGzteNumber == "" || txtDDPublicationGzteNumber == null || txtDDPublicationGzteNumber == undefined) {
                Message('Error', 'Please Enter Declaration Publication Gazette Number', 'error');
                return false;
            }
            var txtDDPublicationDate = $('#<%= txtDDPublicationDate.ClientID %>').val();
            if (txtDDPublicationDate == "" || txtDDPublicationDate == null || txtDDPublicationDate == undefined) {
                Message('Error', 'Please Enter Publication Gazette Date', 'error');
                return false;
            }
      <%--      var txtDDLocalityOfPublication = $('#<%= txtDDLocalityOfPublication.ClientID %>').val();
            if (txtDDLocalityOfPublication == "" || txtDDLocalityOfPublication == null || txtDDLocalityOfPublication == undefined) {
                Message('Error', 'Please Enter Declaration Locality Of Publication', 'error');
                return false;
            }
            var txtDDPublicationNo = $('#<%= txtDDPublicationNo.ClientID %>').val();
            if (txtDDPublicationNo == "" || txtDDPublicationNo == null || txtDDPublicationNo == undefined) {
                Message('Error', 'Please Enter Declaration Publication Number', 'error');
                return false;
            }--%>
            var txtDDLocalityPublicationDate = $('#<%= txtDDLocalityPublicationDate.ClientID %>').val();
            if (txtDDLocalityPublicationDate == "" || txtDDLocalityPublicationDate == null || txtDDLocalityPublicationDate == undefined) {
                Message('Error', 'Please Enter Declaration Locality Publication Date', 'error');
                return false;
            }
            var txtDDPublicationNewsPaper = $('#<%= txtDDPublicationNewsPaper.ClientID %>').val();
            if (txtDDPublicationNewsPaper == "" || txtDDPublicationNewsPaper == null || txtDDPublicationNewsPaper == undefined) {
                Message('Error', 'Please Enter Declaration Publication Newspaper-1', 'error');
                return false;
            }
            var txtDDPublicationdateNewsPapern1 = $('#<%= txtDDPublicationdateNewsPapern1.ClientID %>').val();
            if (txtDDPublicationdateNewsPapern1 == "" || txtDDPublicationdateNewsPapern1 == null || txtDDPublicationdateNewsPapern1 == undefined) {
                Message('Error', 'Please Select Declaration Date of Publication for News Paper-1', 'error');
                return false;
            }
            var txtDDPublicationNewsPaper2 = $('#<%= txtDDPublicationNewsPaper2.ClientID %>').val();
            if (txtDDPublicationNewsPaper2 == "" || txtDDPublicationNewsPaper2 == null || txtDDPublicationNewsPaper2 == undefined) {
                Message('Error', 'Please Enter Declaration Publication Newspaper-2', 'error');
                return false;
            }
            var txtDDPublicationdateNewsPapern2 = $('#<%= txtDDPublicationdateNewsPapern2.ClientID %>').val();
            if (txtDDPublicationdateNewsPapern2 == "" || txtDDPublicationdateNewsPapern2 == null || txtDDPublicationdateNewsPapern2 == undefined) {
                Message('Error', 'Please Select Declaration Date of Publication for News Paper-2', 'error');
                return false;
            }
            var GrdAppro = $('#<%= GrdAppro.ClientID %>');
            if (GrdAppro.length <= 0) {
                Message('Error', 'Please Add At-least one Land Details', 'error');
                return false;
            }
              <%-- if ($('#<%= GrdAppro.ClientID %>').length <= 0) {
                   var ddlDistrict = $('#<%= ddlDistrict.ClientID %>').val();
                if (ddlDistrict == "" || ddlDistrict == "00" || ddlDistrict == null || ddlDistrict == undefined) {
                    Message('Error', 'Please Select District Name', 'error');
                    return false;
                }
                var ddlMandal = $('#<%= ddlMandal.ClientID %>').val();
                if (ddlMandal == "" || ddlMandal == "00" || ddlMandal == null || ddlMandal == undefined) {
                    Message('Error', 'Please Select Mandal Name', 'error');
                    return false;
                }
                var ddlVillage = $('#<%= ddlVillage.ClientID %>').val();
                if (ddlVillage == "" || ddlVillage == "00" || ddlVillage == null || ddlVillage == undefined) {
                    Message('Error', 'Please Select Village Name', 'error');
                    return false;
                }
                var txtSurveyNoSubDivision = $('#<%= txtSurveyNoSubDivision.ClientID %>').val();
                if (txtSurveyNoSubDivision == "" || txtSurveyNoSubDivision == null || txtSurveyNoSubDivision == undefined) {
                    Message('Error', 'Please Enter Survey Number of Sub-Division', 'error');
                    return false;
                }
                var txtExtentInAcres = $('#<%= txtExtentInAcres.ClientID %>').val();
                if (txtExtentInAcres == "" || txtExtentInAcres == null || txtExtentInAcres == undefined) {
                    Message('Error', 'Please Enter Extent In Acres', 'error');
                    return false;
                }
                var txtClassification = $('#<%= txtClassification.ClientID %>').val();
                if (txtClassification == "" || txtClassification == null || txtClassification == undefined) {
                    Message('Error', 'Please Enter Classification', 'error');
                    return false;
                }

                var txtLandType = $('#<%= txtLandType.ClientID %>').val();
                if (txtLandType == "" || txtLandType == null || txtLandType == undefined) {
                    Message('Error', 'Please Enter Land Type', 'error');
                    return false;
                }
                var txtNameOfIntrstPerson = $('#<%= txtNameOfIntrstPerson.ClientID %>').val();
                if (txtNameOfIntrstPerson == "" || txtNameOfIntrstPerson == null || txtNameOfIntrstPerson == undefined) {
                    Message('Error', 'Please Enter Name Of Intrest Person', 'error');
                    return false;
                }
                var txtNatureOfIntrest = $('#<%= txtNatureOfIntrest.ClientID %>').val();
                if (txtNatureOfIntrest == "" || txtNatureOfIntrest == null || txtNatureOfIntrest == undefined) {
                    Message('Error', 'Please Enter Nature Of Intrest', 'error');
                    return false;
                }
                var txtBankAccountNo = $('#<%= txtBankAccountNo.ClientID %>').val();
                if (txtBankAccountNo == "" || txtBankAccountNo == null || txtBankAccountNo == undefined) {
                    Message('Error', 'Please Enter Bank Account Number', 'error');
                    return false;
                }
                var ddlNameOfTheBank = $('#<%= ddlNameOfTheBank.ClientID %>').val();
                if (ddlNameOfTheBank == "" || ddlNameOfTheBank == "00" || ddlNameOfTheBank == null || ddlNameOfTheBank == undefined) {
                    Message('Error', 'Please Select Name Of The Bank', 'error');
                    return false;
                }
                var txtIFSCCode = $('#<%= txtIFSCCode.ClientID %>').val();
                if (txtIFSCCode == "" || txtIFSCCode == null || txtIFSCCode == undefined) {
                    Message('Error', 'Please Enter IFSC Code', 'error');
                    return false;
                }
                var txtBranch = $('#<%= txtBranch.ClientID %>').val();
                if (txtBranch == "" || txtBranch == null || txtBranch == undefined) {
                    Message('Error', 'Please Enter Branch', 'error');
                    return false;
                }
                var txtAmountfrTreesImmThings = $('#<%= txtAmountfrTreesImmThings.ClientID %>').val();
                if (txtAmountfrTreesImmThings == "" || txtAmountfrTreesImmThings == null || txtAmountfrTreesImmThings == undefined) {
                    Message('Error', 'Please Enter Amount allowed for trees, houses or any other immovable things (Rs.)', 'error');
                    return false;
                }
                var txtAmountForCrops = $('#<%= txtAmountForCrops.ClientID %>').val();
                   if (txtAmountForCrops == "" || txtAmountForCrops == null || txtAmountForCrops == undefined) {
                       Message('Error', 'Please Enter Amount Allowed For Crops', 'error');
                       return false;
                   }
               }--%>


         <%--   var txtMarketValuePerAcre = $('#<%= txtMarketValuePerAcre.ClientID %>').val();
            if (txtMarketValuePerAcre == "" || txtMarketValuePerAcre == null || txtMarketValuePerAcre == undefined) {
                Message('Error', 'Please Enter Market Value per Acre(Rs)', 'error');
                return false;
            }
            var ddlMulFactorMarketValue = $('#<%= ddlMultiplicationFactor.ClientID %>').val();
            if (ddlMulFactorMarketValue == "" || ddlMulFactorMarketValue == "00" || ddlMulFactorMarketValue == null || ddlMulFactorMarketValue == undefined) {
                Message('Error', 'Please Select Multiplication Factor for Market Value', 'error');
                return false;
            }--%>
              <%--var txtAdditionalCompensation = $('#<%= txtAdditionalCompensation.ClientID %>').val();
              if (txtAdditionalCompensation == "" || txtAdditionalCompensation == null || txtAdditionalCompensation == undefined) {
                  Message('Error', 'Please Enter Additional Compensation on the market value under section 30(3) (Rs.)', 'error');
                  return false;
              }
              var txtDamages = $('#<%= txtDamages.ClientID %>').val();
              if (txtDamages == "" || txtDamages == null || txtDamages == undefined) {
                  Message('Error', 'Please Enter Damages under section 23 and 30 of Act 30 of 2013(Rs.)', 'error');
                  return false;
              }--%>
          <%--  var txtParticularOfAbatement = $('#<%= txtParticularOfAbatement.ClientID %>').val();
            if (txtParticularOfAbatement == "" || txtParticularOfAbatement == null || txtParticularOfAbatement == undefined) {
                Message('Error', 'Please Enter Particulars of abatement of Government Revenue, or of the capitalized value paid, the date from which the abatement takes effect', 'error');
                return false;
            }--%>
            var txtApportionmentCmpstn = $('#<%= txtApportionmentCmpstn.ClientID %>').val();
            if (txtApportionmentCmpstn == "" || txtApportionmentCmpstn == null || txtApportionmentCmpstn == undefined) {
                Message('Error', 'Please Enter Apportionment of the amount of compensation', 'error');
                return false;
            }
            if ($('#<%= rbtnRefferedToLarr.ClientID %>').find('input:checked').length == 0) {
                if (document.getElementById('<%= ddlReqTakenWith.ClientID %>').value === "LA Act 1894") {
                    Message('Error', 'Please Select  Referred to Civil Court under Section 18 of LA Act 1894', 'error');
                }
                else {
                    Message('Error', 'Please Select Referred to LARR Authority under Section 64 of LARR Act', 'error');
                   
                }
                return false;
            }
            <%--else if ($('#ContentPlaceHolder1_rbtnlstreferred').find('input:checked').length > 0 &&
                $('#<%=rbtnRefferedToLarr.ClientID%>').find('input:checked').val() == "Y") {
                if (document.getElementById('<%= txtReferredToLarr.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Referred to LARR Authority under Section 64 of LARR Act', 'error');
                    return false;
                }
            }--%>
            if ($('#ContentPlaceHolder1_rbtnPaymentOfCmpstn').find('input:checked').length == 0) {
                if (document.getElementById('<%= ddlReqTakenWith.ClientID %>').value === "LA Act 1894") {
                    Message('Error', 'Please Select Payment of Compensation/Deposit of same in Civil Court under Section 18 of LA Act 1894', 'error');
                }
                else {
                    Message('Error', 'Please Select Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                }
              
                //document.getElementById('<%= rbtnPaymentOfCmpstn.ClientID %>').focus();
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnPaymentOfCmpstn').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnPaymentOfCmpstn').find('input:checked').val() == "Y") {

                if (document.getElementById('<%= txtPaymentOfCmpstn.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
                    return false;
                }

                if (document.getElementById('<%= txtNameAddressLARRAuthority.ClientID %>').value == "") {
                    if (document.getElementById('<%= ddlReqTakenWith.ClientID %>').value === "LA Act 1894") {
                        Message('Error', 'Please Enter Name & Address of the Civil Court', 'error');
                    }
                    else {
                        Message('Error', 'Please Enter Name & Address of the LARR Authority', 'error');
                    }
                  
                    return false;
                }
                if (document.getElementById('<%= txtAmountDepositedRs.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Amount Deposited', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtReferenceOfDeposit.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Reference of Deposit', 'error');
                    return false;
                }
            }
            if (document.getElementById('<%= ddlReqTakenWith.ClientID %>').value !=="LA Act 1894") {
                //Land To Land Under Schedule 2
                if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length == 0) {
                    Message('Error', 'Please Select Land to Land under Schedule II of 2 of RFCT LARR Act', 'error');
                    return false;
                }
                else if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length > 0 &&
                    $('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').val() == "Y") {
                    var gv = $('#ContentPlaceHolder1_gvLandtoland');

                    var rowCount = gv.find("tr").filter(function () {
                        return $(this).find("td").length === 12;
                    }).length;

                    if (rowCount < 1) {
                        Message('Error', 'Please Add At-least one Land to Land under Schedule II of 2 of RFCT LARR Act details', 'error');
                        return false;
                    }
                 <%--   var gv = $('#<%= gvLandtoland.ClientID %>');

                var rowCount = gv.find("tbody tr").length;

                if (rowCount < 3) {
                    Message('Error', 'Please Add At-least one Land to Land under Schedule II of 2 of RFCT LARR Act details', 'error');
                    return false;
                }--%>
         <%--       if (document.getElementById('<%= ddlDistrict_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    return false;
                }

                if (document.getElementById('<%= ddlMandal_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    return false;
                }
                if (document.getElementById('<%= ddlVillage_LandBeingAccUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtSyNoacq2.ClientID %>').value == "" || document.getElementById('<%= txtSyNoacq2.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentacq2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }
                //Land to Land
                if (document.getElementById('<%= ddlDistrict_Land2LandUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    return false;
                }

                if (document.getElementById('<%= ddlMandal_Land2LandUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    return false;
                }
                if (document.getElementById('<%= ddlvillageName_Land2LandUnderScheme2.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtSyNoprov2.ClientID %>').value == "" || document.getElementById('<%= txtSyNoprov2.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }--%>
                }

                //Offer For Developed Land Starts
                if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length == 0) {
                    Message('Error', 'Please Select Offer for Developed Land under Schedule II of 3 of RFCT LARR Act acquired for urbanization', 'error');
                    return false;
                }
                else if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length > 0 &&
                    $('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').val() == "Y") {

                    var gv = $('#<%= gvdevland.ClientID %>');

                    var rowCount = gv.find("tr").filter(function () {
                        return $(this).find("td").length === 12;
                    }).length;
    

                if (rowCount < 1) {
                    Message('Error', 'Please Add At-least one Offer for Developed Land under Schedule II of 3 of RFCT LARR Act acquired for urbanization details', 'error');
                    return false;
                }


           <%--     if (document.getElementById('<%= ddlDistrictLandBeignAccr.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    return false;
                }

                if (document.getElementById('<%= ddlMandalLandBeingAccr.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    return false;
                }
                if (document.getElementById('<%= ddlVillageLandBeingAccr.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtSyNoacq3.ClientID %>').value == "" || document.getElementById('<%= txtSyNoacq3.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentacq3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }
                //Land to Land
                if (document.getElementById('<%= ddlDistrict_Land2LandProv4.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the District', 'error');
                    return false;
                }

                if (document.getElementById('<%= ddlMandal_Land2LandProv4.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Mandal', 'error');
                    return false;
                }
                if (document.getElementById('<%= ddlvillageName_Land2LandProv4.ClientID %>').value == "") {
                    Message('Error', 'Please Select Name of the Village', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtSyNoprov3.ClientID %>').value == "" || document.getElementById('<%= txtSyNoprov3.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }--%>
            }
            }
           
          
          
            //Offer For Developed Land Ends
            //---Last Three Section Starts--
           <%-- var txtDatePossessionTaken = $('#<%= txtDatePossessionTaken.ClientID %>').val();
            if (txtDatePossessionTaken == "" || txtDatePossessionTaken == null || txtDatePossessionTaken == undefined) {
                Message('Error', 'Please Enter Date on which possession was taken u/s 38(1) & 40(1) of Act of 30/2013', 'error');
                return false;
            }--%>
            if ($('#ContentPlaceHolder1_rdpossessiontaken').find('input:checked').length == 0) {
                Message('Error', 'Please Select Is Possession Taken', 'error');
                return false;
            }
            else if ($('#ContentPlaceHolder1_rdpossessiontaken').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rdpossessiontaken').find('input:checked').val() == "Y") {

                var txtpossessionofficername = $('#<%= txtpossessionofficername.ClientID %>').val();
                if (txtpossessionofficername == "" || txtpossessionofficername == null || txtpossessionofficername == undefined) {
                    Message('Error', 'Please Enter Possession taken by (Officer Name)', 'error');
                    return false;
                }

                var txtDateAuthorityToDoSo = $('#<%= txtDateAuthorityToDoSo.ClientID %>').val();
                if (txtDateAuthorityToDoSo == "" || txtDateAuthorityToDoSo == null || txtDateAuthorityToDoSo == undefined) {
                    Message('Error', 'Please Enter If under Section 40(1), the number and date of the order of Government or the District Collector, as the case may be, giving authority to do so', 'error');
                    return false;
                }
                if ($('#<%= hndpossessiondocpath.ClientID %>').val() == "" || $('#<%= hndpossessiondocpath.ClientID %>').val() == null || $('#<%= hndpossessiondocpath.ClientID %>').val() == undefined) {
                    var flpossessiondoc = document.getElementById('<%= flpossessiondoc.ClientID %>');
                    if (flpossessiondoc == "" || flpossessiondoc == null || flpossessiondoc == undefined || flpossessiondoc.files.length == 0) {
                        Message('Error', 'Please Upload Possession Copy File', 'error');
                        return false;
                    }
                    else if (flpossessiondoc != null && flpossessiondoc.files != null && flpossessiondoc.files.length > 0 && typeof (flpossessiondoc.files) != undefined) {
                        if (flpossessiondoc.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Possession Copy File in .pdf Format Only', 'error');
                            return false;
                        }
                    }
                }

                if ($('#<%= hdnpanchanampath.ClientID %>').val() == "" || $('#<%= hdnpanchanampath.ClientID %>').val() == null || $('#<%= hdnpanchanampath.ClientID %>').val() == undefined) {
                    var flpanchanamacopy = document.getElementById('<%= flpanchanamacopy.ClientID %>');
                    if (flpanchanamacopy == "" || flpanchanamacopy == null || flpanchanamacopy == undefined || flpanchanamacopy.files.length == 0) {
                        Message('Error', 'Please Upload Panchanama Copy File', 'error');
                        return false;
                    }
                    else if (flpanchanamacopy != null && flpanchanamacopy.files != null && flpanchanamacopy.files.length > 0 && typeof (flpanchanamacopy.files) != undefined) {
                        if (flpanchanamacopy.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Panchanama Copy File in .pdf Format Only', 'error');
                            return false;
                        }
                    }
                }

            }

            //---Last Three Section Ends--
            //File Upload
            if ($('#<%= hdnpath.ClientID %>').val() == "" || $('#<%= hdnpath.ClientID %>').val() == null || $('#<%= hdnpath.ClientID %>').val() == undefined) {
                var flProceedingsCopy = document.getElementById('<%= flProceedingsCopy.ClientID %>');
                if (flProceedingsCopy == "" || flProceedingsCopy == null || flProceedingsCopy == undefined || flProceedingsCopy.files.length == 0) {
                    Message('Error', 'Please Upload Proceedings Copy File', 'error');
                    return false;
                }
                else if (flProceedingsCopy != null && flProceedingsCopy.files != null && flProceedingsCopy.files.length > 0 && typeof (flProceedingsCopy.files) != undefined) {
                    if (flProceedingsCopy.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Proceedings Copy File in .pdf Format Only', 'error');
                        return false;
                    }
                }
            }

          

            Swal.fire({
                title: "Are you sure?",
                text: "Do you want to submit?",
                icon: "warning",
                showCancelButton: true,
                confirmButtonText: "Yes, Submit",
                cancelButtonText: "No"
            }).then((result) => {
                if (result.isConfirmed) {
                    __doPostBack('<%= lnksubmit.UniqueID %>', '');
                }
            });


            return true;
        }


        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }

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

    </script>
    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
</asp:Content>
