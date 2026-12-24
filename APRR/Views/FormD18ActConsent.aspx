<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormD18ActConsent.aspx.cs" Inherits="APRR.Views.FormD18ActConsent" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
        Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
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
     <style>
        .form-group {
            position: relative;
        }

        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }

        .outerCon {
            overflow: hidden;
        }

        #ContentPlaceHolder1_pnlupload input {
            margin-bottom: 0px;
        }

        .outerCon iframe {
            width: inherit;
            height: inherit;
            overflow-x: hidden;
            overflow-y: scroll;
        }

            .outerCon iframe::-webkit-scrollbar {
                display: none;
            }

        .icon {
            display: none;
        }
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/
        #ContentPlaceHolder1_txtremarks {
            height: 453px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom: 10px;
        }
        /*body {
            height: 100vh;
        }*/
        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
        }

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

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
        }

        #ContentPlaceHolder1_grdstatus tbody tr:first-child,
        #ContentPlaceHolder1_grdstatus tbody tr:first-child:hover th {
            background: #2c587e !important;
            color: #fff;
        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/

        #ContentPlaceHolder1_ddlforwardto {
            float: left;
            width: 70%;
        }

        .btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        textarea {
            height: 25em;
        }

        .outer-wrapper {
            height: 530px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
   
    <asp:HiddenField ID="hfuserid" runat="server" />
   <%--   <asp:HiddenField ID="hdndistid" runat="server" />
        <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfDatePN" runat="server" />--%>
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Form-D </h5>

                    <br />
                    <h5 style="text-align: center; font-size: 15px;">(See Rule 7)</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">
                        <span class="auto-style1">Notice calling for claims settlement through Negotiation Committee</span>

                    </h5>

                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <asp:HiddenField ID="hfSignEnable" runat="server"/>  
                          <asp:HiddenField ID="hdntokentype" runat="server"/>  
                           <asp:HiddenField ID="hdnsplflag" runat="server" />
                                        <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-4" style="padding: 0px 23px">
                        <div class="alert alert-info p-2 mx-auto"  style="margin-right: 20px;">
                            <asp:RadioButtonList ID="rbtnlstAGNonAG"  runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                            </asp:RadioButtonList>
                            <%--  Selected="True"--%>
                            <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <div class="col-md-4"></div>
                </div>


                        <div class="row">
                            <div class="col-sm-4"> 
                                <label> Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Form-C No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlFormC" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlFormC_SelectedIndexChanged" AutoPostBack="true"> 
                                </asp:DropDownList>
                            </div>
                           
                        </div>

                        <div class="row">
                            
                            <div class="col-sm-3" Visible="false" runat="server" >
                                <label>District <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3" Visible="false" runat="server">
                                <label>Mandal <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                            </div>
                           
                            <div class="col-sm-3" Visible="false" runat="server">
                                <label>Village <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                            </div>
                           
                        </div>

                        <asp:Panel ID="pnlform" runat="server" Visible="false">
                              <div class="row">

                                  <div class="col-md-6 mb-pdr" style="padding-right: 0px">
                                      <div class="row">
                        <div class="col-sm-5">
                                <label>Extent Under Form-C(in Acres) <span style="color: red;">*</span>:</label>
                               <%-- <asp:DropDownList ID="ddlExtent" runat="server" CssClass="form-control">
                                </asp:DropDownList>--%> 
                                 <asp:TextBox ID="txtExtend" runat="server" CssClass="form-control" ReadOnly="true" AutoComplete="off" MaxLength="75"></asp:TextBox>
                   
                            </div>
                  </div>
                                      <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 style=" font-size: 18px;">Enter the Publication Details of Form-C in Gazette </h5>
                </div>
                                      <div class="row">

                    <div class="col-sm-5">
                        <label> Date of Published in Gazette <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtenquirydate" runat="server" CssClass="form-control dtp" placeholder="Select" onkeypress="return false" MaxLength="50" AutoComplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <label>Gazette Page No <span style="color: red;">*</span>:</label>

                        <asp:TextBox ID="txtGazette" runat="server" CssClass="form-control" onkeypress = "validateNumAlphabets()"  AutoComplete="off" MaxLength="75"></asp:TextBox>
                    </div> <%--onkeyup="return AllowSpace(this.id)"--%>
                </div>
                                      <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 style="font-size: 18px;">Enter Calling details for claims for settlement through Negotiation Committee </h5>
                </div>
                                      <div class="row">

                    <div class="col-sm-4">
                        <label> Date <span style="color: red;">*</span>:</label>
                        <asp:TextBox ID="txtCallingDtate" runat="server" CssClass="form-control dtp" placeholder="Select" onkeypress="return false" MaxLength="50" AutoComplete="off"></asp:TextBox>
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
                        <label> Place <span style="color: red;">*</span>:</label>

                        <asp:TextBox ID="txtplace" runat="server" CssClass="form-control" AutoComplete="off" MaxLength="75"  ></asp:TextBox>
                    </div><%-- onkeyup="return AllowSpace(this.id)" --%> 
                </div>
                                      <br />
                                      <div class="row">
                                          <div class="col-md-10">
                                                            <div class="form-group text-center">
                                                                
                                                               <asp:HyperLink ID="hyformd" runat="server" CssClass="btn btn-primary gen" Visible="false" Target="_blank" Text="View / Download Form D Document"></asp:HyperLink>
                                                            </div>

                                                        </div>
                                      </div>
                                  </div>
                                <div class="col-md-6">
                                    <asp:HiddenField ID="hfpnid" runat="server" />
                                
                                    <asp:HiddenField ID="hfrole" runat="server" />
                                    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px; padding: 10px; height: 530px !important">
                                            <asp:LinkButton ID="lnkviewpdf" runat="server" CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>

                                            <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>


                                            <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">


                                                <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control"
                                                    AutoComplete="off" TextMode="MultiLine" MaxLength="550"></asp:TextBox>
                                                <asp:Panel ID="pnlsign" runat="server">
                                                    <div style="height: 467px; overflow: auto; width: 100%; background-color: #b1f0b1; border-color: #309330; border-style: solid; border-width: thick; position: relative;">
                                                        <br />

                                                        <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                                                    </div>
                                                </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%"  class="" style="overflow:hidden;height:562px"  seamless="seamless"></iframe>--%>
                                            </div>


                                        </div>
                                    </asp:Panel>

                                </div>
                              </div>
                  


                

                

                
                
<br />
                <div class="row">
                    <div class="col-sm-4">
                         <asp:Button  ID="btnaccept" runat="server" Text="Generate Form-D" Font-Bold="true"   CssClass="btn btn-success" Style="float: right; display:none" 
                                 OnClick="btngenerate_Click"  />
                    </div>
                
                    <div class="col-sm-6" >
                        <%--Text="Generate Notice VI(B)"--%>
                        <div class="row">
                      <div class="col-sm-7">
                            <%--<asp:LinkButton ID="btnaccept" runat="server" Text="Generate Form-D" Font-Bold="true" CssClass="btn btn-primary gen" Style="float: right;" OnClick="lnkgenerate_Click" OnClientClick="return validatedata();"></asp:LinkButton>--%>
                             <input id="btnforward" type="button" class="btn btn-success" value="Sign & Generate Form-D" />
                          </div>
                        <div class="col-sm-5 text-right">
                                <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back"
                                                 OnClick="lnkback_Click" ></asp:LinkButton> 
                            </div>
                           </div>
                            <%--margin-top: 46px;  --%>
                      
                    </div>
                </div>
                        </asp:Panel>
                        <div id="divdt" runat="server" visible="false" >
                                    <div style="width: 100%;" align="center">
                                        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%"
                                            DocumentMapWidth="100%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                            BackColor="#dbdbdb" ShowParameterPrompts="true">
                                        </rsweb:ReportViewer>
                                    </div>
                                </div>
                          </ContentTemplate>
                    <Triggers>
                         <asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />
                             <asp:PostBackTrigger ControlID="ddlFormC" />
                         <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                        <asp:PostBackTrigger ControlID="btnaccept" />
                        <asp:PostBackTrigger ControlID="lnkback" />
                    </Triggers>
                </asp:UpdatePanel>

            </div>

        </div>

    </section>
    <div class="modal fade" id="TokenLoomPopUp" tabindex="-1" role="dialog" aria-labelledby="memberModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5>Token Validation</h5>
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal" aria-label="Close" id="popup3">
                            <span aria-hidden="true">X</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="form-group" style="display: none">
                            <label for="ddlTokens">Tokens</label>
                            <div class="input-group mb-3">
                                <select class="form-control" id="ddlTokens">
                                    <option>Select Device</option>
                                </select>
                                <%--<div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="Button2" onclick="callListCHProvider();">Refresh</button>
                </div>--%>
                            </div>
                        </div>
                        <asp:HiddenField ID="HiddenField1" runat="server" />
                        <asp:HiddenField ID="hdnKeyID" runat="server" />
                        <asp:HiddenField ID="hdnbtntype" runat="server" />
                        <label id="lblTokenID" style="display: none"></label>
                        <asp:HiddenField ID="hdntokenID" runat="server" />
                        <div class="form-group">
                            <label for="tokenPassword">Password</label>
                            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
                        </div>


                        <div class="form-group">

                            <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style="background: #007bff !important; color: #fff !important;"
                                onclick="callSign();" value="Sign" />

                        </div>
                        <div class="form-group" id="sdContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <textarea class="form-control" id="signedData"></textarea>
                            <asp:HiddenField ID="hdnUserData" runat="server" />
                            <button class="form-control btn-dark" onclick="copyFunction('#signedData');">Copy Signed Data</button>
                        </div>
                        <div class="form-group" id="sdPdfContainer" style="display: none;">
                            <label for="signedData">Signed Data</label>
                            <asp:HiddenField ID="hdnsignedData" runat="server" />
                        </div>

                    </div>

                </div>
            </div>
        </div>
     <script src="CustomJS/ValidateToken.js"></script>
    <%--<script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <script type="text/javascript">
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        function validateNumAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[0-9A-Za-z ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }
        function validateAlphabetsSpace() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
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
            //minDate: new Date(Cyear, Cmonth, Cdate),
            maxDate:date,
            dateFormat: "dd/mm/yy",
            autoclose: true,
           // minDate: 0,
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
          function hidereturnbutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
                 if (document.getElementById('<%= hdnsplflag.ClientID %>').value == "Y") {
                    $("#btnforward").val("Sign & Forward Form D to Special Collector");
                }
                else {
                     $("#btnforward").val("Sign & Forward Form D to Collector");
                }

            }
            else {

                $("#btnforward").css("display", "none");
               
              
              
            }
        }
        <%-- function validateCopy() {
            var Copy = document.getElementById('<%= txtCopy.ClientID %>').value;
            if (Copy == "" || Copy == null || Copy == undefined) {
                Message('Error', 'Please Enter Copy to', 'error');
                document.getElementById('<%= txtCopy.ClientID %>').focus();
                return false;
            }
        }--%>
        $(function () {
            $("#btnforward").click(function () {
               if ($('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').length == 0) {
                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                $('#ContentPlaceHolder1_rbtnlstAGNonAG').focus();
                return false;
            }
           
            var ddlProject = document.getElementById('<%= ddlProject.ClientID %>').value;
            if (ddlProject == "00" || ddlProject == null) {
                Message('Error', 'Please Select Project ', 'error');
                document.getElementById('<%= ddlProject.ClientID %>').focus();
                return false;
            }
            var ddlRequisition = document.getElementById('<%= ddlRequisition.ClientID %>').value;
            if (ddlRequisition == "00" || ddlRequisition == null) {
                Message('Error', 'Please Select Requisition No ', 'error');
                document.getElementById('<%= ddlRequisition.ClientID %>').focus();
                return false;
            }
            var ddlFormC = document.getElementById('<%= ddlFormC.ClientID %>').value;
            if (ddlFormC == "00" || ddlFormC == null) {
                Message('Error', 'Please Select Form-C No ', 'error');
                document.getElementById('<%= ddlFormC.ClientID %>').focus();
                return false;
            }
            //,     
           <%-- var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "00" || ddlDistrict == null) {
                Message('Error', 'Please Select District ', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "00" || ddlMandal == null) {
                Message('Error', 'Please Select Mandal ', 'error');
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "00" || ddlVillage == null) {
                Message('Error', 'Please Select Village ', 'error');
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                return false;
            }--%>
          <%--  var ddlExtent = document.getElementById('<%= ddlExtent.ClientID %>').value;
            if (ddlExtent == "00" || ddlExtent == null) {
                Message('Error', 'Please Select Extent Under Form-C(in Acres) ', 'error');
                document.getElementById('<%= ddlExtent.ClientID %>').focus();
                return false;
            }--%>
            var txtExtend = document.getElementById('<%= txtExtend.ClientID %>').value;
            if (txtExtend == "" || txtExtend == null) {
                Message('Error', 'Please Enter Extent Under Form-C(in Acres)', 'error');
                document.getElementById('<%= txtExtend.ClientID %>').focus();
                return false;
            }

            var txtenquirydate = document.getElementById('<%= txtenquirydate.ClientID %>').value;
            if (txtenquirydate == "" || txtenquirydate == null) {
                Message('Error', 'Please Select Date of Published in Gazette', 'error');
                return false;
            }
            //
            var txtGazette = document.getElementById('<%= txtGazette.ClientID %>').value;
            if (txtGazette == "" || txtGazette == null) {
                Message('Error', 'Please Enter Gazette Page No', 'error');
                document.getElementById('<%= txtGazette.ClientID %>').focus();
                return false;
            }

            var txtCallingDtate = document.getElementById('<%= txtCallingDtate.ClientID %>').value;
            if (txtCallingDtate == "" || txtCallingDtate == null) {
                Message('Error', 'Please Select Date ', 'error');
                return false;
            }

            var Time = document.getElementById('<%= ddlTime.ClientID %>').value;
            if (Time == "00" || Time == null || Time == "") {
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
                   if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                    Message('Error', 'Please Enter Remarks', 'error');
                    document.getElementById('<%= txtremarks.ClientID %>').focus();
                    return false;
                }
                <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want ' + $(this).val(),
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {
                      

                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                            $('#tokenPassword').val('');
                            callListCHProvider();
                            $("#divdata").css("display", "block");
                            $("#divdatapdf").css("display", "none");
                            //callListCertificate();
                            document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        }
                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                            $("[id*=btnaccept]").click();
                        }


                    }
                })

            });
        });
        function validatedata() {
            if ($('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').length == 0) {
                Message('Error', 'Please Select Agriculture or Non-Agriculture', 'error');
                $('#ContentPlaceHolder1_rbtnlstAGNonAG').focus();
                return false;
            }
           
            var ddlProject = document.getElementById('<%= ddlProject.ClientID %>').value;
            if (ddlProject == "00" || ddlProject == null) {
                Message('Error', 'Please Select Project ', 'error');
                document.getElementById('<%= ddlProject.ClientID %>').focus();
                return false;
            }
            var ddlRequisition = document.getElementById('<%= ddlRequisition.ClientID %>').value;
            if (ddlRequisition == "00" || ddlRequisition == null) {
                Message('Error', 'Please Select Requisition No ', 'error');
                document.getElementById('<%= ddlRequisition.ClientID %>').focus();
                return false;
            }
            var ddlFormC = document.getElementById('<%= ddlFormC.ClientID %>').value;
            if (ddlFormC == "00" || ddlFormC == null) {
                Message('Error', 'Please Select Form-C No ', 'error');
                document.getElementById('<%= ddlFormC.ClientID %>').focus();
                return false;
            }
            //,     
           <%-- var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "00" || ddlDistrict == null) {
                Message('Error', 'Please Select District ', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "00" || ddlMandal == null) {
                Message('Error', 'Please Select Mandal ', 'error');
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "00" || ddlVillage == null) {
                Message('Error', 'Please Select Village ', 'error');
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                return false;
            }--%>
          <%--  var ddlExtent = document.getElementById('<%= ddlExtent.ClientID %>').value;
            if (ddlExtent == "00" || ddlExtent == null) {
                Message('Error', 'Please Select Extent Under Form-C(in Acres) ', 'error');
                document.getElementById('<%= ddlExtent.ClientID %>').focus();
                return false;
            }--%>
            var txtExtend = document.getElementById('<%= txtExtend.ClientID %>').value;
            if (txtExtend == "" || txtExtend == null) {
                Message('Error', 'Please Enter Extent Under Form-C(in Acres)', 'error');
                document.getElementById('<%= txtExtend.ClientID %>').focus();
                return false;
            }

            var txtenquirydate = document.getElementById('<%= txtenquirydate.ClientID %>').value;
            if (txtenquirydate == "" || txtenquirydate == null) {
                Message('Error', 'Please Select Date of Published in Gazette', 'error');
                return false;
            }
            //
            var txtGazette = document.getElementById('<%= txtGazette.ClientID %>').value;
            if (txtGazette == "" || txtGazette == null) {
                Message('Error', 'Please Enter Gazette Page No', 'error');
                document.getElementById('<%= txtGazette.ClientID %>').focus();
                return false;
            }

            var txtCallingDtate = document.getElementById('<%= txtCallingDtate.ClientID %>').value;
            if (txtCallingDtate == "" || txtCallingDtate == null) {
                Message('Error', 'Please Select Date ', 'error');
                return false;
            }

            var Time = document.getElementById('<%= ddlTime.ClientID %>').value;
            if (Time == "00" || Time == null || Time == "") {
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
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want ' + $(this).val(),
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                  
                    if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                        $('#tokenPassword').val('');
                        callListCHProvider();
                        $("#divdata").css("display", "block");
                        $("#divdatapdf").css("display", "none");
                        //callListCertificate();
                        document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        return false;
                    }
                    if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                        return true;
                    }


                }
                else {
                    return false;
                }
            })
        }
    </script>
</asp:Content>

