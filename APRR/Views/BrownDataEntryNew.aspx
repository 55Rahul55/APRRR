<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataEntryNew.aspx.cs" Inherits="APRR.Views.BrownDataEntryNew" EnableEventValidation="false" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .rbl input[type="radio"] {
            margin-left: 10px;
            margin-right: 5px;
        }


        .graybg {
            background: whitesmoke;
            padding: 10px;
            border: 1px solid #ddd;
        }
    </style>

    <style type="text/css">
        .nav-justified {
            background: #074a86 !important;
        }

            .nav-justified li a {
                color: #fff !important;
            }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        .nav-justified .nav-item, .nav-justified > .nav-link {
            border-right: 1px solid #fff !important;
        }
    </style>

    <style type="text/css">
        .nav-justified, .btn-group-justified a.btn-primary {
            /*background: #074a86 !important;*/
        }

        .btn-group-justified a.btn-primary, .btn-group-justified input {
            border-radius: 0px !important;
            border-color: transparent !important;
        }

            /*.btn-group-justified input {
            background-color: #216599;
            margin-right: 5px;
            border-top-left-radius: 4px !important;
            border-top-right-radius: 4px !important;
        }*/
            .btn-group-justified input[type="submit"] {
                background-color: #216599;
                margin-right: 0px;
                border-radius: 15px 15px 0px 0px !important;
                min-width: 200px;
                border: 0px solid #fff !important;
                outline: none !important;
            }

        #ContentPlaceHolder1_divDD,
        #ContentPlaceHolder1_divPN,
        #ContentPlaceHolder1_divAward {
            /*border: 2px solid #064372 !important;*/
            box-shadow: 0px 2px 7px #a39f9f;
            padding: 10px;
            border-radius: 4px !important;
            margin-bottom: 15px;
        }

        .btn-group-justified a.btn-primary.active {
            background: #0f63ad !important;
        }


        .nav-justified li a {
            color: #fff !important;
        }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        /*[type=button]:not(:disabled), [type=reset]:not(:disabled),*/ [type=submit]:not(:disabled) /*, button:not(:disabled)*/ {
            border: 1px solid #fff !important;
        }

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }
    </style>

    
    <script>

        function validatedata() {

            var projectCategory = $('#<%= ddlprojectc.ClientID %>').val();
            if (projectCategory == "0" || projectCategory == undefined || projectCategory == null) {
                Message('Error', 'Please Select Project Category', 'error');
                $("#ddlprojectc").val("");
                return false;
            }
            var projectsubCategory = $('#<%= ddlsubc.ClientID %>').val();
            if (projectCategory == "2") {
                if (projectsubCategory == "0" || projectsubCategory == undefined || projectsubCategory == null) {
                    Message('Error', 'Please Select Project Sub Category', 'error');
                    $("#ddlsubc").val("");
                    return false;
                }
            }


            if (document.getElementById('<%= txtAgentname.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the Agency / Department', 'error');
                document.getElementById('<%= txtAgentname.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtprojectName.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the Project', 'error');
                document.getElementById('<%= txtprojectName.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlDept.ClientID %>').value == "0") {
                Message('Error', 'Please Select Department Type', 'error');
                document.getElementById('<%= ddlDept.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlDept.ClientID %>').value == "4") {
                if (document.getElementById('<%= txtDeptCategory.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Department Category', 'error');
                    document.getElementById('<%= txtDeptCategory.ClientID %>').focus();
                    return false;
                }
            }
            else {
                if (document.getElementById('<%= ddlDeptCat.ClientID %>').value == "0") {
                    Message('Error', 'Please Select Department Category', 'error');
                    document.getElementById('<%= ddlDeptCat.ClientID %>').focus();
                    return false;
                }
            }
            if (document.getElementById('<%= txtName.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the Authorized Person', 'error');
                document.getElementById('<%= txtName.ClientID %>').focus();
                return false;
            }

            debugger;



            if (document.getElementById('<%= ddlDistrict.ClientID %>').value == "0") {
                Message('Error', 'Please Select District', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                return false;
            }

            if (document.getElementById('<%= ddlmandal.ClientID %>').value == "0") {
                Message('Error', 'Please Select Mandal', 'error');
                document.getElementById('<%= ddlmandal.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlvillage.ClientID %>').value == "0") {
                Message('Error', 'Please Select Village/Town', 'error');
                document.getElementById('<%= ddlvillage.ClientID %>').focus();
                return false;
            }
              var v=$("#<%=rdsia.ClientID %> input:checked").length;
            if (v == 0) {
                Message('Error', 'Please Select Whether the SIA is Exempted or Not Exempted', 'error');
                return false;
            }
              var FileExeemption = document.getElementById('<%= FileExeemption.ClientID %>');
            if (FileExeemption.value == "" || FileExeemption.value == null) {
                Message('Error', 'Please Upload Exemption Copy', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
             
                return false;
                }
                else if (FileExeemption != null && FileExeemption.files != null && FileExeemption.files.length > 0 && typeof (FileExeemption.files) != undefined) {
                    if (FileExeemption.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                }

              var pv=$("#<%=rdsplcoll.ClientID %> input:checked").length;
            if (pv == 0) {
                Message('Error', 'Please Select Whether any Spl.Collector is notified for the Project', 'error');
                return false;
            }
            if ($("#<%=rdsplcoll.ClientID %> input:checked").val() == "Y") {
  if (document.getElementById('<%= txtgonumber.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Details of Notification or GO Number', 'error');
            document.getElementById('<%= txtgonumber.ClientID %>').focus();
            return false;
               }
            if (document.getElementById('<%= txtgodate.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notification or GO Date', 'error');
            document.getElementById('<%= txtgodate.ClientID %>').focus();
            return false;
            }
            var filego = document.getElementById('<%= filego.ClientID %>');
            if (filego.value == "" || filego.value == null) {
                Message('Error', 'Please Upload Notification or GO ', 'error');
                document.getElementById('<%= filego.ClientID %>').focus();
             
                return false;
                }
            else if (filego != null && filego.files != null && filego.files.length > 0 && typeof (filego.files) != undefined) {
                if (filego.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
             if (document.getElementById('<%= txtsplcollname.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Name of the Collector', 'error');
            document.getElementById('<%= txtsplcollname.ClientID %>').focus();
            return false;
             }
             if (document.getElementById('<%= txtphonenumber.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Phone Number', 'error');
            document.getElementById('<%= txtphonenumber.ClientID %>').focus();
            return false;
               }
                 var secMobile = document.getElementById('<%= txtphonenumber.ClientID %>').value;
        if (document.getElementById('<%= txtphonenumber.ClientID %>').value != "") {
            if (document.getElementById('<%= txtphonenumber.ClientID %>').value.length < 10) {
                Message('Error', 'Mobile Number contains atleast 10 digits', 'error');
              document.getElementById('<%= txtphonenumber.ClientID %>').value = "";
                document.getElementById('<%= txtphonenumber.ClientID %>').focus();
                return false;
            }
            if (!(secMobile.charAt(0) == "9" || secMobile.charAt(0) == "8" || secMobile.charAt(0) == "7" || secMobile.charAt(0) == "6")) {

                Message('Error', 'Mobile Number Starts with 6 or 7 or 8 or 9 only', 'error');
                document.getElementById('<%= txtphonenumber.ClientID %>').value = "";
               document.getElementById('<%= txtphonenumber.ClientID %>').focus();
                return false;
            }
        }
              
              if (document.getElementById('<%= txtEmailID.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Email-ID', 'error');
            document.getElementById('<%= txtEmailID.ClientID %>').focus();
            return false;
               }
               var secemail = document.getElementById('<%= txtEmailID.ClientID %>');
        var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;

        if (secemail.value != "" && !filter.test(secemail.value)) {
            Message('Error', 'Please Enter Valid E-mail ID', 'error');
            document.getElementById('<%= txtEmailID.ClientID %>').value = "";
                email.focus();
                return false;
            }
            }
              
            return true;
            //var GovtDepartment = $("#ddldepartment").val();
            //if (GovtDepartment == "0" || GovtDepartment == undefined || GovtDepartment == null) {
            //    Message('Error', 'Please Select Department', 'error');
            //    $("#ddldepartment").val("");
            //    return false;
            //}






        }

    </script>



</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappid" runat="server" />
    <asp:HiddenField ID="hfSignEnable" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading">Project Details for Brown Data Entry </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>



                <div class="row">

                    <div class="col-sm-4">
                        <label class="formlabel">Project Category <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlprojectc" runat="server" CssClass="form-control" Style="font-size: 15px">

                            <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Irrigation Projects"></asp:ListItem>
                            <asp:ListItem Value="2" Text="Non-Irrigation Projects"></asp:ListItem>
                        </asp:DropDownList>

                    </div>
                    <div class="col-xs-12 col-sm-4" runat="server" id="divsbuc" style="display: none;">
                        <label class="formlabel">Sub Category <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlsubc" runat="server" CssClass="form-control" Style="font-size: 15px">

                            <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                            <asp:ListItem Value="1" Text="State Infrastrecture Project"></asp:ListItem>
                            <asp:ListItem Value="2" Text="National Highways"></asp:ListItem>
                            <asp:ListItem Value="3" Text="Railways"></asp:ListItem>
                            <asp:ListItem Value="4" Text="Industries"></asp:ListItem>
                            <asp:ListItem Value="5" Text="Energy Projects"></asp:ListItem>
                            <asp:ListItem Value="6" Text="SEZ"></asp:ListItem>
                            <asp:ListItem Value="7" Text="Others"></asp:ListItem>
                        </asp:DropDownList>

                    </div>

                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Name of  the Agency / Department <span style="color: red">*</span> :</label>
                        <asp:TextBox ID="txtAgentname" runat="server" CssClass="form-control" MaxLength="75"
                            Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                    </div>

                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Name of the Project <span style="color: red">*</span> :</label>
                        <asp:TextBox ID="txtprojectName" runat="server" CssClass="form-control" MaxLength="75"
                            Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)">
                        </asp:TextBox>
                    </div>

                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Department Type <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-control" Style="font-size: 15px">
                            <%-- OnSelectedIndexChanged="ddlDept_SelectedIndexChanged" AutoPostBack="true"
                                                          <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>--%>
                        </asp:DropDownList>

                    </div>

                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Department Category <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlDeptCat" runat="server" CssClass="form-control" Style="font-size: 15px">
                            <%-- <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>--%>
                        </asp:DropDownList>
                        <asp:TextBox ID="txtDeptCategory" runat="server" CssClass="form-control" MaxLength="25"
                            Autocomplete="off" onkeypress="validateAlphabetsforName()"
                            onkeyup="return AllowSpace(this.id)"
                            Style="display: none;"></asp:TextBox>
                        <asp:HiddenField ID="hdnDept" runat="server" />
                        <asp:HiddenField ID="hdnDeptCategory" runat="server" />
                    </div>

                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Name of the Authorized Person <span style="color: red">*</span> :</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="25"
                            Autocomplete="off" onkeypress="validateAlphabetsforName()" onkeyup="return AllowSpace(this.id)">

                        </asp:TextBox>
                    </div>











                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">District <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" Style="font-size: 15px">
                            <%--  OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged" AutoPostBack="true"--%>
                        </asp:DropDownList>
                    </div>
                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Mandal <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlmandal" runat="server" CssClass="form-control" Style="font-size: 15px">
                            <%--   OnSelectedIndexChanged="ddlmandal_SelectedIndexChanged" AutoPostBack="true"--%>
                        </asp:DropDownList>
                        <asp:HiddenField ID="hdnDistrict" runat="server" />
                        <asp:HiddenField ID="hdnmandal" runat="server" />
                        <asp:HiddenField ID="hdnvillage" runat="server" />
                    </div>
                    <div class="col-xs-12 col-sm-4">
                        <label class="formlabel">Village / Town <span style="color: red">*</span> :</label>
                        <asp:DropDownList ID="ddlvillage" runat="server" CssClass="form-control" Style="font-size: 15px">
                        </asp:DropDownList>

                    </div>

                </div>







                <div id="divDetails" runat="server">
                    <asp:UpdatePanel ID="up1" runat="server">
                        <ContentTemplate>

                            <h6 class="text-center formmainheading" style="margin: 5px;">SIA Exemption or Not Exemption</h6>

                            <div class="row">
                                <div class="col-sm-4">
                                    <label>Specify Whether the SIA is Exempted or Not Exempted <span style="color: red">*</span>:</label>
                                    <asp:RadioButtonList ID="rdsia" runat="server" CssClass="form-control"  RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" style="margin-right: 20px;">SIA Exempted</asp:ListItem>
                                        <asp:ListItem Value="2">SIA Not Exempted</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                                <div class="col-sm-4" id="divSIA" runat="server">
                                    <label>Upload Copy <span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />

                                </div>

                            </div>






                            <div id="divSPCol" runat="server">

                                <h6 class="text-center formmainheading" style="margin: 5px;">Appointment of Spl. Collector</h6>
                                <div class="row">

                                    <div class="col-sm-4">
                                        <label>Whether any Spl.Collector is notified for the Project <span style="color: red">*</span>:</label>
                                        <asp:RadioButtonList ID="rdsplcoll" runat="server" CssClass="form-control m-0" RepeatDirection="Horizontal">

                                            <asp:ListItem Value="Y" Selected="True">Yes</asp:ListItem>
                                            <asp:ListItem Value="N" >No</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>


                                


                                </div>
                                <div id="divsplcoll" runat="server">


                                    <div class="row">
                                            <div class="col-sm-4">
                                        <label>If Yes Details of Notification or GO Number <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtgonumber" runat="server" CssClass="form-control m-0" MaxLength="20"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Notification or GO Date <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtgodate" runat="server" CssClass="form-control dtp m-0" ></asp:TextBox>
                                    </div>
                                        <div class="col-sm-4">
                                            <label>Upload Notification or GO <span style="color: red">*</span>:</label>
                                            <asp:FileUpload ID="filego" CssClass="form-control m-0" runat="server" AutoComplete="off" onkeypress="return false;"/>
                                        </div>
                                      

                                    </div>


                                    <h4>
                                        <label class="formlabel"><b>Enter the Details of Spl.Collector:</b></label></h4>

                                    <div class="row">

                                        <div class="col-sm-4">
                                            <label>Name of the Collector <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtsplcollname" runat="server" CssClass="form-control m-0" MaxLength="75" onkeypress="javascript:return OnlyAlphabets(event)"></asp:TextBox>
                                        </div>
                                        <div class="col-sm-4">
                                            <label>Phone Number <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtphonenumber" runat="server" CssClass="form-control m-0" MaxLength="10" onkeypress="javascript:return isNumber(event);"></asp:TextBox>
                                        </div>
                                        <div class="col-sm-4">
                                            <label>Email-ID <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control m-0" MaxLength="75"></asp:TextBox>
                                        </div>

                                    </div>
                                    <br />
                                    



                                </div>
                                <div class="row">
                                        <div>

                                            <span style="float: right;">
                                                <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" OnClientClick="return validatedata()" Text="Submit" OnClick="btnSubmit_Click"  />

                                                <asp:Button ID="btnClear" runat="server" CssClass="btn btn-primary"  Text="Clear" OnClick="btnClear_Click"   />

                                            </span>


                                        </div>

                                    </div>
                            </div>



                        </ContentTemplate>
                        <Triggers>
                            <asp:PostBackTrigger ControlID="btnSubmit" />
                            <%--<asp:PostBackTrigger ControlID="btnSubmitPN" />
                        <asp:PostBackTrigger ControlID="rdsia" />--%>
                        </Triggers>
                    </asp:UpdatePanel>


                </div>












            </div>
        </div>

    </section>

    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="CustomJS/ValidateToken.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>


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
      


    </script>
    <script type="text/javascript">

    function validateAlphabets() {
        var ch = String.fromCharCode(event.keyCode);
        var filter = /[A-Za-z ]/;
        if (!filter.test(ch)) {
            event.returnValue = false;
        }
    }

    function validateAlphabetsforName() {
        var ch = String.fromCharCode(event.keyCode);
        var filter = /[A-Z a-z.]/;
        if (!filter.test(ch)) {
            event.returnValue = false;
        }
    }

    function AllowSpace(txt) {
        var txtbx = txt;
        var amount = document.getElementById('' + txtbx + '').value;
        var de1 = amount.charAt(0);
        // var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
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

</script>
    <script>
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
    </script>
    <script>
        $(function () {
           
              $('#<%= rdsplcoll.ClientID %> input').change(function () {
            if ($(this).val() === 'Y') {
             
                $('#<%= divsplcoll.ClientID %>').css("display", "block");
            }
            else {
               
                 $('#<%= divsplcoll.ClientID %>').css("display", "none");
            }
        });
            $('#ContentPlaceHolder1_ddlprojectc').change(function () {
                debugger;
                var projectcategory = $('#ContentPlaceHolder1_ddlprojectc').val();
                // $('#txtDeptCategory').css("display", "none");
                if (projectcategory == "2") {

                    //$('#txtDeptCategory').css("display", "block");
                    $('#ContentPlaceHolder1_divsbuc').css("display", "block");
                }

                else {
                    //$('#txtDeptCategory').val("");
                    //$('#txtDeptCategory').css("display", "none");
                    $('#ContentPlaceHolder1_divsbuc').css("display", "none");
                  


                }


            });


            $("#ContentPlaceHolder1_ddlDept").on("change", function () {
                if ($(this).val() !== "0") {
                    var DepartmentId = $(this).val();
                    var post_data = JSON.stringify({ "DepartmentId": $("#ContentPlaceHolder1_ddlDept option:selected").val() });
                    $.ajax({
                        type: "POST",
                        url: "User_Registration.aspx/GetDeptCategory",
                        dataType: "json",
                        data: post_data,
                        contentType: "application/json",
                        success: function (res) {
                            $("#ContentPlaceHolder1_ddlDeptCat").empty();
                            $("#ContentPlaceHolder1_ddlDeptCat").append($("<option value='0'>--Select--</option>"));
                            $("#ContentPlaceHolder1_hdnDept").val(DepartmentId);

                            $.each(res.d, function () {

                                //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                                $("#ContentPlaceHolder1_ddlDeptCat").append($("<option></option>").val(this['Value']).html(this['Text']));
                            })
                        }
                    });

                }
                else {

                    $("#ContentPlaceHolder1_ddlDeptCat").empty();
                    $("#ContentPlaceHolder1_ddlDeptCat").append($("<option value='0'>--Select--</option>"));
                }

            });


            $("#ContentPlaceHolder1_ddlDeptCat").on("change", function () {

                if ($(this).val() !== "0") {
                    var vid = $(this).val();

                    $("#ContentPlaceHolder1_hdnDeptCategory").val(vid);

                }
                else {

                }

            });


            $("#ContentPlaceHolder1_ddlDistrict").on("change", function () {

                if ($(this).val() !== "0") {
                    var did = $(this).val();
                    var post_data = JSON.stringify({ "did": $("#ContentPlaceHolder1_ddlDistrict option:selected").val() });
                    $.ajax({
                        type: "POST",
                        url: "User_Registration.aspx/GetMandals",
                        dataType: "json",
                        data: post_data,
                        contentType: "application/json",
                        success: function (res) {
                            $("#ContentPlaceHolder1_ddlmandal").empty();
                            $("#ContentPlaceHolder1_ddlmandal").append($("<option value='0'>--Select--</option>"));

                            $("#ContentPlaceHolder1_hdnDistrict").val(did);

                            $.each(res.d, function () {

                                //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                                $("#ContentPlaceHolder1_ddlmandal").append($("<option></option>").val(this['Value']).html(this['Text']));
                            })
                        }
                    });

                }
                else {
                    $("#ContentPlaceHolder1_ddlvillage").empty();
                    $("#ContentPlaceHolder1_ddlvillage").append($("<option value='0'>--Select--</option>"));
                    $("#ContentPlaceHolder1_ddlmandal").empty();
                    $("#ddlmandal").append($("<option value='0'>--Select--</option>"));
                }

            });

            $("#ContentPlaceHolder1_ddlmandal").on("change", function () {

                if ($(this).val() !== "0") {
                    var mid = $(this).val();
                    var post_data = JSON.stringify({ "did": $("#ContentPlaceHolder1_ddlDistrict option:selected").val(), "mid": $("#ContentPlaceHolder1_ddlmandal option:selected").val() });
                    console.log(post_data);
                    $.ajax({
                        type: "POST",
                        url: "User_Registration.aspx/GetVillage",
                        dataType: "json",
                        data: post_data,
                        contentType: "application/json",
                        success: function (res) {
                            $("#ContentPlaceHolder1_ddlvillage").empty();
                            $("#ContentPlaceHolder1_ddlvillage").append($("<option value='0'>--Select--</option>"));
                            console.log(res.d);
                            $("#ContentPlaceHolder1_hdnmandal").val(mid);
                            $.each(res.d, function (data, value) {
                                //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                                $("#ContentPlaceHolder1_ddlvillage").append($("<option></option>").val(this['Value']).html(this['Text']));
                            })
                        }
                    });

                }
                else {
                    $("#ContentPlaceHolder1_ddlvillage").empty();
                    $("#ContentPlaceHolder1_ddlvillage").append($("<option value='0'>--Select--</option>"));
                }

            });

            $("#ContentPlaceHolder1_ddlvillage").on("change", function () {

                if ($(this).val() !== "0") {
                    var vid = $(this).val();

                    $("#ContentPlaceHolder1_hdnvillage").val(vid);

                }
                else {

                }

            });

        })
    </script>



</asp:Content>
