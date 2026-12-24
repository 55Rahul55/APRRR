<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataEntryAwarddemo.aspx.cs" Inherits="APRR.Views.BrownDataEntryAwarddemo" %>

<%--<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>--%>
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



        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }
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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--<ajax:ToolkitScriptManager ID="aj1" runat="server"></ajax:ToolkitScriptManager>--%>
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true" />
    <section class="contact-box">


        <asp:HiddenField ID="hdnDistrict" runat="server" />
        <asp:HiddenField ID="hdnmandal" runat="server" />
        <asp:HiddenField ID="hdnvillage" runat="server" />
        <div class="container">
            <div class="card-style1" style="padding: 3%;">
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
                        <!--Section Basic Details Starts-->
                        <div class="row mt-4">
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">--Select--</asp:ListItem>
                                    <asp:ListItem Value="1">Project One</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Award No. <span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtAwardNo" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Name of the LAO <span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtNameOfTheLao" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Date of Issue<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDateOfIssue" CssClass="form-control dtp"></asp:TextBox>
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
                                <asp:TextBox runat="server" ID="txtPnNo" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-sm-3">
                                <label>PN Issued Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtPnIssuedDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>PN Publication Gazette Number<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtPNPublicationGazetteNo" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>PN Publication Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtPNPublicationDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Locality of Publication<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtLocalityOfPublication" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Publication No<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtPublicationNo" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Locality Publication Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtLocalityPublicationDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>PN Publication News paper<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtPNPublicationNewsPaper" CssClass="form-control"></asp:TextBox>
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
                                <asp:TextBox runat="server" ID="txtDDNo" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Declaration Issued Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDIssuedDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Declaration Publication Gazette Number<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDPublicationGzteNumber" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-sm-3">
                                <label>Declaration Publication Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDPublicationDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Locality of Publication<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDLocalityOfPublication" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Publication No<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDPublicationNo" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Locality Publication Date<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDLocalityPublicationDate" CssClass="form-control dtp"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Declaration Publication News paper<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtDDPublicationNewsPaper" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row m-0">
                            <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Land Details</h5>
                        </div>

                        <!--Section Land Details Starts-->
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
                                <label>Survery No & Sub Division<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtSurveyNoSubDivision" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Entext (in Acres)<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtExtentInAcres" CssClass="form-control decimal"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Classification<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtClassification" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Land Type<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtLandType" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Name Of The Intrested Person<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtNameOfIntrstPerson" CssClass="form-control"></asp:TextBox>
                            </div>



                        </div>


                        <div class="row">
                            <div class="col-sm-3">
                                <label>Nature Of Intrest<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtNatureOfIntrest" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Bank Account No.<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtBankAccountNo" CssClass="form-control" onkeypress="javascript:return OnlyNumber(event)" MaxLength="15"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Name Of The Bank<span style="color: red">*</span>:</label>
                                <asp:DropDownList runat="server" ID="ddlNameOfTheBank" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>IFSC Code<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtIFSCCode" CssClass="form-control ifsc"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-3 mt-4">
                                <label>Branch<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtBranch" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>Amount allowed for trees, houses or any other immovable things (Rs.)<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtAmountfrTreesImmThings" CssClass="form-control decimal"></asp:TextBox>
                            </div>
                            <div class="col-sm-3 mt-4">
                                <label>Amount allowed for crops (Rs.)<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtAmountForCrops" CssClass="form-control decimal"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <label>&nbsp;&nbsp;</label>
                                <asp:LinkButton ID="lnkadd" runat="server" CssClass="btn btn-primary" OnClick="lnkadd_Click" Text="Add" Style="margin-top: 45px;"></asp:LinkButton>
                            </div>
                        </div>
                        <div class="row">

                            <div class="col-md-12">
                                <div class="forms1 btn-font outer-wrapper pnform table-responsive">
                                    <asp:GridView ID="GrdAppro" runat="server" CssClass="table table-bordered grdtable" Width="100%" EmptyDataText="No Records Found" AutoGenerateColumns="false" ShowHeaderWhenEmpty="true" OnPreRender="GrdAppro_PreRender">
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
                                            <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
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

                                                    <asp:Label ID="lblLand_Bank_Name" runat="server" Width="130px" Text='<%# Eval("Land_Bank") %>'></asp:Label>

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
                                              <asp:TemplateField HeaderText="Amount allowed for crops (Rs.)" ItemStyle-Width="500px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblBasic_Damage_under_sec_23_30" runat="server" Width="130px" Text='<%# Eval("Basic_Damage_under_sec_23_30") %>'></asp:Label>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            
                                            <asp:TemplateField>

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
                        <!--Section Land Details Ends-->
                        <div class="row m-0">
                            <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Market Value</h5>
                        </div>
                        <!--Section Market Value Starts-->
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>Market Value per Acre (Rs)<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtMarketValuePerAcre" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>Multiplication Factor for Market Value<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:DropDownList ID="ddlMulFactorMarketValue" runat="server">
                                    <asp:ListItem Value="00">--Select--</asp:ListItem>
                                    <asp:ListItem Value="1">Market Factor One</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                        <!--Section Market Value Ends-->
                        <%-- <div class="row m-0">
                            <h5 class="alert alert-info p-2 mx-auto " style="background: #245076; color: #fff">Basis Of Calculation</h5>
                        </div>--%>
                        <!--Section Basis Of Calculation Starts-->
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>Additional compensation on the market value under section 30(3) (Rs.)<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtAdditionalCompensation" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>Damages under section 23 and 30 of Act 30 of 2013 (Rs.)<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtDamages" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>

                        <div class="row mt-5">
                            <div class="col-sm-6 text-end">
                                <label>Particulars of abatement of Government Revenue, or of the capitalized value paid, the date from which the abatement takes effect<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtParticularOfAbatement" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>Apportionment of the amount of compensation<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtApportionmentCmpstn" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                            <div class="col-sm-6">
                                <label>Referred to LARR Authority under Section 64 of LARR Act<span style="color: red">*</span> :</label>
                            </div>
                            <div class="col-sm-3">
                                <asp:RadioButtonList ID="rbtnRefferedToLarr" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem Value="Y">Yes</asp:ListItem>
                                    <asp:ListItem Value="N">No</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>
                        <!--Section Reffered to Larr authority Starts-->
                        <div class="row" style="margin-top: 10px">
                            <asp:TextBox ID="txtReferredToLarr" runat="server" CssClass="form-control txtpros"
                                AutoComplete="off" TextMode="MultiLine" Style="display: none;"></asp:TextBox>

                        </div>

                        <!--Section Reffered to Larr authority Ends-->

                        <!--Section Payment Of Compensation Starts-->
                        <div class="row alert alert-primary" style="margin: 0px; padding: 5px;">
                            <div class="col-sm-7">
                                <label style="float: left; margin-right: 20px;">Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act<span style="color: red">*</span> :</label>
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
                                        <label>Name & Address of the LARR Authority<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtNameAddressLARRAuthority" CssClass="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Amount Deposited (Rs)<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtAmountDepositedRs" CssClass="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-3">
                                        <label>Referece Of Deposit<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtReferenceOfDeposit" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>

                            </div>
                        </div>
                        <!--Section Payment Of Compensation Ends-->
                        <!--Section Basis Of Calculation Ends-->

                        <!--Section Land2Land Under Scheme 2 Starts-->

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
                                                <asp:TextBox ID="txtSyNoacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                            </div>
                                            <div class="col-md-6">
                                                <label>Extent (Acrs)  </label>
                                            </div>
                                            <div class="col-md-6">
                                                <asp:TextBox ID="txtExtentacq2" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                            </div>



                                            <%--<div class="col-md-6">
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
                                        </div>--%>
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
                                                <%--<ajax:filteredtextboxextender id="FilteredTextBoxExtender12" runat="server" enabled="True"
                                                targetcontrolid="txtExtentprov2" validchars="0123456789.">
                                            </ajax:filteredtextboxextender>--%>
                                            </div>



                                            <%--<div class="col-md-6">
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
                                        </div>--%>
                                        </div>
                                    </div>
                                </div>

                            </div>





                        </div>
                        <br />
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

                        <div id="divdeveloped" runat="server" style="margin-top: 10px; display: none;">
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
                                            <asp:TextBox ID="txtSyNoacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                        </div>
                                        <div class="col-md-6">
                                            <label>Extent (Acrs)  </label>
                                        </div>
                                        <div class="col-md-6">
                                            <asp:TextBox ID="txtExtentacq3" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                                        </div>

                                        <%--<div class="col-md-6">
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
                                        </div>--%>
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
                                            <%--<ajax:filteredtextboxextender id="FilteredTextBoxExtender1" runat="server" enabled="True"
                                                targetcontrolid="txtExtentprov3" validchars="0123456789.">
                                            </ajax:filteredtextboxextender>--%>
                                        </div>

                                        <%--<div class="col-md-6">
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
                                        </div>--%>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <!--Date Of Procession & Under Section Starts-->
                        <div class="row mt-5">
                            <div class="col-sm-6 text-end">
                                <label>Date on which possession was taken u/s 38(1) & 40(1) of Act of 30/2013<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtDatePossessionTaken" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6 text-end">
                                <label>If under Section 40(1), the number and date of the order of Government or the District Collector, as the case may be, giving authority to do so<span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtDateAuthorityToDoSo" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <!--Date Of Procession & Under Section Ends-->

                        <!--Section PDf Upload Starts-->
                        <div class="row">
                            <div class="col-sm-4">
                                <label>Proceedings Copy (.pdf only)<span style="color: red">*</span>:</label>
                                <asp:FileUpload runat="server" ID="flProceedingsCopy" CssClass="form-control" />
                            </div>
                        </div>
                        <!--Section PDf Upload Ends-->
                        <!--Section Save/Submit Starts-->
                        <div class="justify-content-center text-center">
                            <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary me-2" Text="Save" />
                            <asp:Button runat="server" ID="btnSubmit" CssClass="btn btn-success" Text="Submit" OnClientClick="return Validations();" />
                        </div>
                        <!--Section Save/Submit Ends-->
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="lnkadd" />
                        <asp:PostBackTrigger ControlID="ddlDistrict" />
                        <asp:PostBackTrigger ControlID="ddlMandal" />
                        <asp:PostBackTrigger ControlID="btnSubmit" />
                    </Triggers>
                </asp:UpdatePanel>
            </div>
        </div>



    </section>
    <script type="text/javascript">
        function Validations() {

            var ddlProjectName = $('#<%= ddlProjectName.ClientID %>').val();
            if (ddlProjectName == "" || ddlProjectName == "00" || ddlProjectName == null || ddlProjectName == undefined) {
                Message('Error', 'Please Select Name Of The Project', 'error');
                return false;
            }
            var txtAwardNo = $('#<%= txtAwardNo.ClientID %>').val();
            if (txtAwardNo == "" || txtAwardNo == null || txtAwardNo == undefined) {
                Message('Error', 'Please Enter Award Number', 'error');
                return false;
            }
            var txtNameOfTheLao = $('#<%= txtNameOfTheLao.ClientID %>').val();
            if (txtNameOfTheLao == "" || txtNameOfTheLao == null || txtNameOfTheLao == undefined) {
                Message('Error', 'Please Enter Name Of the LAO', 'error');
                return false;
            }
            var txtDateOfIssue = $('#<%= txtDateOfIssue.ClientID %>').val();
            if (txtDateOfIssue == "" || txtDateOfIssue == null || txtDateOfIssue == undefined) {
                Message('Error', 'Please Enter Date Of Issue', 'error');
                return false;
            }
            var txtPnNo = $('#<%= txtPnNo.ClientID %>').val();
            if (txtPnNo == "" || txtPnNo == null || txtPnNo == undefined) {
                Message('Error', 'Please Enter PN Number', 'error');
                return false;
            }
            var txtPnIssuedDate = $('#<%= txtPnIssuedDate.ClientID %>').val();
            if (txtPnIssuedDate == "" || txtPnIssuedDate == null || txtPnIssuedDate == undefined) {
                Message('Error', 'Please Enter PN Issued Date', 'error');
                return false;
            }
            var txtPNPublicationGazetteNo = $('#<%= txtPNPublicationGazetteNo.ClientID %>').val();
            if (txtPNPublicationGazetteNo == "" || txtPNPublicationGazetteNo == null || txtPNPublicationGazetteNo == undefined) {
                Message('Error', 'Please Enter PN Publication Gazette No.', 'error');
                return false;
            }
            var txtPNPublicationDate = $('#<%= txtPNPublicationDate.ClientID %>').val();
            if (txtPNPublicationDate == "" || txtPNPublicationDate == null || txtPNPublicationDate == undefined) {
                Message('Error', 'Please Enter PN Publication Date', 'error');
                return false;
            }
            var txtLocalityOfPublication = $('#<%= txtLocalityOfPublication.ClientID %>').val();
            if (txtLocalityOfPublication == "" || txtLocalityOfPublication == null || txtLocalityOfPublication == undefined) {
                Message('Error', 'Please Enter Locality Of Publication', 'error');
                return false;
            }
            var txtPublicationNo = $('#<%= txtPublicationNo.ClientID %>').val();
            if (txtPublicationNo == "" || txtPublicationNo == null || txtPublicationNo == undefined) {
                Message('Error', 'Please Enter Publication Number', 'error');
                return false;
            }
            var txtLocalityPublicationDate = $('#<%= txtLocalityPublicationDate.ClientID %>').val();
            if (txtLocalityPublicationDate == "" || txtLocalityPublicationDate == null || txtLocalityPublicationDate == undefined) {
                Message('Error', 'Please Enter Locality Publication Date', 'error');
                return false;
            }
            var txtPNPublicationNewsPaper = $('#<%= txtPNPublicationNewsPaper.ClientID %>').val();
            if (txtPNPublicationNewsPaper == "" || txtPNPublicationNewsPaper == null || txtPNPublicationNewsPaper == undefined) {
                Message('Error', 'Please Enter PN Publication News Paper', 'error');
                return false;
            }
            var txtDDNo = $('#<%= txtDDNo.ClientID %>').val();
            if (txtDDNo == "" || txtDDNo == null || txtDDNo == undefined) {
                Message('Error', 'Please Enter Declaration Number', 'error');
                return false;
            }
            var txtDDIssuedDate = $('#<%= txtDDIssuedDate.ClientID %>').val();
            if (txtDDIssuedDate == "" || txtDDIssuedDate == null || txtDDIssuedDate == undefined) {
                Message('Error', 'Please Enter Declaration Issued Date', 'error');
                return false;
            }
            var txtDDPublicationGzteNumber = $('#<%= txtDDPublicationGzteNumber.ClientID %>').val();
            if (txtDDPublicationGzteNumber == "" || txtDDPublicationGzteNumber == null || txtDDPublicationGzteNumber == undefined) {
                Message('Error', 'Please Enter Declaration Publication Gazette Number', 'error');
                return false;
            }
            var txtDDPublicationDate = $('#<%= txtDDPublicationDate.ClientID %>').val();
            if (txtDDPublicationDate == "" || txtDDPublicationDate == null || txtDDPublicationDate == undefined) {
                Message('Error', 'Please Enter Declaration Publication Date', 'error');
                return false;
            }
            var txtDDLocalityOfPublication = $('#<%= txtDDLocalityOfPublication.ClientID %>').val();
            if (txtDDLocalityOfPublication == "" || txtDDLocalityOfPublication == null || txtDDLocalityOfPublication == undefined) {
                Message('Error', 'Please Enter Declaration Locality Of Publication', 'error');
                return false;
            }
            var txtDDPublicationNo = $('#<%= txtDDPublicationNo.ClientID %>').val();
            if (txtDDPublicationNo == "" || txtDDPublicationNo == null || txtDDPublicationNo == undefined) {
                Message('Error', 'Please Enter Declaration Publication Number', 'error');
                return false;
            }
            var txtDDLocalityPublicationDate = $('#<%= txtDDLocalityPublicationDate.ClientID %>').val();
            if (txtDDLocalityPublicationDate == "" || txtDDLocalityPublicationDate == null || txtDDLocalityPublicationDate == undefined) {
                Message('Error', 'Please Enter Declaration Locality Publication Date', 'error');
                return false;
            }
            var txtDDPublicationNewsPaper = $('#<%= txtDDPublicationNewsPaper.ClientID %>').val();
            if (txtDDPublicationNewsPaper == "" || txtDDPublicationNewsPaper == null || txtDDPublicationNewsPaper == undefined) {
                Message('Error', 'Please Enter Declaration Publication Newspaper', 'error');
                return false;
            }
            if ($('#<%= GrdAppro.ClientID %>').length <= 0) {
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
            }

            var GrdAppro = $('#<%= GrdAppro.ClientID %>');
            if (GrdAppro.length <= 0) {
                Message('Error', 'Please Add At-least one Land Details', 'error');
                return false;
            }
            var txtMarketValuePerAcre = $('#<%= txtMarketValuePerAcre.ClientID %>').val();
            if (txtMarketValuePerAcre == "" || txtMarketValuePerAcre == null || txtMarketValuePerAcre == undefined) {
                Message('Error', 'Please Enter Market Value per Acre(Rs)', 'error');
                return false;
            }
            var ddlMulFactorMarketValue = $('#<%= ddlMulFactorMarketValue.ClientID %>').val();
            if (ddlMulFactorMarketValue == "" || ddlMulFactorMarketValue == "00" || ddlMulFactorMarketValue == null || ddlMulFactorMarketValue == undefined) {
                Message('Error', 'Please Select Multiplication Factor for Market Value', 'error');
                return false;
            }
            var txtAdditionalCompensation = $('#<%= txtAdditionalCompensation.ClientID %>').val();
            if (txtAdditionalCompensation == "" || txtAdditionalCompensation == null || txtAdditionalCompensation == undefined) {
                Message('Error', 'Please Enter Additional Compensation on the market value under section 30(3) (Rs.)', 'error');
                return false;
            }
            var txtDamages = $('#<%= txtDamages.ClientID %>').val();
            if (txtDamages == "" || txtDamages == null || txtDamages == undefined) {
                Message('Error', 'Please Enter Damages under section 23 and 30 of Act 30 of 2013(Rs.)', 'error');
                return false;
            }
            var txtParticularOfAbatement = $('#<%= txtParticularOfAbatement.ClientID %>').val();
            if (txtParticularOfAbatement == "" || txtParticularOfAbatement == null || txtParticularOfAbatement == undefined) {
                Message('Error', 'Please Enter Particulars of abatement of Government Revenue, or of the capitalized value paid, the date from which the abatement takes effect', 'error');
                return false;
            }
            var txtApportionmentCmpstn = $('#<%= txtApportionmentCmpstn.ClientID %>').val();
            if (txtApportionmentCmpstn == "" || txtApportionmentCmpstn == null || txtApportionmentCmpstn == undefined) {
                Message('Error', 'Please Enter Apportionment of the amount of compensation', 'error');
                return false;
            }
            if ($('#<%= rbtnRefferedToLarr.ClientID %>').find('input:checked').length == 0) {
                Message('Error', 'Please Select Referred to LARR Authority under Section 64 of LARR Act', 'error');
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstreferred').find('input:checked').length > 0 &&
                $('#<%=txtReferredToLarr.ClientID%>').find('input:checked').val() == "Y") {
                if (document.getElementById('<%= txtReferredToLarr.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Referred to LARR Authority under Section 64 of LARR Act', 'error');
                    return false;
                }
            }
            if ($('#ContentPlaceHolder1_rbtnPaymentOfCmpstn').find('input:checked').length == 0) {
                Message('Error', 'Please Select Payment of Compensation/Deposit of same in LARR Authority as per Section 77 of LARR Act', 'error');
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
                    Message('Error', 'Please Enter Name & Address of the LARR Authority', 'error');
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
            //Land To Land Under Schedule 2
            if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length == 0) {
                Message('Error', 'Please Select Land to Land under Schedule II of 2 of RFCT LARR Act', 'error');
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstlandtoland').find('input:checked').val() == "Y") {
                if (document.getElementById('<%= ddlDistrict_LandBeingAccUnderScheme2.ClientID %>').value == "") {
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
                if (document.getElementById('<%= ddlSyNoprov2.ClientID %>').value == "" || document.getElementById('<%= ddlSyNoprov2.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov2.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }
            }

            //Offer For Developed Land Starts
            if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length == 0) {
                Message('Error', 'Please Select Land to Land under Schedule II of 2 of RFCT LARR Act', 'error');
                return false;
            }
            else if ($('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').length > 0 &&
                $('#ContentPlaceHolder1_rbtnlstdevloped').find('input:checked').val() == "Y") {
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
                if (document.getElementById('<%= txtSyNoacq3.ClientID %>').value == "" || document.getElementById('<%= txtSyNoacq2.ClientID %>').value == "00") {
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
                if (document.getElementById('<%= ddlSyNoprov3.ClientID %>').value == "" || document.getElementById('<%= ddlSyNoprov3.ClientID %>').value == "00") {
                    Message('Error', 'Please Select Sy.No', 'error');
                    return false;
                }
                if (document.getElementById('<%= txtExtentprov3.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Extent (Acrs)', 'error');
                    return false;
                }
            }
            //Offer For Developed Land Ends
            var txtAmountForCrops = $('#<%= txtAmountForCrops.ClientID %>').val();
            if (txtAmountForCrops == "" || txtAmountForCrops == null || txtAmountForCrops == undefined) {
                Message('Error', 'Please Enter Amount Allowed For Crops', 'error');
                return false;
            }
            var txtAmountForCrops = $('#<%= txtAmountForCrops.ClientID %>').val();
            if (txtAmountForCrops == "" || txtAmountForCrops == null || txtAmountForCrops == undefined) {
                Message('Error', 'Please Enter Amount Allowed For Crops', 'error');
                return false;
            }
            //File Upload
            var txtAmountForCrops = $('#<%= txtAmountForCrops.ClientID %>').val();
            if (txtAmountForCrops == "" || txtAmountForCrops == null || txtAmountForCrops == undefined) {
                Message('Error', 'Please Enter Amount Allowed For Crops', 'error');
                return false;
            }
            return true;
        }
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
        });
    </script>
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
        });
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
