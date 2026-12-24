<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PossessionTaken.aspx.cs" Inherits="APRR.Views.PossessionTaken" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:content id="Content1" contentplaceholderid="head" runat="server">
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
      <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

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
    <script>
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

</asp:content>
<asp:content id="Content2" contentplaceholderid="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <%--<asp:Label ID="lblerror" runat="server"></asp:Label>--%>
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">


                    <h5 style="text-align: center; font-size: 18px;">Enter the Details of Possession Taken </h5>


                </div>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-4"></div>

                            <%--<div class="col-md-1"></div>--%>
                            <div class="col-md-4">
                                <div class="alert alert-info p-2 mx-auto">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged"
                                        runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                        <%-- Selected="True"--%>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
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
                                <asp:DropDownList ID="ddlDDID" AutoPostBack="true" runat="server" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                           
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlPNID" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                        <%--<asp:PostBackTrigger ControlID="ddlMV" />--%>
                    </Triggers>
                </asp:UpdatePanel>
                <div class="row">
                    <div class="col-sm-3">
                        <label>Award No.<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlaward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlaward_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                   
                </div>
                <div class="row">
                    <div class="" id="divpossession" runat="server" visible="false">
                        <div class="row" id="div1" runat="server">

                            <div class="table-responsive">
                                <asp:GridView ID="Grdpossessiontaken" runat="server" AutoGenerateColumns="false" OnRowDataBound="Grdpossessiontaken_RowDataBound" ShowFooter="false" class="table table-bordered table-hover tbldatatable" EmptyDataText="No Records Found">
                                    <Columns>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="center">
                                           <%-- <HeaderTemplate>
                                                <asp:CheckBox ID="checkAll" runat="server" onclick="checkAll(this);" />
                                            </HeaderTemplate>--%>
                                            <ItemTemplate>
                                                <asp:CheckBox ID="CheckBox1" runat="server" onclick="Check_Click(this)" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="S.No" ItemStyle-Width="100px" ItemStyle-HorizontalAlign="Center" FooterStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" ItemStyle-HorizontalAlign="Center" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <%-- Sno IDK	DistrictID	DistName	MandalID	MandalName	VillageID  VillageName	Land_Parcel_SurveyNo	Extent	Name_Address_IntrstedPersion  Aadhar_No	BankName	Branch	IFSC_Code	Bank_Account_No	AmountPaid	Payment_Reference  Payment_Status	Paymnet_Date--%>
                                        <asp:TemplateField HeaderText="IDK" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblidk" runat="server" Text='<%# Eval("IDK") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Survey No" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblsurveyno" runat="server" Text='<%# Eval("Land_Parcel_SurveyNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Extent" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblextent" runat="server" Text='<%# Eval("Extent") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name of the Beneficiary" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblbebeficiary" runat="server" Text='<%# Eval("Name_Address_IntrstedPersion") %>'></asp:Label>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblaadhaarno" runat="server" Text='<%# Eval("Aadhar_No") %>'></asp:Label>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name of the Bank" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblbank" runat="server" Text='<%# Eval("BankName") %>'></asp:Label>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name of the Branch" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblbranch" runat="server" Text='<%# Eval("Branch") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="IFSC Code" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblifsc" runat="server" Text='<%# Eval("IFSC_Code") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Account No" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblacno" runat="server" Text='<%# Eval("Bank_Account_No") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Amount Paid(Rs.)" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblamtpaid" runat="server" Text='<%# Eval("AmountPaid") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Payment Reference" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpaymentreff" runat="server" Text='<%# Eval("Payment_Reference") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Payment Status" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:Label ID="lblpaymentstatus" runat="server" Text='<%# Eval("Payment_Status") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Payment Date" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                            <ItemTemplate>
                                                <asp:HiddenField ID="hdnpaymentflag" runat="server" Value='<%#Eval("Possession_taken") %>' />
                                                <asp:Label ID="lblpaymentdate" runat="server" Text='<%# Eval("Paymnet_Date") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status" Visible="false">
                                            <ItemTemplate>
                                                
                                                   <asp:Label ID="lblPossessionTaken" runat="server" Text='<%# Eval("Possession_taken") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>

                </div>
                <br />
                <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Enter the Details of Possession Taken By</h5>
                </div>
                <div class="row">

                    <div class="col-sm-4">
                        <label>Date of Possession Taken<span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtPossesiontakenDate" runat="server" CssClass="form-control dtp" onkeypress="return false" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>


                    <div class="col-sm-4">
                        <label>Upload the Possession Taken Certificate<span style="color: red;">*</span>:</label>
                        <asp:FileUpload ID="filePosTaken" CssClass="form-control" runat="server"></asp:FileUpload>
                    </div>


                </div>

                <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Possession Taken By </h5>
                </div>
                <div class="row">

                    <div class="col-sm-3">
                        <label>Name<span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Designation<span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtdesignation" runat="server" CssClass="form-control" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>
                </div>
                

                <div class="row">
                    <div class="col-sm-4">
                    </div>
                    <div class="col-sm-8">
                        <asp:Button ID="btnupdate" runat="server" Text="Submit" Font-Bold="true" CssClass="btn btn-primary gen" Style="float: right;" OnClick="btnupdate_Click" OnClientClick="return validatedata();" />
                    </div>
                </div>

            </div>
        </div>
    </section>
    <script src="../assets/multiselect/jquery.sumoselect.js"></script>
    <link href="../assets/multiselect/sumoselect.min.css" rel="stylesheet" />
    <script type="text/javascript">
        $(document).ready(function () {

            $('.Slect').SumoSelect({ placeholder: "Selete Here", selectAll: true });

        });
    </script>
    <%-- <script type="text/javascript">
        $(document).ready(function () {
            
           
            //ddlMandal
        });

        var prm = Sys.WebForms.PageRequestManager.getInstance();
        if (prm != null) {
            prm.add_endRequest(function (sender, e) {
                if (sender._postBackSettings.panelsToUpdate != null) {
                    $(".Slect").select2({ dropdownAutoWidth: true, placeholder: "Select" });
                }
            });
        };
    </script>--%>



    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        //function validateAlphabets() {
        //    var ch = String.fromCharCode(event.keyCode);
        //    var filter = /[A-Za-z ]/;
        //    if (!filter.test(ch)) {
        //        event.returnValue = false;
        //    }
        //}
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

            //if ($('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').length == 0) {
            //    Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
            //    $('#ContentPlaceHolder1_rbtnlstAGNonAG').focus();
            //    return false;
            //}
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
            var Award = document.getElementById('<%= ddlaward.ClientID %>').value;
            if (Award == "00" || Award == null || Award == "") {
                Message('Error', 'Please Select Award No', 'error');
                document.getElementById('<%= ddlaward.ClientID %>').focus();
                return false;
            }
            debugger;
            var count = 0;
            var index = 0;
            //var ddlproject;

            var objgridview = document.getElementById('<%= Grdpossessiontaken.ClientID %>');
            //var schedule= $("#ContentPlaceHolder1_Grdpndeclaredvillages_ddlschedule").val();
            /*Get all the controls preent in gridview*/
            for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {
                /*Get the input control type*/
                var chknode = objgridview.getElementsByTagName("input")[i];

                /*Check weather checkbox is selected or not*/
                if (chknode != null && chknode.type == "checkbox") {
                    //count = count + 1;
                    
                    var checkone = document.getElementById('ContentPlaceHolder1_Grdpossessiontaken_CheckBox1_' + index);
                    var pnflag = document.getElementById('ContentPlaceHolder1_Grdpossessiontaken_hdnpaymentflag_' + index).value;
                   
                    if (pnflag == 'No' && checkone.checked == true) {
                            count = count + 1;
                            
                        }
                    
                        index = index + 1;
                }

            }
            if (count > 0)
            {

            }
            else
            {
                Message('Error', 'Please select atleast one record', 'error');
                return false;
            }
            //var checkone = document.getElementById('ContentPlaceHolder1_Grdpossessiontaken_CheckBox1_' + index);
            //var pnflag = document.getElementById('ContentPlaceHolder1_Grdpossessiontaken_hdnpaymentflag_' + index).value;
            //if (checkone.checked) {
            //    // var pnflag = $(this).closest('tr').find('[id*=hfStatus]').val();
            //    //var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
            //    if (pnflag == 'No' && checkone == false) {

            //        Message('Error', 'Please select atleast one record', 'error');
            //        return false;
            //    }
            //}
            /*Alert message if none of the checkboc is selected*/
            //if (count == 0) {
            //    Message('Error', 'Please select atleast one record', 'error');
            //    return false;
            //}

            //jQuery($("#ContentPlaceHolder1_Grdpossessiontaken").dataTable().fnGetNodes()).each(function () {
            //    var pnflag = $(this).closest('tr').find('[id*=hdnpaymentflag]').val();
            //    var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
            //    if (pnflag == 'No' && chkpn == true) {
            //        Message('Error', 'Please select atleast one record', 'error');
            //        return false;
            //    }
            //}

            var txtenquirydate = document.getElementById('<%= txtPossesiontakenDate.ClientID %>').value;
             if (txtenquirydate == "" || txtenquirydate == null) {
                 Message('Error', 'Please Select Possession Taken Date', 'error');
                 return false;
             }
             var fileTaken = document.getElementById('<%= filePosTaken.ClientID %>');
            if (fileTaken == "" || fileTaken == null || fileTaken == undefined || fileTaken.files.length == 0) {
                Message('Error', 'Please Upload the Possession Taken Certificate', 'error');
                $("#ContentPlaceHolder1_filePosTaken").val("");

                return false;
            }
            else if (fileTaken != null && fileTaken.files != null && fileTaken.files.length > 0 && typeof (fileTaken.files) != undefined) {

                if (fileTaken.files[0].type != "application/pdf") {

                    Message('Error', 'Please Upload the Possession Taken Certificate(.pdf file only)', 'error');
                    $("#ContentPlaceHolder1_filePosTaken").val("");
                    return false;
                }
            }
            var Name = document.getElementById('<%= txtName.ClientID %>').value;
            if (Name == "" || Name == null) {
                Message('Error', 'Please Enter Name', 'error');
                document.getElementById('<%= txtName.ClientID %>').focus();
                return false;
            }

            var Designation = document.getElementById('<%= txtdesignation.ClientID %>').value;
            if (Designation == "" || Designation == null) {
                Message('Error', 'Please Enter Designation', 'error');
                document.getElementById('<%= txtdesignation.ClientID %>').focus();
                return false;
            }



        }
    </script>
</asp:content>
