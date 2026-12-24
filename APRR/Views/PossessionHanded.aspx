<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PossessionHanded.aspx.cs" Inherits="APRR.Views.PossessionHanded" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />

    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <%--<script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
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

        .dis {
            background: #e9ecef !important;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
            overflow-y: auto !important;
            overflow-x: hidden !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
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
    </style>
    <style>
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

        #ContentPlaceHolder1_grdPossessionOver thead tr th {
            font-weight: 600 !important;
        }

        #ContentPlaceHolder1_grdPossessionOver thead tr th {
            background: #2c587e !important;
            color: #fff;
            font-size: 12px;
        }

        #ContentPlaceHolder1_grdPossessionOver tbody tr th {
            background: #2c587e !important;
            color: #fff;
            font-size: 12px;
        }
        /*new*/
        #ContentPlaceHolder1_grdPossessionOver tbody tr td, #ContentPlaceHolder1_grdPossessionOver thead tr th {
            /*border:1px solid #111;*/
            font-weight: 600 !important;
        }
    </style>
    <script type="text/javascript">

        function checkAll(objRef) {
            debugger;
            var GridView = objRef.parentNode.parentNode.parentNode.parentNode;
            var inputList = GridView.getElementsByTagName("input");

            for (var i = 0; i < inputList.length; i++) {
                //Get the Cell To find out ColumnIndex
                var row = inputList[i].parentNode.parentNode.parentNode.parentNode;
                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {
                    if (objRef.checked) {
                        //If the header checkbox is checked
                        //check all checkboxes
                        //and highlight all rows
                        //row.style.backgroundColor = "aqua";
                        inputList[i].checked = true;
                    }
                    else {
                        //If the header checkbox is checked
                        //uncheck all checkboxes
                        //and change rowcolor back to original
                        if (row.rowIndex % 2 == 0) {
                            //Alternating Row Color
                            //row.style.backgroundColor = "#C2D69B";
                        }
                        else {
                            //row.style.backgroundColor = "white";
                        }
                        inputList[i].checked = false;
                    }
                }
            }
        }

        function Check_Click(objRef) {
            debugger;
            //Get the Row based on checkbox
            var row = objRef.parentNode.parentNode.parentNode;
            if (objRef.checked) {
                //If checked change color to Aqua
                //row.style.backgroundColor = "aqua";
            }
            else {
                //If not checked change back to original color
                if (row.rowIndex % 2 == 0) {
                    //Alternating Row Color
                    //row.style.backgroundColor = "#C2D69B";
                }
                else {
                    //row.style.backgroundColor = "white";
                }
            }
            //Get the reference of GridView
            var GridView = row.parentNode;
            //Get all input elements in Gridview
            var inputList = GridView.getElementsByTagName("input");
            for (var i = 0; i < inputList.length; i++) {
                //The First element is the Header Checkbox
                var headerCheckBox = inputList[0];
                //Based on all or none checkboxes
                //are checked check/uncheck Header Checkbox
                var checked = true;
                if (inputList[i].type == "checkbox" && inputList[i] != headerCheckBox) {
                    if (!inputList[i].checked) {
                        checked = false;
                        break;
                    }
                }
            }
            //headerCheckBox.checked = checked;
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:Label ID="lblerror" runat="server"></asp:Label>
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">


                    <h5 style="text-align: center; font-size: 15px;">ENTER THE DETAILS OF POSSESSION HANDED OVER</h5>

                </div>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-4"></div>

                            <div class="col-md-4">
                                <div class="alert alert-info p-2 mx-auto">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged"
                                        runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>

                                    </asp:RadioButtonList>
                                    <%--<asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>--%>
                                </div>
                            </div>
                            <div class="col-md-4"></div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                    </Triggers>
                </asp:UpdatePanel>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row" style="margin-top: 5px;">
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlreqNo" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlreqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN ID <span style="color: red; font-weight: bold">*</span>:</label>
                                <asp:DropDownList ID="ddlPNID" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlPNID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>DD ID <span style="color: red; font-weight: bold">*</span>:</label>
                                <asp:DropDownList ID="ddlDDID" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlPNID" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                    </Triggers>
                </asp:UpdatePanel>
                <div class="row">

                    <div class="col-sm-3">
                        <label>Award No.<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlAward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlAward_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>

                </div>
                <%-- divPossessionHanded  grdPossessionOver  OnPreRender="grdPossessionOver_PreRender" OnRowDataBound="grdPossessionOver_RowDataBound"--%>
                <%--<asp:UpdatePanel ID="UpdatePanel2" runat="server">
                    <ContentTemplate>--%>
                <div class="row">
                    <%--<div class="" id="divPossessionHanded" runat="server" visible="false">--%>
                    <asp:Panel ID="panelPossessionHanded" runat="server" Visible="false">
                        <%--<div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px; padding: 10px 0px">--%>
                        <div class="table-responsive">
                            <%-- <asp:GridView ID="grdPossessionOver" runat="server" EmptyDataText="No Records Found" Width="100%"
                                AutoGenerateColumns="false"  class="table table-bordered table-hover tbldatatable"
                                HorizontalAlign="Center" HeaderStyle-HorizontalAlign="Center" class="table table-bordered">--%>
                            <asp:GridView ID="grdPossessionOver" runat="server" class="table table-bordered tbldatatable" OnRowDataBound="grdPossessionOver_RowDataBound"
                                AutoPostBack="true" HorizontalAlign="Center" ShowHeaderWhenEmpty="true" OnPreRender="grdPossessionOver_PreRender" AutoGenerateColumns="false"
                                EmptyDataText="No Records Found">

                                <Columns>
                                    <asp:TemplateField ItemStyle-HorizontalAlign="center" ItemStyle-Width="100">
                                        <%-- <HeaderTemplate>
                                            <asp:CheckBox ID="checkAll" Text="Select" runat="server" onclick="checkAll(this);" />
                                        </HeaderTemplate>--%>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="CheckBox1" runat="server" onclick="Check_Click(this)" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="70px" HeaderStyle-HorizontalAlign="Center"
                                        ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of Possession on Taken" Visible="false" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("Possession_Handed_taken") %>' />
                                            <%-- <asp:HiddenField ID="hfStatus" runat="server" Value='<%#Eval("Possession_Handed_taken") %>' />--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="IDK" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblIDK" runat="server" Text='<%# Eval("IDK") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Survey No." ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSurvey" runat="server" Text='<%# Eval("Land_Parcel_SurveyNo") %>' />
                                            <asp:HiddenField ID="hfStatus" runat="server" Value='<%#Eval("Possession_Handed_taken") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtent" runat="server" Text='<%# Eval("Extent") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Name of the Beneficiary" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lblBenName" runat="server" Text='<%# Eval("Name_Address_IntrstedPersion") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Aadhaar" HeaderStyle-Width="280px" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadhaarNo" runat="server" Text='<%# Eval("Aadhar_No") %>' />
                                        </ItemTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Date of Possession on Taken" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDatePossession" runat="server" Text='<%# Eval("Possession_Date") %>' />
                                        </ItemTemplate>

                                    </asp:TemplateField>


                                </Columns>
                            </asp:GridView>
                        </div>
                        <%--</div>--%>
                    </asp:Panel>
                    <%-- </div>--%>
                </div>
                <%--</ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="grdPossessionOver" />
                    </Triggers>
                </asp:UpdatePanel>--%>
                <br />
                <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">ENTER THE DETAILS OF POSSESSION HANDED OVER</h5>
                </div>
                <div class="row">

                    <div class="col-sm-4">
                        <label>Date of Possession Handed<span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtPossesionDate" runat="server" CssClass="form-control dtp" onkeypress="return false" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>


                    <div class="col-sm-4">
                        <label>Upload the Possession Handed Over Document<span style="color: red;">*</span>:</label>
                        <asp:FileUpload ID="filePosHanded" CssClass="form-control" runat="server"></asp:FileUpload>
                    </div>


                </div>

                <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Possession Handed Over To </h5>
                </div>
                <div class="row">

                    <div class="col-sm-4">
                        <label>Name of the Requisition Department <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtRequisitionName" runat="server" onkeyup="return AllowSpace(this.id)" MaxLength="75" CssClass="form-control" AutoComplete="off"></asp:TextBox>
                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender7" runat="server" Enabled="True"
                            TargetControlID="txtRequisitionName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                        </ajax:FilteredTextBoxExtender>
                    </div>
                    <%--  <div class="col-sm-4">
                        <label>Name of the Authorized Officer <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtAuthorizedName" runat="server" CssClass="form-control" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <label>Designation <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>--%>
                </div>
                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Authorized Officer <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtAuthorizedName" runat="server" CssClass="form-control" onkeyup="return AllowSpace(this.id)" MaxLength="75" AutoComplete="off"></asp:TextBox>
                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                            TargetControlID="txtAuthorizedName" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                        </ajax:FilteredTextBoxExtender>
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-4">
                        <label>Designation <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" onkeyup="return AllowSpace(this.id)" MaxLength="75" AutoComplete="off"></asp:TextBox>
                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                            TargetControlID="txtDesignation" FilterType="Custom" InvalidChars="!@#$%^&*()-_=+`/?\|[{]}<>0123456789" FilterMode="InvalidChars">
                        </ajax:FilteredTextBoxExtender>
                    </div>
                </div>
                <div class="row">
                    <div class="col-sm-4">
                    </div>
                    <div class="col-sm-8">
                        <asp:Button ID="btnUpdate" OnClick="btnUpdate_Click" runat="server" OnClientClick="return validatedata();" Text="Submit" Font-Bold="true" CssClass="btn btn-primary gen" Style="float: right;" />
                    </div>
                </div>
                <div>
                </div>

            </div>
        </div>
    </section>
    <%--  <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>



    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }

        function AllowSpace(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            //var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            var sp = /[ \r.]./;
            if (amount.charAt(0) == " " || amount.charAt(0) == ".") {
                //alert('First Letter should not start with Space and Special Characters');
                Message('Error', 'First Letter should not start with Space & Special Characters', 'error');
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

        });
    </script>
    <script type="text/javascript">
        function validateAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z .]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }


        function validatedata() {

            if ($('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').length == 0) {
                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                $('#ContentPlaceHolder1_rbtnlstAGNonAG').focus();
                return false;
            }
            var ddlprojectname = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlprojectname == "00" || ddlprojectname == null) {
                Message('Error', 'Please Select Project Name ', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
            }
            var ddlprojectid = document.getElementById('<%= ddlreqNo.ClientID %>').value;
            if (ddlprojectid == "00" || ddlprojectid == null) {
                Message('Error', 'Please Select Requisition No. ', 'error');
                document.getElementById('<%= ddlreqNo.ClientID %>').focus();
                return false;
            }
            var ddlpnid = document.getElementById('<%= ddlPNID.ClientID %>').value;
            if (ddlpnid == "00" || ddlpnid == null) {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPNID.ClientID %>').focus();
                return false;
            }
            var DDValue = document.getElementById('<%= ddlDDID.ClientID %>').value;
            if (DDValue == "00" || DDValue == null || DDValue == "") {
                Message('Error', 'Please Select DD ID', 'error');
                document.getElementById('<%= ddlPNID.ClientID %>').focus();
                return false;
            }
            var Award = document.getElementById('<%= ddlAward.ClientID %>').value;
            if (Award == "00" || Award == null || Award == "") {
                Message('Error', 'Please Select Award No', 'error');
                document.getElementById('<%= ddlAward.ClientID %>').focus();
                return false;
            }

            <%-- var count = 0;
            var objgridview = document.getElementById('<%= grdPossessionOver.ClientID %>');
            if (objgridview != null) {
                if (objgridview == null) {
                    Message('Error', 'Please select atleast one record', 'error');
                    return false;
                }
                for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {
                    var chknode = objgridview.getElementsByTagName("input")[i];
                    if (chknode != null && chknode.type == "checkbox" && chknode.checked) {
                        count = count + 1;
                    }
                }
            }
            if (count == 0 || count == null) {
                Message('Error', 'Please select atleast one record', 'error');
                return false;
            }--%>
           <%-- debugger;
            var count = 0;
            var index = 0;
            var objgridview = document.getElementById('<%= grdPossessionOver.ClientID %>');
            for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {
                var chknode = objgridview.getElementsByTagName("input")[i];
                if (chknode != null &&  chknode.type == "checkbox" && chknode.checked) {
                    count = count + 1;
                    index = index + 1;
                }
                
            }--%>
            //if (count == 0) {
            //    Message('Error', 'Please select atleast one record', 'error');
            //    return false;
            //}

            //new
            debugger;
            var count = 0;
            var Index = 0;

            var objgridview = document.getElementById('<%= grdPossessionOver.ClientID %>');
            /*Get all the controls preent in gridview*/
            for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {
                /*Get the input control type*/
                var chknode = objgridview.getElementsByTagName("input")[i];

                /*Check weather checkbox is selected or not*/
                if (chknode != null && chknode.type == "checkbox") {
                    //count = count + 1;

                    var checkone = document.getElementById('ContentPlaceHolder1_grdPossessionOver_CheckBox1_' + Index);
                    var PossesionFlag = document.getElementById('ContentPlaceHolder1_grdPossessionOver_hfStatus_' + Index).value;

                    if (PossesionFlag == 'No' && checkone.checked == true) {
                        count = count + 1;

                    }

                    Index = Index + 1;
                }

            }
            if (count > 0) {

            }
            else {
                Message('Error', 'Please Select Atleast One Record', 'error');
                return false;
            }
            //new

            var PosDate = document.getElementById('<%= txtPossesionDate.ClientID %>').value;
            if (PosDate == "" || PosDate == null) {
                Message('Error', 'Please Select Date of Possession Handed', 'error');

                return false;
            }
            var filePH = document.getElementById('<%= filePosHanded.ClientID %>');
            if (filePH == "" || filePH == null || filePH == undefined || filePH.files.length == 0) {
                Message('Error', 'Please Upload the Possession Handed Over Document', 'error');
                $("#ContentPlaceHolder1_filePosHanded").val("");

                return false;
            }
            else if (filePH != null && filePH.files != null && filePH.files.length > 0 && typeof (filePH.files) != undefined) {

                if (filePH.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the Possession Handed Over Document(.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_filePosHanded").val("");
                    return false;
                }
            }

            var RequisitionDep = document.getElementById('<%= txtRequisitionName.ClientID %>').value;
            if (RequisitionDep == "" || RequisitionDep == null) {
                Message('Error', 'Please Enter Name of the Requisition Department', 'error');
                document.getElementById('<%= txtRequisitionName.ClientID %>').focus();
                return false;
            }


            var AuthorizedOfficer = document.getElementById('<%= txtAuthorizedName.ClientID %>').value;
            if (AuthorizedOfficer == "" || AuthorizedOfficer == null) {
                Message('Error', 'Please Enter Name of the Authorized Officer', 'error');
                document.getElementById('<%= txtAuthorizedName.ClientID %>').focus();
                return false;
            }
            var Designation = document.getElementById('<%= txtDesignation.ClientID %>').value;
            if (Designation == "" || Designation == null) {
                Message('Error', 'Please Enter Designation', 'error');
                document.getElementById('<%= txtDesignation.ClientID %>').focus();
                return false;
            }


        }
    </script>
</asp:Content>
