<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AwardEnquiryNotice.aspx.cs" Inherits="APRR.Views.AwardEnquiryNotice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
  
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
      <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
       <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <style>
        .alert-info table{margin:auto;}
        .alert-info label{margin-left:5px;}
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
 span.select2-selection {
            height: 36px !important;
        }


    </style>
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


                    <h5 style="text-align: center; font-size: 18px;">అవార్డు ఎంక్వయిరీ పబ్లిక్ నోటీసు </h5>
                    <h5 style="text-align: center; font-size: 15px;">(భూసేకరణ చట్టం 30/2013 లోని సెక్షన్ 21(1) ననుసరించి)</h5>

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
                                        <asp:ListItem Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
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
                        <label>DD Extent :</label>
                        <asp:Label runat="server" ID="lblDDExtent" CssClass="form-control dis"></asp:Label>

                    </div>
                    <div class="col-sm-3">
                        <label>Date of DD :</label>
                        <asp:Label runat="server" ID="lblDDDate" CssClass="form-control dis"></asp:Label>

                    </div>
                    <div class="col-sm-3">
                        <label>Land Parcel <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlMV" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMV_SelectedIndexChanged">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                            <asp:ListItem Value="1">Land Parcel</asp:ListItem>
                            <asp:ListItem Value="2">Group of Land Parcels</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label id="lblsurvery" runat="server" visible="false">Survey No <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlLandParcel" runat="server" CssClass="form-control select2">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                        <asp:ListBox ID="lstLandPacel" CssClass="Slect form-control" runat="server" SelectionMode="Multiple"></asp:ListBox>
                        <asp:TextBox ID="txtLandParcel" CssClass="form-control" runat="server"></asp:TextBox>

                    </div>

                </div>
                <div>

                    <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                        <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Enquiry Details</h5>
                    </div>

                    <div class="row">

                        <div class="col-sm-4">
                            <label><%--Enquiry Date of Objections --%>
                                Date of Enquiry  <span style="color: red;">*</span>:</label>
                            <asp:TextBox ID="txtenquirydate" runat="server" CssClass="form-control dtp" onkeypress="return false" MaxLength="50" AutoComplete="off"></asp:TextBox>
                        </div>

                        <div class="col-sm-4">
                            <label>Time <span style="color: red;">*</span>:</label>

                            <asp:DropDownList ID="ddlTime" runat="server" CssClass="form-control">
                                <%--<asp:ListItem Value="0" Text="Select"></asp:ListItem>
                                <asp:ListItem Value="1" Text="10:00 AM"></asp:ListItem>
                                <asp:ListItem Value="2" Text="11:00 AM"></asp:ListItem>
                                <asp:ListItem Value="3" Text="12:00 PM"></asp:ListItem>
                                <asp:ListItem Value="4" Text="01:00 PM"></asp:ListItem>
                                <asp:ListItem Value="5" Text="02:00 PM"></asp:ListItem>
                                <asp:ListItem Value="6" Text="03:00 PM"></asp:ListItem>
                                <asp:ListItem Value="7" Text="04:00 PM"></asp:ListItem>
                                <asp:ListItem Value="8" Text="05:00 PM"></asp:ListItem>
                                <asp:ListItem Value="9" Text="06:00 PM"></asp:ListItem>
                                <asp:ListItem Value="10" Text="07:00 PM"></asp:ListItem>
                                <asp:ListItem Value="11" Text="08:00 PM"></asp:ListItem>
                                <asp:ListItem Value="12" Text="09:00 PM"></asp:ListItem>--%>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-4">
                            <label>Place <span style="color: red;">*</span>:</label>

                            <asp:TextBox ID="txtplace" runat="server" CssClass="form-control" onkeyup="return AllowSpace(this.id)" AutoComplete="off" onkeypress="validateAlphabets()" MaxLength="75"></asp:TextBox>
                        </div>


                    </div>
                    <%-- <asp:UpdatePanel ID="up2" runat="server">
                        <ContentTemplate>--%>
                    <div class="row">
                        <div class="col-sm-4">
                            <label>Copy to <span style="color: red;">*</span>:</label>
                            <asp:TextBox ID="txtCopy" onkeyup="return AllowSpace(this.id)" AutoComplete="off" onkeypress="validateAlphabets()" CssClass="form-control" runat="server" MaxLength="75"></asp:TextBox>
                        </div>


                        <div class="col-sm-2">
                            <%--validateCopy--%>
                            <asp:Button ID="btnAdd" runat="server" Text="+ Add More" OnClientClick="return validateCopy();" OnClick="btnAdd_Click" Font-Bold="true" CssClass="btn btn-primary mt-2" Style="margin-top: 22px!important;" />

                        </div>

                    </div>

                    <div class="row">
                        <div class="col-sm-4">
                            <%--style="margin-top:0px;"--%>
                            <asp:ListBox ID="lstAdd" Visible="false" CssClass="form-control lstbox" Style="overflow: auto !important; height: auto;" SelectionMode="Multiple" runat="server"></asp:ListBox>

                        </div>
                        <div class="col-sm-8">  <%--Text="Generate Notice 21(1)"--%>
                            <asp:Button ID="btnGenerateNotice" runat="server" OnClick="btnGenerateNotice_Click" OnClientClick="return validatedata();" Text="Submit"  Font-Bold="true" CssClass="btn btn-primary gen" Style="float: right;" />
                        </div>
                    </div>
                    <%--</ContentTemplate>
                        <Triggers>
                            <asp:PostBackTrigger ControlID="btnAdd" />
                        </Triggers>
                    </asp:UpdatePanel>--%>
                </div>
                <%--OnClientClick="return validatedata();"--%>

                <%--<div class="col-mb-12 mb-5">
                    
                </div>--%>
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
            //startDate: "currentDate",
            startDate: "currentDate",
            minDate: 0,
            //minDate: date,
            // minDate: new Date(Cyear, Cmonth, Cdate),
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-0:+100",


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
        function validateCopy() {
            var Copy = document.getElementById('<%= txtCopy.ClientID %>').value;
            if (Copy == "" || Copy == null || Copy == undefined) {
                Message('Error', 'Please Enter Copy to', 'error');
                document.getElementById('<%= txtCopy.ClientID %>').focus();
                return false;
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
            var ddlMV = document.getElementById('<%= ddlMV.ClientID %>').value;
            if (ddlMV == "0" || ddlMV == null) {
                Message('Error', 'Please Select Land Parcel', 'error');
                document.getElementById('<%= ddlMV.ClientID %>').focus();
                return false;
            }
            else if (ddlMV != "" && ddlMV == "1") {

                var ddlLandParcel = document.getElementById('<%= ddlLandParcel.ClientID %>').value;
                if (ddlLandParcel == "00" || ddlLandParcel == null || ddlLandParcel == "") {
                    Message('Error', 'Please Select Survey No', 'error');
                    document.getElementById('<%= ddlLandParcel.ClientID %>').focus();
                    return false;
                }

            }

            else if (ddlMV != "" && ddlMV == "2") {
                var flag = false;
                var options = document.getElementById('<%= lstLandPacel.ClientID %>').options;
                for (var i = 0; i < options.length; i++) {
                    if (options[i].selected == true) {
                        flag = true;
                    }
                }
                if (flag == false) {
                    Message('Error', 'Please Select at least one Survey No', 'error');
                    return false;
                }
            }
            var txtenquirydate = document.getElementById('<%= txtenquirydate.ClientID %>').value;
            if (txtenquirydate == "" || txtenquirydate == null) {
                Message('Error', 'Please Select Date of Enquiry', 'error');
                return false;
            }
            var Time = document.getElementById('<%= ddlTime.ClientID %>').value;
            if (Time == "0" || Time == null) {
                Message('Error', 'Please Select Time', 'error');
                document.getElementById('<%= ddlTime.ClientID %>').focus();
                return false;
            }

            var textplace = document.getElementById('<%= txtplace.ClientID %>').value;
            if (textplace == "" || textplace == null) {
                Message('Error', 'Please Enter Place', 'error');
                document.getElementById('<%= txtplace.ClientID %>').focus();
                return false;
            }

            var listbox = $('#ContentPlaceHolder1_lstAdd').length;
            if (listbox == "0") {
                Message('Error', 'Please Enter Copy to and Click Add More', 'error');
                document.getElementById('<%= txtCopy.ClientID %>').focus();
                return false;
            }

        }
    </script>
</asp:Content>
