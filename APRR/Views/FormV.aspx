<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormV.aspx.cs" Inherits="APRR.Views.FormV" %>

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
        @media(max-width:480px){
            .table-top{overflow-y:scroll}
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center">PRIOR WRITTEN CONSENT OR DECLARATION FORM</h5>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Date of Consent <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtDateOfConsent" runat="server" CssClass="form-control"></asp:TextBox>
                                    <ajax:CalendarExtender ID="CalendarExtender4" runat="server" Format="dd/MM/yyyy"
                                        OnClientDateSelectionChanged="CheckDate" TargetControlID="txtDateOfConsent">
                                    </ajax:CalendarExtender>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>No of Owners <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:DropDownList ID="ddlNoofOwners" runat="server" CssClass="form-control">
                                        <asp:ListItem Value="00">-Select-</asp:ListItem>
                                        <asp:ListItem Value="Single">Single</asp:ListItem>
                                        <asp:ListItem Value="Joint">Joint</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>
                            <br />
                            <h5>Details of the Person Concerned:</h5>
                            <div class="row">
                                <div class="col-sm-5">
                                    <div class="backs">
                                        <label>Aadhaar No <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtAadhaarNo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Name of the Land Owner <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtNameofTheLandOwner" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Mobile No. <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtMobileNumber" runat="server" MaxLength="12" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Name of the Spouse <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtNameoftheSpouse" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-5">
                                    <div class="backs">
                                        <label>Name of Father/Mother <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtNameofFatherMother" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-5">
                                <h6>Name of Other members in the family: (Including childern and adult dependents)</h6>
                            </div>
                            <%-- <div class="col-sm-3">
                                <button type="button" class="btn btn-primary"><span class="bi bi-plus-circle"></span>Add Member</button>
                            </div>--%>
                        </div>
                        <div class="row">
                            <div class="table-top">
                            <asp:GridView ID="GridTempOtherfamilymembers" runat="server" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                Width="100%" EmptyDataText="No Records Found" ShowHeaderWhenEmpty="true" ShowFooter="true">
                                <Columns>
                                    <asp:TemplateField HeaderText="S No.">
                                        <ItemTemplate>
                                            <asp:CheckBox ID="chkfamilymem" runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S No.">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSnoId" runat="server" Width="50" Text='<%# Eval("Id")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtName" runat="server" Width="150" Text='<%# Eval("Name")%>' CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Gender">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="ddlGender" runat="server" AppendDataBoundItems="true" CssClass="form-control">
                                                <asp:ListItem Value="00">-Select-</asp:ListItem>
                                                <asp:ListItem Value="Male">Male</asp:ListItem>
                                                <asp:ListItem Value="Female">Female</asp:ListItem>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Relation">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="ddlRelation" runat="server" AppendDataBoundItems="true" CssClass="form-control">
                                                <asp:ListItem Value="00">-Select-</asp:ListItem>
                                                <asp:ListItem Value="Son">Son</asp:ListItem>
                                                <asp:ListItem Value="Daughter">Female</asp:ListItem>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of Birth">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtDateofBirth" runat="server" Width="150" CssClass="form-control" Text='<%# Eval("DateOfBirth")%>'></asp:TextBox>
                                            <ajax:CalendarExtender ID="CalendarExtender5" runat="server" Format="dd/MM/yyyy"
                                                OnClientDateSelectionChanged="CheckDate" TargetControlID="txtDateofBirth">
                                            </ajax:CalendarExtender>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Age">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtAge" runat="server" Width="150" CssClass="form-control" Text='<%# Eval("Age")%>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                </Columns>
                            </asp:GridView>
                        </div>
                            </div>
                        <div class="row">
                            <div class="col-sm-5">
                                <div class="backs">
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:Button ID="btnAddNew" runat="server" class="btn btn-primary" Text="Add Member" OnClick="btnAddNew_Click" OnClientClick="return validateFamilyMenbers();"></asp:Button>
                                <asp:LinkButton ID="btnRemove" runat="server" class="btn btn-primary" Text="Delete Row" OnClick="btnRemove_Click"></asp:LinkButton>
                            </div>
                        </div>
                        <br />
                        <h6>Address:</h6>
                        <div class="row">
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>District<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <%--<asp:TextBox ID="txtDistrict" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                <asp:DropDownList ID="ddlDistrict" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Mandal/Municipality<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <%--<asp:TextBox ID="txtMandalMunicipality" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                <asp:DropDownList ID="ddlMandal" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Gram Panchayat/Township<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <%--<asp:TextBox ID="txtGramPanchayatTownship" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                <asp:DropDownList ID="ddlGramPanchayat" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="00">-Select-</asp:ListItem>
                                    <asp:ListItem Value="1">Gram Panchayat-1</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Village/Street<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <%--<asp:TextBox ID="txtVillageStreet" runat="server" CssClass="form-control"></asp:TextBox>--%>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Door/Plot No<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtDoorPlotNo" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Pin Code<span style="color: red">*</span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <br />
                        <h6>Agriculture Land Details:</h6>
                        <div class="row">
                            <div style="overflow-x:scroll;width:100%">
                            <asp:GridView ID="GridAgricultureLand" runat="server" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                Width="100%" EmptyDataText="No Records Found" ShowHeaderWhenEmpty="true" ShowFooter="true">
                                <Columns>
                                    <asp:TemplateField HeaderText="Select">
                                        <ItemTemplate>
                                            <asp:CheckBox runat="server" ID="CheckAgriCultureLand" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No.">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAgcSnoId" runat="server" Width="50" Text='<%# Eval("Id")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Surve No.">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtSurveNumber" runat="server" Text='<%# Eval("Surveno")%>' Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent of land owned in Acres">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtExtentoflandowned" runat="server" TextMode="Number" Text='<%# Eval("ExtentoflandownedinAcres")%>' Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent under Acquisition in Acres">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtExtentunderAcquisition" runat="server" TextMode="Number" Text='<%# Eval("ExtentunderAcquisitioninAcres")%>' Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="R.O.R 1B-Patta No./Regd.Document Number">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtROR1BPattaNo" runat="server" Width="150" Text='<%# Eval("ROR1B-PattaNo")%>' CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Disputed lands,if any">
                                        <ItemTemplate>
                                            <asp:RadioButtonList ID="radioDisputedlands" runat="server" AutoPostBack="true" OnSelectedIndexChanged="radioDisputedlands_SelectedIndexChanged" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="Y">Yes</asp:ListItem>
                                                <asp:ListItem Value="N">No</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Disputed Type(Purchase/Lease/grant,any other right/Others)">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="ddlDisputedType" runat="server" CssClass="form-control">
                                                <%--<asp:ListItem Value="00">-Select-</asp:ListItem>
                                                <asp:ListItem Value="Purchase" Text="Purchase">Purchase</asp:ListItem>
                                                <asp:ListItem Value="Lease" Text="Lease">Lease</asp:ListItem>
                                                <asp:ListItem Value="grant" Text="grant">grant</asp:ListItem>
                                                <asp:ListItem Value="any other" Text="any other">any other</asp:ListItem>--%>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Remarks for Dispute">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtRemarksforDispute" Text='<%# Eval("RemarksforDispute")%>' runat="server" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-5">
                                <div class="backs">
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:Button ID="btnAgcAddNew" runat="server" class="btn btn-primary" Text="Add Row" OnClick="btnAgcAddNew_Click" OnClientClick="return validateAgc();"></asp:Button>
                                <asp:LinkButton ID="btnAgcRemove" runat="server" class="btn btn-primary" Text="Delete" OnClick="btnAgcRemove_Click"></asp:LinkButton>
                            </div>
                        </div>
                        <br />
                        <h6>Non-Agriculture Land Details:</h6>
                        <div class="row">
                            <div style="overflow-x:scroll;">
                            <asp:GridView ID="GridNonAgricultureLand" runat="server" AutoGenerateColumns="false" class="table table-bordered table-striped"
                                Width="100%" EmptyDataText="No Records Found" ShowHeaderWhenEmpty="true" ShowFooter="true">
                                <Columns>
                                    <asp:TemplateField HeaderText="Select">
                                        <ItemTemplate>
                                            <asp:CheckBox runat="server" ID="CheckNonAgriCultureLand" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No.">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNonAgcSnoId" runat="server" Width="50" Text='<%# Eval("Id")%>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Surve No.">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtNonSurveNumber" runat="server" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent of land owned in Sq.Yards">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtNonAgriExtentoflandowned" runat="server" TextMode="Number" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent under Acquisition in Sq.Yards">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtNonAgriExtentunderAcquisition" TextMode="Number" runat="server" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="R.O.R 1B-Patta No./Regd.Document Number">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtNonAgriROR1BPattaNo" runat="server" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Disputed lands,if any">
                                        <ItemTemplate>
                                            <asp:RadioButtonList ID="radioNonAgriDisputedlands" AutoPostBack="true" OnSelectedIndexChanged="radioNonAgriDisputedlands_SelectedIndexChanged" runat="server" RepeatDirection="Horizontal">
                                                <asp:ListItem Value="Y">Yes</asp:ListItem>
                                                <asp:ListItem Value="N">No</asp:ListItem>
                                            </asp:RadioButtonList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Disputed Type(Purchase/Lease/grant,any other right/Others)">
                                        <ItemTemplate>
                                            <asp:DropDownList ID="ddlNonAgriDisputedType" runat="server" CssClass="form-control">
                                                <asp:ListItem Value="00">-Select-</asp:ListItem>
                                                <asp:ListItem Value="Purchase" Text="Purchase">Purchase</asp:ListItem>
                                                <asp:ListItem Value="Lease" Text="Lease">Lease</asp:ListItem>
                                                <asp:ListItem Value="grant" Text="grant">grant</asp:ListItem>
                                                <asp:ListItem Value="any other" Text="any other">any other</asp:ListItem>
                                            </asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Remarks for Dispute">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtNonAgriRemarksforDispute" runat="server" Width="150" CssClass="form-control"></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-5">
                                <div class="backs">
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:Button runat="server" ID="btnNonAgriAddRow" CssClass="btn btn-primary" Text="Add Row" OnClick="btnNonAgriAddRow_Click" OnClientClick="return validateNonAgc();" />
                                <asp:Button ID="btnNonAgriDeleteRow" runat="server" CssClass="btn btn-primary" Text="Delete Row" OnClick="btnNonAgriDeleteRow_Click" />
                            </div>
                        </div>
                        <br />
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="">
                                    <asp:CheckBox ID="ckFinal" runat="server" />
                                    I have read/read out the contents of this consent from and explained to me in Telugu language
                                </div>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                            </div>
                            <div class="col-sm-4">
                                <asp:RadioButtonList ID="radioAgree" runat="server" RepeatDirection="Vertical">
                                    <asp:ListItem Value="Y">I Agree to this acquisition.</asp:ListItem>
                                    <asp:ListItem Value="N">I do not Agree to this acquisition.</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="">
                                    <asp:CheckBox ID="CheckBox1" runat="server" />
                                    The terms and conditions Rehabilitation and Resettlement,compensation and other measures committed by the requiring Body have been explained in telugu language.
                                </div>
                            </div>
                            <%--<div class="col-sm-3">
                            </div>--%>
                        </div>
                        <br />
                        <div class="row">
                            <div class="col-sm-4">
                                <div class="">
                                    Please attach the Terms and conditions
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:FileUpload ID="FileUploadTermsandconditions" runat="server" />
                            </div>
                        </div>
                        <div class="row">
                            <div class="float-end">
                                <asp:Button ID="btnSubmit" runat="server" class="btn btn-primary" Text="Submit" OnClick="btnSubmit_Click" OnClientClick="return validatefinalsubmit();" />
                                <%--  <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save & Continue" OnClick="btnSave_Click" OnClientClick="return validate();" />
                                <asp:Button ID="btnNext" runat="server" CssClass="btn btn-primary" Text="Next" OnClick="btnNext_Click" />--%>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <%--<asp:PostBackTrigger ControlID="btnAddNew" />
                        <asp:PostBackTrigger ControlID="btnAgcAddNew" />
                        <asp:PostBackTrigger ControlID="btnAgcRemove" />--%>
                        <%-- <asp:PostBackTrigger ControlID="radioNonAgriDisputedlands" />--%>
                    </Triggers>
                </asp:UpdatePanel>


            </div>
        </div>

    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(function () {



        });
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
        function validateFamilyMenbers() {
            debugger;
            for (i = 0; i < $('#ContentPlaceHolder1_GridTempOtherfamilymembers tr').length; i++) {
                if ($('#ContentPlaceHolder1_GridTempOtherfamilymembers_txtName_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Name', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridTempOtherfamilymembers_ddlGender_' + i + '').val() == "00") {
                    Message('Error', 'Please Select Gender', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridTempOtherfamilymembers_ddlRelation_' + i + '').val() == "00") {
                    Message('Error', 'Please Select Relation ', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridTempOtherfamilymembers_txtDateofBirth_' + i + '').val() == "") {
                    Message('Error', 'Please Select Date ', 'error');
                    return false;
                }
                //if ($('#ContentPlaceHolder1_GridTempOtherfamilymembers_txtAge_' + i + '').val() == "") {
                //    Message('Error', 'Please Enter Age ', 'error');
                //    return false;
                //}
            }
        }
        function validateAgc() {
            debugger;

            for (i = 0; i < $('#ContentPlaceHolder1_GridAgricultureLand tbody tr tr').length; i++) {
                //alert($('#ContentPlaceHolder1_GridAgricultureLand').length)
                //alert($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i + '').find('input:checked').length);
                if ($('#ContentPlaceHolder1_GridAgricultureLand_txtSurveNumber_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Survey Number', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridAgricultureLand_txtExtentoflandowned_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Extent of land owned in Acres', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridAgricultureLand_txtExtentunderAcquisition_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Extent under Acquisition in Acres', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridAgricultureLand_txtROR1BPattaNo_' + i + '').val() == "") {
                    Message('Error', 'Please Enter R.O.R 1B-Patta No./Regd.Document Number', 'error');
                    return false;
                }
                //if ($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i + '').find('input:checked').length == 0) {
                //    Message('Error', 'Please Select Disputed lands,if any', 'error');
                //    return false;
                //}
                //alert(i)
                //alert($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i).find('input:checked').length == 0);
                if ($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i).find('input:checked').length == 0) {
                    Message('Error', 'Please Select Disputed lands,if any', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i).find('input:checked').length != 0) {

                    if ($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i).find('input:checked').val() == 'Y') {
                        if ($('#ContentPlaceHolder1_GridAgricultureLand_ddlDisputedType_' + i + '').val() == "00") {
                            Message('Error', 'Please Select Disputed Type(Purchase/Lease/grant,any other right/Others)', 'error');
                            return false;
                        }
                        if ($('#ContentPlaceHolder1_GridAgricultureLand_txtRemarksforDispute_' + i + '').val() == "") {
                            Message('Error', 'Please Enter Remarks for Dispute', 'error');
                            return false;
                        }
                    }
                }
            }
        }
        function validateNonAgc() {
            debugger;
            for (i = 0; i < $('#ContentPlaceHolder1_GridNonAgricultureLand tbody tr tr').length; i++) {
                //alert($('#ContentPlaceHolder1_GridAgricultureLand_radioDisputedlands_' + i + '').find('input:checked').length);
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_txtNonSurveNumber_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Survey Number', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_txtNonAgriExtentoflandowned_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Extent of land owned in Acres', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_txtNonAgriExtentunderAcquisition_' + i + '').val() == "") {
                    Message('Error', 'Please Enter Extent under Acquisition in Acres', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_txtNonAgriROR1BPattaNo_' + i + '').val() == "") {
                    Message('Error', 'Please Enter R.O.R 1B-Patta No./Regd.Document Number', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_radioNonAgriDisputedlands_' + i).find('input:checked').length == 0) {
                    Message('Error', 'Please Select Disputed lands,if any', 'error');
                    return false;
                }
                if ($('#ContentPlaceHolder1_GridNonAgricultureLand_radioNonAgriDisputedlands_' + i).find('input:checked').length != 0) {

                    if ($('#ContentPlaceHolder1_GridNonAgricultureLand_radioNonAgriDisputedlands_' + i).find('input:checked').val() == 'Y') {
                        if ($('#ContentPlaceHolder1_GridNonAgricultureLand_ddlNonAgriDisputedType_' + i + '').val() == "00") {
                            Message('Error', 'Please Select Disputed Type(Purchase/Lease/grant,any other right/Others)', 'error');
                            return false;
                        }
                        if ($('#ContentPlaceHolder1_GridNonAgricultureLand_txtNonAgriRemarksforDispute_' + i + '').val() == "") {
                            Message('Error', 'Please Enter Remarks for Dispute', 'error');
                            return false;
                        }
                    }
                }
            }
        }

        function validatefinalsubmit() {

            if ($('#ContentPlaceHolder1_txtDateOfConsent').val() == "") {
                Message('Error', 'Please Select Date of Consent', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_ddlNoofOwners').val() == "00") {
                Message('Error', 'Please Select No of Owners', 'error');
                return false;
            }
            //if ($('#ContentPlaceHolder1_ddlNoofOwners').val() == "00") {
            //    Message('Error', 'Please Select No of Owners', 'error');
            //    return false;
            //}
            if ($('#ContentPlaceHolder1_txtAadhaarNo').val() == "") {
                Message('Error', 'Please Enter Aadhaar No', 'error');
                return false;
            }
            var txtAadharNumber = document.getElementById('ContentPlaceHolder1_txtAadhaarNo').value;
            if (txtAadharNumber.trim() != "" && Number(txtAadharNumber.length) < 12) {
                alert("Please enter valid Aadhaar No");
                document.getElementById('ContentPlaceHolder1_txtAadhaarNo').focus();
                e.preventDefault();
                return false;

            }
            else if (Number(txtAadharNumber.length) == 12) {

                if (txtAadharNumber.trim() == "000000000000" || txtAadharNumber.trim() == "111111111111" ||
                    txtAadharNumber.trim() == "222222222222" || txtAadharNumber.trim() == "333333333333" ||
                    txtAadharNumber.trim() == "444444444444" || txtAadharNumber.trim() == "555555555555" ||
                    txtAadharNumber.trim() == "666666666666" || txtAadharNumber.trim() == "777777777777" ||
                    txtAadharNumber.trim() == "888888888888" || txtAadharNumber.trim() == "999999999999") {

                    alert("Please enter valid Aadhar No");
                    document.getElementById('ContentPlaceHolder1_txtAadhaarNo').focus();
                    e.preventDefault();
                    return false;
                }

            }
            if ($('#ContentPlaceHolder1_txtNameofTheLandOwner').val() == "") {
                Message('Error', 'Please Enter Name of the Land Owner', 'error');
                return false;

            }
            if ($('#ContentPlaceHolder1_txtMobileNumber').val() == "") {
                Message('Error', 'Please Enter Mobile No.', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_txtNameoftheSpouse').val() == "") {
                Message('Error', 'Please Enter Name of the Spouse', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_txtNameofFatherMother').val() == "") {
                Message('Error', 'Please Entr Name of Father/Mother', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_ddlDistrict').val() == "00") {
                Message('Error', 'Please Select District', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_ddlMandal').val() == "00") {
                Message('Error', 'Please Select Mandal/Municipality', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_ddlGramPanchayat').val() == "00") {
                Message('Error', 'Please Select Gram Panchayat/Township', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_ddlVillage').val() == "00") {
                Message('Error', 'Please Select Village/Street', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_txtDoorPlotNo').val() == "") {
                Message('Error', 'Please Select Door/Plot No', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_txtPinCode').val() == "") {
                Message('Error', 'Please Enter', 'error');
                return false;
            }
            if ($("#<%=ckFinal.ClientID%>").is(':checked') == false) {
                Message('Error', 'Please Select  I have read/read out the contents of this consent from and explained to me in Telugu language', 'error');
                return false;
            }
            if ($('#ContentPlaceHolder1_radioAgree').find('input:checked').length == 0) {
                Message('Error', 'Please Select Agree or not Agree to this acquisition', 'error');
                $('#ContentPlaceHolder1_radionrequisition21a').focus();
                return false;
            }
            if ($("#<%=CheckBox1.ClientID%>").is(':checked') == false) {
                    Message('Error', 'Please Select  The terms and conditions Rehabilitation and Resettlement', 'error');
                    return false;
                }
                if (document.getElementById('<%=FileUploadTermsandconditions.ClientID %>').value == '') {
                Message('Error', 'Please Select attach the Terms and conditions', 'error');
                return false;
            }
        }

        //$('#ContentPlaceHolder1_GridAgricultureLand tr input').change(function () {
        //    $('#ContentPlaceHolder1_GridAgricultureLand_txtRemarksforDispute tr').prop('disabled', true);
        //});
    </script>
    <%--<style>
        .tabbed.round ul li.app2,
        .tabbed.round ul li.app2:before,
        .tabbed.round ul li.app2:after {
            background: #ed9841 !important;
        }
    </style>--%>
</asp:Content>
