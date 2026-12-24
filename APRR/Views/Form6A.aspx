<%@ Page Title="" Language="C#" EnableViewState="true" ViewStateMode="Enabled" ViewStateEncryptionMode="Always" MasterPageFile="~/Views/APRRMaster.Master"
    AutoEventWireup="true" CodeBehind="Form6A.aspx.cs" Inherits="APRR.Views.Form6A" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<script src="../assets/assets/jquery.ui.widget.js"></script>--%>
    <%--  --%>
    <%--caledar code--%>
    <style>
        #ContentPlaceHolder1_radioLand td {
            padding: 0px !important;
        }
        #ContentPlaceHolder1_radioLand tr {
            background: transparent !important;
        }
        .display{
            display:block;
        }
        .disable-click{

            pointer-events:none;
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
    </style>




    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container" style="border: 2px solid; page-break-after: always!important;margin-top: 45px;">
        <div id="divpdfprint" style="background-color: White;">

              <asp:HiddenField ID="hfuserid" runat="server" />
               <asp:HiddenField ID="hfrole" runat="server" />
            <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
                    <div class="container" style="border: 1px; border-color: black; padding: 0; page-break-after: always!important;">
                <div style="border: 1px; border-color: black;">
                    <div class="row">

                        <div class="clearfix">

                            <div class="col-md-16">
                                <div class="mb-2">
                                    <br />


                                    <h5 style="text-align: center; font-size: 20px;">Form No-VI (A)
                                      <br />
                                        <br />
                                        [Under Section 11 (1) of the Act, 30 of 2013
                                                 <br />

                                        read with Sub Rule (1) of Rule 19]
                                            <br />

                                        <span class="auto-style1">PRELIMINARY NOTIFICATION
                                          
                                        </span>

                                        <br class="auto-style1" />
                                    </h5>

                                </div>
                            </div>
                        </div>

                    </div>
                    <br />
                    
                    <%-- newFirst Row--%>
                    <div class="col-md-10 mx-auto">                    
                        <div class="d-flex justify-content-between align-items-center">
                      <%--      <div class="col-sm-3">
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <label><strong>Rc.No.<span style="color: red">* </span>:</strong></label>
                                    </span>
                                    <asp:TextBox ID="txtRCNo" runat="server" CssClass="form-control" AutoComplete="off"
                                        onkeyup="return AllowSpace(this.id)" Style="margin: 0px;"></asp:TextBox>
                                </div>
                            </div>--%>
                            <div class="col-sm-3">
                                <div class="input-group">
                                    <span class="input-group-text">
                                        <label><strong>Date<span style="color: red">* </span>:</strong></label>
                                    </span>
                                    <asp:TextBox ID="txtDate" runat="server"  Style="margin: 0px;"
                                        CssClass="form-control" AutoComplete="off" onkeypress="return false;"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                    </div>
                    <br />
                <div class="container">
                    <div id="divMiddle" class="col-md-11 mx-auto">
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Name of the Project</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>

                            <div class="col-sm-6">
                                <asp:DropDownList ID="ddlProjectName" runat="server"  CssClass="form-control"  AutoPostBack="true"  OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged"></asp:DropDownList>
                               <%-- <asp:TextBox ID="txtproject" runat="server" CssClass="form-control" ReadOnly="true"
                                    Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>--%>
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
                                <label><strong>Summary of the Social Impact Assessment report</strong>
                                    <span style="color: red">* </span>:
                                </label>
                                &nbsp;
                            </div>
                            <div class="col-sm-6">
                                <asp:TextBox ID="txtSummary" runat="server" CssClass="form-control"
                                    Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Total number of families are likely to be displaced due to land acquisition</strong><span style="color: red">* </span>:</label>
                            </div>
                            <div class="col-sm-6">
                                <asp:TextBox ID="txtTotalFamilies" runat="server" CssClass="form-control" MaxLength="4"
                                    Autocomplete="off" onkeypress="javascript:return OnlyNumber(event)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Reasons for necessitating displacement</strong>
                                    <span style="color: red">* </span>:
                                </label>
                            </div>

                            <div class="col-sm-6">
                                <asp:TextBox ID="txtReasons" runat="server" CssClass="form-control" MaxLength="500"
                                    Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Under Section-43(1) of the Act, the Joint Collector is appointed as Administrator vide Notification issued
                                        in G.O.Ms.No. </strong>
                                    <span style="color: red">* </span>:
                                </label>
                            </div>
                            <div class="col-sm-2">
                                <asp:TextBox ID="txtSectionsAct" runat="server" CssClass="form-control"
                                    Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                            </div>
                            <div class="col-sm-1">
                                <span class="input-group-text" style="display:inline-block">
                                <label><strong >Date</strong><span style="color: red">* </span>:</label>
                                    </span>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtDate2" runat="server" CssClass="form-control"
                                    onkeypress="return false;" autocomplete="off"></asp:TextBox>
                                <%-- <ajax:CalendarExtender ID="CalendarExtender5" runat="server" Format="dd/MM/yyyy"
                                    OnClientDateSelectionChanged="CheckDate2"
                                    TargetControlID="txtDate2">
                                </ajax:CalendarExtender>--%>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-sm-6">
                                <label><strong>Is lands be acquired under the provisions of Section 40 of the Act</strong>
                                    <span style="color: red">*</span>:</label>
                            </div>
                            <div class="col-sm-6">
                                <%-- <div class="apply">--%>
                                <asp:RadioButtonList ID="radioLand" runat="server"
                                    RepeatDirection="Horizontal" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="radioLand_SelectedIndexChanged">
                                    <asp:ListItem Value="1" style="margin-right: 25px;">Yes</asp:ListItem>
                                    <asp:ListItem Value="2" style="margin-right: 25px;">No</asp:ListItem>
                                </asp:RadioButtonList>
                                <%--</div>--%>
                            </div>
                        </div>
                        <asp:Panel ID="pnlsub" runat="server" Visible="false">
                           <div class="row">
                               <div class="col-sm-6">
                            <strong>
                                <label id="lblSection" >
                                    <asp:CheckBox ID="checkOne" runat="server" Style="font-size: 15px;" />
                                    Under Sub section (4) of Section 40 of the said Act, the District Collector -----<asp:Label ID="lblDistrict" runat="server"></asp:Label> Andhra Pradesh State hereby directs that the Social Impact Assessment Study under section 4 of the Act shall be exempted <span style="color: red">* </span>:</label>
                            </strong>

                        </div>

                              <div id="divSub" class="col-sm-6" >
                            <asp:TextBox ID="txtSub" runat="server" CssClass="form-control" Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>

                        </div>
                                      
                                 </div>
                       </asp:Panel>                      
                        <div class="d-flex justify-content-end ">
                                <asp:Button ID="btnGenerate" runat="server" class="btn btn-primary" Text="Save & Continue" OnClick="btnGenerate_Click" OnClientClick="return validatedata();"  />&nbsp;
                                <asp:Button ID="btnnext" runat="server" class="btn btn-primary" Text="Next" Visible="false" OnClick="btnnext_Click" OnClientClick="return redirectpnselect()" />                             
                                <%--<asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                        </div>
                        <br />
                    </div>
                 </div>
               </div>
            </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="ddlProjectName" />
                    <asp:PostBackTrigger ControlID="radioLand" />
                    <asp:PostBackTrigger ControlID="ddlappno" />
                     <asp:PostBackTrigger ControlID="btnnext" />
                </Triggers>
            </asp:UpdatePanel>
            
        </div>
    </div>
    <br />
    <br />
    <br />
      
    <script type="text/javascript">

       
        //$('#ContentPlaceHolder1_radioLand').change(function () {

        //    var rdLandAccquired = $('#ContentPlaceHolder1_radioLand').find("input:checked").val();
        //    if (rdLandAccquired == "1") {
        //        $('#lblSection').css("display", "block");
        //        $('#txtSub').css("display", "block");
        //        $('#divSub').css("display", "block");
        //    }
        //    else {
        //        $('#lblSection').css("display", "none");
        //        $('#txtSub').css("display", "none");
        //        $('#divSub').css("display", "none");
        //    }


        //});

    </script>

    <%-- Date--%>
    <script type="text/javascript">
        function CheckDate2(sender, args) {
            debugger;
            var d = new Date();
            var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
            //var today = "9-20-2022";
            if (new Date(sender._selectedDate) > new Date(d)) {
                Message('Error', 'Future dates not allowed', 'error');
                // alert('Future dates not allowed');
                sender._selectedDate = new Date(d);
                sender._textbox.set_Value(sender._selectedDate.format(sender._format));
            }

        }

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

    </script>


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
        function redirectpnselect() {
             if(document.getElementById('<%= ddlProjectName.ClientID %>').value == "00"){
                Message('Error', 'Please Select Project Name', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
             }
               if(document.getElementById('<%= ddlappno.ClientID %>').value == "00"){
                   Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlappno.ClientID %>').focus();
                return false;
             }
            return true;

        }
        function validatedata() {
            <%--    if (document.getElementById('<%= txtRCNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter RC No', 'error');
                document.getElementById('<%= txtRCNo.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtDate.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtDate.ClientID %>').focus();
                return false;
            }--%>
             if (document.getElementById('<%= txtDate.ClientID %>').value == "") {
                Message('Error', 'Please Select Date', 'error');
                document.getElementById('<%= txtDate.ClientID %>').focus();
                return false;
             }
              if(document.getElementById('<%= ddlProjectName.ClientID %>').value == "00"){
                Message('Error', 'Please Select Project Name', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
              }
               if(document.getElementById('<%= ddlappno.ClientID %>').value == "00"){
                  Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlappno.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtSummary.ClientID %>').value == "") {
                Message('Error', 'Please enter summary of social impact Assesment Report', 'error');
                document.getElementById('<%= txtSummary.ClientID %>').focus();
                return false;
            }
          
           
            
            if (document.getElementById('<%= txtTotalFamilies.ClientID %>').value == "") {
                Message('Error', 'Please enter Total No.of Families are likely to be displaced', 'error');
                document.getElementById('<%= txtTotalFamilies.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtReasons.ClientID %>').value == "") {
                Message('Error', 'Please enter Reasons for necessitating displacement', 'error');
                document.getElementById('<%= txtReasons.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtSectionsAct.ClientID %>').value == "") {
                Message('Error', 'Please enter Under Section-43(1) of the Act', 'error');
                document.getElementById('<%= txtSectionsAct.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtDate2.ClientID %>').value == "") {
                Message('Error', 'Please Select Notification issued Date', 'error');
                document.getElementById('<%= txtDate2.ClientID %>').focus();
                return false;
            }

            if ($('#ContentPlaceHolder1_radioLand').find('input:checked').length == 0) {
                Message('Error', 'Please Select Is lands be acquired under the provisions of Section 40 of the Act', 'error');
                $('#ContentPlaceHolder1_radioLand').focus();
                return false;
            }
            if ($("#<%=radioLand.ClientID%> input:checked").val() == '1') {

                if (document.getElementById('<%= txtSub.ClientID %>').value == "") {
                    Message('Error', 'Please enter Under Sub section(4)', 'error');
                    document.getElementById('<%= txtSub.ClientID %>').focus();
                    return false;
                }
            }

        }
    </script>
    
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtDate]').datepicker({
            changeMonth: true,
            changeYear: true,
        
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
    </script>
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtDate2]').datepicker({
            changeMonth: true,
            changeYear: true,
         
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
          yearRange:"-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
     
    </script>

    <%-- <script type="text/javascript">
        $(function () {
            BindSingleDatepicker_maxdateiscurdate($("#txtDate"));
            $("#txtDate").bind('copy paste', function (e) { e.preventDefault(); });
        });

        function BindSingleDatepicker_maxdateiscurdate(ele) {

            ele.daterangepicker({
                format: 'DD/MM/YYYY',
                showDropdowns: true,
                singleDatePicker: true,
                maxDate: new Date()
            });


        }

    </script>--%>
 <%-- <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>--%>
    <asp:HiddenField ID="hdnRcNo" runat="server" />
    <asp:HiddenField ID="hdnDate" runat="server" />
</asp:Content>

