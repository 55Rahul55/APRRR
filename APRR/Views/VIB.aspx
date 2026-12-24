<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="VIB.aspx.cs" Inherits="APRR.Views.VIB" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>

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

        @media(max-width:420px) {
            #ContentPlaceHolder1_btnAdd {
                margin: 5px 0px !important;
                width: 100% !important;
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
            color: #000;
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

    <%--<script type="text/javascript">


        
        window.onload = function () {

            debugger;

            var div = document.getElementById("lstAdddiv");
            var div_position = document.getElementById("div_position");
            var position = parseInt('<%=Request.Form["div_position"] %>');
            if (isNaN(position)) {
                position = 0;
            }
            div.scrollTop = position;
            div.onscroll = function () {
                div_position.value = div.scrollTop;
            };
        };

        $(document).ready(function () {

            // Check if the localstorage has values on page load, if yes, set the scroll left for the wrapper div

            var gridScrollPos = localStorage.getItem("GridScrollPosition"),

            $grid = $("#lstAdddiv");

            gridScrollPos && $grid.scrollLeft(gridScrollPos);

            //Bind the Scroll event to the grid to capture the scroll position and store it in localstorage

            $grid.on('scroll', function () {

                localStorage.setItem("GridScrollPosition", $(this).scrollLeft());

            });

        });
    </script>--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfDatePN" runat="server" />
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Form No.VI(B) </h5>

                    <br />
                    <h5 style="text-align: center; font-size: 15px;">[Under section 15(2) of the Act read with Rule 21]</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">
                        <span class="auto-style1">NOTICE</span>

                    </h5>

                </div>
                <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-4" style="padding: 0px 23px">
                        <div class="alert alert-info p-2 mx-auto">
                            <asp:RadioButtonList ID="rbtnlstAGNonAG" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" runat="server" AutoPostBack="true" RepeatDirection="Horizontal">
                                <asp:ListItem Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <%--  Selected="True"--%>
                            <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlprojectname" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlprojectname_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlreqNo" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlreqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN ID <span style="color: red; font-weight: bold">*</span>:</label>
                                <asp:DropDownList ID="ddlpnid" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlpnid_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN Extent :</label>
                                <asp:Label runat="server" ID="lblextent" CssClass="form-control dis"></asp:Label>

                            </div>

                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlreqNo" />
                        <asp:PostBackTrigger ControlID="ddlpnid" />
                    </Triggers>
                </asp:UpdatePanel>
                <div class="row">


                    <div class="col-sm-3">
                        <label>Date of PN :</label>
                        <asp:Label runat="server" ID="lbldate" CssClass="form-control dis"></asp:Label>

                    </div>
                    <div class="col-sm-3">
                        <label>No Of Days :</label>
                        <asp:Label runat="server" ID="lblCountDays" CssClass="form-control dis"></asp:Label>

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
                            <asp:ListItem Value="00">Select</asp:ListItem>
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
                            <label> Date of Enquiry <span style="color: red;">*</span>:</label>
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

                            <asp:TextBox ID="txtplace" runat="server" CssClass="form-control" onkeyup="return AllowSpace(this.id)" AutoComplete="off"  MaxLength="75"></asp:TextBox>
                        </div>


                    </div>
                    <div class="row">
                        <div class="col-sm-4">
                            <label>Copy to <span style="color: red;">*</span>:</label>
                            <asp:TextBox ID="txtCopy" onkeyup="return AllowSpace(this.id)" AutoComplete="off" onkeypress="validateAlphabets()" CssClass="form-control" runat="server" MaxLength="75"></asp:TextBox>
                        </div>
                        <div class="col-sm-2">
                            <asp:Button ID="btnAdd" runat="server" Text="+ Add More" OnClick="btnAdd_Click" OnClientClick="return validateCopy();" Font-Bold="true" Style="margin-top: 22px" CssClass="btn btn-primary" />

                        </div>
                        <div class="col-sm-6">
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-sm-4">
                            <%--style="margin-top:0px;"--%>
                            <asp:ListBox ID="lstAdd" Visible="false" Style="overflow: auto !important; height: auto;" CssClass="Select form-control lstbox" SelectionMode="Multiple" runat="server"></asp:ListBox>

                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-12 mb-mr" style="float: right">
                            <%--Text="Generate Notice VI(B)"--%>
                            <div class="">
                                <asp:Button ID="btngeneratenotice" runat="server" Text="Submit" Font-Bold="true" OnClientClick="return validatedata();" CssClass="btn btn-primary gen" OnClick="btngeneratenotice_Click" Style="float: right;" />
                                <%--margin-top: 46px;--%>
                            </div>
                        </div>
                    </div>
                </div>

            </div>

        </div>
        </div>
    </section>
    <%--<script type="text/javascript">
        $(document).ready(function () {
            var xPos, yPos;
            var prm = Sys.WebForms.PageRequestManager.getInstance();

            function BeginRequestHandler(sender, args) {
                if ($get('lstAdd') !== null) {
                    // Get X and Y positions of scrollbar before the partial postback
                    xPos = $get('lstAdd').scrollLeft;
                    yPos = $get('lstAdd').scrollTop;
                }
            }

            function EndRequestHandler(sender, args) {
                if ($get('lstAdd') !== null) {
                    // Set X and Y positions back to the scrollbar after the partial postback
                    $get('lstAdd').scrollLeft = xPos;
                    $get('lstAdd').scrollTop = yPos;
                }
            }

            prm.add_beginRequest(BeginRequestHandler);
            prm.add_endRequest(EndRequestHandler);
        });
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
        var Cmonth = date.getMonth();
        var Cdate = date.getDate();
        var Cyear = date.getFullYear();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            //startDate: "currentDate",
            startDate: "currentDate",
            //minDate: 0,
            //minDate: date,
            // minDate: new Date(Cyear, Cmonth, Cdate),
            dateFormat: "dd/mm/yy",
            autoclose: true,
            minDate: 0,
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
            var ddlprojectname = document.getElementById('<%= ddlprojectname.ClientID %>').value;
            if (ddlprojectname == "00" || ddlprojectname == null) {
                Message('Error', 'Please Select Project Name ', 'error');
                document.getElementById('<%= ddlprojectname.ClientID %>').focus();
                return false;
            }
            var ddlprojectid = document.getElementById('<%= ddlreqNo.ClientID %>').value;
            if (ddlprojectid == "00" || ddlprojectid == null) {
                Message('Error', 'Please Select Requisition No. ', 'error');
                document.getElementById('<%= ddlreqNo.ClientID %>').focus();
                return false;
            }
            var ddlpnid = document.getElementById('<%= ddlpnid.ClientID %>').value;
            if (ddlpnid == "00" || ddlpnid == null) {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlpnid.ClientID %>').focus();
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
                Message('Error', 'Please Select Enquiry Date of objections', 'error');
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
            //    var d = new Date,
            //dformat = [(d.getMonth() + 1).padLeft(),
            //            d.getDate().padLeft(),
            //            d.getFullYear()].join('/');
            //    var DateOfPN = $('#ContentPlaceHolder1_hfDatePN').val(); //txtDate
            //    var Today = dformat;
            //    var convertDateOfPN = DateOfPN.split("/").reverse().join("");
            //    var convertedToday = Today.split("/").reverse().join("");
            //    if (convertDateOfPN > convertedToday) {
            //        Message('Error', 'Please Select "To Date" Should  be Greater than "From Date"', 'error');

            //        return false;
            //    }
            //    else {
            //        Message('Success', 'Please Select "To Date" Should  be Greater than "From Date"', 'success');
            //    }


        }
    </script>
</asp:Content>
