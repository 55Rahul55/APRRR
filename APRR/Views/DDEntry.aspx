<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="DDEntry.aspx.cs" Inherits="APRR.Views.DDEntry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />

  
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
      <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
       <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>


    
    <%--caledar code--%>
    <style>
        .form6 .input-group-text{
            border-radius:5px 0px 0px 5px;
            line-height:24px;
        }
        .form6 input{
            border-radius:0px 5px 5px 0px;
        }
        .datepicker {
            z-index: 9999;
        }
        .display {
            display: block;
        }

        .disable-click {
            pointer-events: none;
        }

        .form-control {
            margin-bottom: 20px;
        }



        label {
            font-weight: 600;
            font-size: 15px;
        }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 5px;
        }

        .copyright {
            position: relative !important;
            bottom: 0;
        }

        .card-style1 .text1 {
            margin-top: 20px;
        }
    </style>

    <style>
        /*.ajax__calendar_days*/
        .ajax_calendar_container {
            position: absolute !important;
            display: block;
            position: fixed !important;
        }

        .ajax__calendar.ajax_calendar_container {
            z-index: 100 !important;
            display: none;
            position: fixed !important;
        }

        .ajax__calendar_body {
            height: 200px !important;
        }

        .main-content {
            overflow: visible !important;
        }

        .ajax__calendar_dayname {
            width: 5px !important;
        }


        .ajax__calendar_container {
            width: 100% !important;
        }
        /*all days*/
        .ajax__calendar {
            width: 20% !important;
        }

        .ajax__calendar_body {
            width: 100% !important;
        }

        /*.ajax__calendar_container TABLE {
            width: 100% !important;
        }*/

        .ajax__calendar_days {
            width: 80% !important;
        }

        .auto-style1 {
            text-decoration: underline;
        }
    </style>

    <script type="text/javascript">
        function validatedata() {
           <%-- if (document.getElementById('<%= txtRCNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter RCNO', 'error');
                document.getElementById('<%= txtRCNo.ClientID %>').focus();
                return false;
            }--%>
            if (document.getElementById('<%= txtDate.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtDate.ClientID %>').focus();
                return false;
            }
          
              if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00" || document.getElementById('<%= ddlProjectName.ClientID %>').value =="") {
                  Message('Error', 'Please select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= ddlappno.ClientID %>').value == "00" || document.getElementById('<%= ddlappno.ClientID %>').value == "") {
                  Message('Error', 'Please select Requisition No.', 'error');
                document.getElementById('<%= ddlappno.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= ddlpn.ClientID %>').value == "00" || document.getElementById('<%= ddlpn.ClientID %>').value == "") {
                  Message('Error', 'Please enter PN No.', 'error');
                document.getElementById('<%= ddlpn.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtPurpose.ClientID %>').value == "") {
                Message('Error', 'Please enter Purpose of Land Acquisition', 'error');
                document.getElementById('<%= txtPurpose.ClientID %>').focus();
                return false;
            }
            return true;
        }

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
            var filter = /[A-Za-z.]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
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

    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container" style="border: 2px solid; page-break-after: always!important;margin-top: 60px;">
        <div id="divpdfprint" style="background-color: White; ">
            <asp:HiddenField ID="hdnPid" runat="server" />
            <asp:HiddenField ID="hdnDid" runat="server" />
               <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
              <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
            <div class="container" style="border: 1px; border-color: black; padding: 0; page-break-after: always!important;">
                 <div style="border: 1px; border-color: black;">
                    <div class="row">

                        <div class="clearfix">

                            <div class="col-md-12">
                                <div class="mb-2 text-center">
                                    <br />
                                    <h5>Form No-VII</h5>
                                    <h5>[Under Section-19 (1) of the Act Read with</h5>
                                    <h5>Sub Rule (1) of Rule 25]</h5>
                                    <h5 class="fw-bold mt-30">Declaration</h5>
                                    <%--<h5 style="text-align: center; font-size: 20px;">Form No-VII 
                                        [Under Section-19 (1) of the Act Read with
                                        <br />
                                        Sub Rule (1) of Rule 25]</h5>
                                        <br />
                                        <h5 style="text-align: center; font-size: 20px;" class="auto-style1">Declaration</h5>--%>
                                </div>
                            </div>
                        </div>
                    </div>
                    <%--First Row--%>
                    <div class="col-md-10 mx-auto">
                    <div class="d-flex justify-content-between p-2 form6">
                        <div class="col-md-3">
                         <%--   <div class="d-flex align-items-center">
                                <span class="input-group-text"> <label>RC No .<span style="color: red"> * </span> :</label></span>
                                <asp:TextBox ID="txtRCNo" runat="server" CssClass="form-control" AutoComplete="off"
                                    onkeypress="onlyNum()" onkeyup="return AllowSpace(this.id)" style="margin: 0px;">
                                </asp:TextBox>
                            </div>--%>
                        </div>
                        <div class="col-md-3">
                            <div class="d-flex align-items-center">
                                <span class="input-group-text"><label>Date<span style="color: red"> *</span> :</label></span>
                                <asp:TextBox ID="txtDate" runat="server"
                                    CssClass="form-control" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;">
                                </asp:TextBox>
                            </div>
                        </div>
                    </div>
                        </div>
                    <br />
              <div class="container">
                    <div class="col-md-11 mx-auto">
                  
                          <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Name of the Project</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>

                            <div class="col-sm-6">
                                <asp:DropDownList ID="ddlProjectName" runat="server"  CssClass="form-control"  AutoPostBack="true"  OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged"></asp:DropDownList>
                           
                            </div>
                        </div>
                          <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Requisition No.</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>
                            <div class="col-sm-6">
                                <asp:DropDownList ID="ddlappno" runat="server"  CssClass="form-control"  AutoPostBack="true" OnSelectedIndexChanged="ddlappno_SelectedIndexChanged"></asp:DropDownList>
                             
                            </div>
                        </div>
                          <div class="row">
                            <div class="col-sm-6">
                                <label><strong>PN No.</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>
                            <div class="col-sm-6">
                                <asp:DropDownList ID="ddlpn" runat="server"  CssClass="form-control"  AutoPostBack="true" OnSelectedIndexChanged="ddlpn_SelectedIndexChanged"></asp:DropDownList>
                             
                            </div>
                        </div>
                        <asp:Panel ID="pnlform" runat="server"  Visible="false">
                               <div class="row">
                        <div class="col-sm-6">
                            <label>
                                Purpose of land Acquisition
                                <span style="color: red">*</span> :
                            </label>
                            <strong>&nbsp;
                            </strong>
                        </div>
                        <div class="col-sm-6">
                          
                            <asp:TextBox ID="txtPurpose" TextMode="MultiLine" onkeypress="validateAlphabets()" Rows="1" Autocomplete="off" runat="server" CssClass="form-control" MaxLength="500"></asp:TextBox>
                        </div>
                              </div>
                        <div class="row">
                        <div class="text-center">
                            <asp:Button ID="btnGenerate" runat="server" class="btn btn-primary"  OnClientClick="return validatedata();" OnClick="btnGenerate_Click" Text="Proceed for DD Generation" />
                         <asp:Button ID="btnnext" runat="server" class="btn btn-danger" Text="Clear"  OnClick="btnnext_Click" />                             
                                
                        </div>
                    </div>
                        </asp:Panel>
                       
                  
                       </div>
                    
                         </div>
                   <br />
                       <br />
                </div>
            </div>
                   
                    </ContentTemplate>
                    <Triggers>
                    <asp:PostBackTrigger ControlID="ddlProjectName" />
                   <asp:PostBackTrigger ControlID="ddlappno" />
                    <asp:PostBackTrigger ControlID="ddlpn" />
                     <asp:PostBackTrigger ControlID="btnGenerate" />
                         <asp:PostBackTrigger ControlID="btnnext" />
                </Triggers>
                  </asp:UpdatePanel>
        </div>
    </div>
     <br />
     <br />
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

    </script>

    <%-- Validations--%>

    
<script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtDate]').datepicker({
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
    <%--<script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        var Cmonth = date.getMonth();
        var Cdate = date.getDate();
        var Cyear = date.getFullYear();
        $('[id*=txtDate]').datepicker({
            changeMonth: true,
            changeYear: true,
            //endDate: "currentDate",
            //maxDate: 0,
           dateFormat: "dd/mm/yy",
            autoclose: true,
            maxDate: new Date(Cyear, Cmonth, Cdate)

        });

    </script>--%>


    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
    <asp:HiddenField ID="hdnRcNo" runat="server" />
    <asp:HiddenField ID="hdnDate" runat="server" />
</asp:Content>
