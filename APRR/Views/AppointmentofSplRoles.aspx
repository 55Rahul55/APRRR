<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AppointmentofSplRoles.aspx.cs" Inherits="APRR.Views.AppointmentofSplRoles" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <%-- Validations--%>
    <style type="text/css">
        .card-style1 select{width:100%;}
        .on-lable label {
            float: left;
            width: 70%;
        }
        .dataTables_filter{
            margin-bottom:12px;
        }
        .contact-box{padding-top:10px !important}
        .swal2-popup {
            padding: 1.25em;
            width: 26em;
            height: 52%;
        }

        .card-style1 {
            
            padding:5px 5px !important;
        }

        label {
            font-weight: 400;
            font-size: 15px;
            height: 35px;
            padding: 5px;
        }

        .backs {
            background: #0000001f !important;
            overflow: hidden;
        }

        .card-style1 select, .card-style1 input {
            font-size: 16px !important;
            height: 35px;
            margin-bottom: 5px !important;
        }
        /*@media(max-width: 768px) {        
            section {
                margin-bottom: 90px;
            }
        }*/
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    &nbsp;<asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">


        <div class="container">
            <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
                    <div class="card-style1">
                        <h5 class="formmainheading" style="text-align: center">Unit of Spl. Collector </h5>
                        <asp:HiddenField ID="hdnID" runat="server" />
                        <asp:HiddenField ID="hdnProjectID" runat="server" />
                        <asp:HiddenField ID="hdnRNumber" runat="server" />
                            <asp:HiddenField ID="hdnUnqUserId" runat="server" />

                        <div class="row">
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Project Name <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:HiddenField ID="hdnDistrict" runat="server" />
                                    <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlproject_SelectedIndexChanged1" CssClass="form-control"
                                        Style="font-size: 18px">
                                    </asp:DropDownList>
                                </div>
                               <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Select Role <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:HiddenField ID="HiddenField1" runat="server" />
                                    <asp:DropDownList ID="ddlrole" runat="server"  CssClass="form-control"
                                        Style="font-size: 18px">
                                        <asp:ListItem Value="00">Select</asp:ListItem>
                                           <asp:ListItem Value="SPLPA">PA</asp:ListItem>
                                         <asp:ListItem Value="SPLSDT">Special Deputy Tahsildar</asp:ListItem>
                                           <asp:ListItem Value="SPLSA">Sr. Assistant</asp:ListItem>
                                           <asp:ListItem Value="SPLIOS">Inspector of Survey</asp:ListItem>
                                          <asp:ListItem Value="SPLDEO">Data Entry Operator</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                          <%--   <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Requisiton Number <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                   
                                   <asp:ListBox ID="lstrequest" CssClass="Slect form-control" runat="server" SelectionMode="Multiple">
                        </asp:ListBox>
                                </div>--%>
                            <%--<div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                 <label>Requisiton Number <span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                             <asp:DropDownList ID="ddlRequisitonNo" runat="server" CssClass="form-control"
                                  AutoPostBack="true" Style="font-size: 15px" OnSelectedIndexChanged="ddlRequisitonNo_SelectedIndexChanged">
                                   </asp:DropDownList>
                        </div>
                    </div>--%>
                            <%--     <div class="row">
                        <div class="col-sm-5">
                            <div class="backs">
                                <label>District Name<span style="color: red">*</span>:</label>
                            </div>
                        </div>
                        <div class="col-sm-3">
                          
                            <asp:TextBox ID="txtDistrictName" Enabled="false" runat="server" Style="font-size: 18px" CssClass="form-control"></asp:TextBox>
                            
                        </div>
                    </div>--%>
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Name <span style="color: red">*</span>:</label>
                                    </div>
                                </div>

                                <div class="col-sm-3">

                                    <asp:TextBox ID="txtLAOname" runat="server" CssClass="form-control" Style="font-size: 22px" MaxLength="50"
                                        Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                            
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Present Working Designation<span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtdesignation" runat="server" CssClass="form-control" Style="font-size: 22px"
                                        Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                            
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Phone Number <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtmobile" runat="server" CssClass="form-control" MaxLength="10" Style="font-size: 22px"
                                        onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                            <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Email-ID <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtemail" runat="server" CssClass="form-control" MaxLength="50" Style="font-size: 22px"
                                        Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Confirm Phone Number <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                <div class="col-sm-3">
                                    <asp:TextBox ID="txtconemobile" runat="server" CssClass="form-control" MaxLength="10" Style="font-size: 22px"
                                        onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                            
                               <asp:HiddenField ID="hfpnid" runat="server" />
              <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
                                
                              <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfregid" runat="server" />
                            
                                <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Confirm Email-ID <span style="color: red">*</span>:</label>
                                    </div>
                                </div>

                                <div class="col-sm-3">
                                    <span style=""><i id="eclose" class="fa fa-close pull-right1" style="color: red; display: none;"></i>
                                        <i id="eopen" class="fa fa-check pull-right1" style="color: green; display: none;"></i>
                                    </span>
                                    <asp:TextBox ID="txtConemail" runat="server" CssClass="form-control" MaxLength="50" Style="font-size: 22px"
                                        class="pull-right1" Autocomplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                      <%--      <div class="row">
                                     <div class="col-sm-3">
                                    <div class="backs">
                                        <label>Requisition Number <span style="color: red">*</span>:</label>
                                    </div>
                                </div>
                                     <div class="col-sm-3">
                                   <asp:CheckBoxList ID="chkrequest" runat="server" RepeatDirection="Vertical"></asp:CheckBoxList>
                               
                                </div>
                            </div>--%>
                             <div class="col-sm-12">
                                 <label style="color:red" class="text-center">Note: Special collector must appoint all the 5 Designators (PA, Dy. Tahsildar, Sr. Asst, Inspector of Survey and   Data Entry Operator) to avoid the unnecessary complications/confusions in the application.</label>
                             </div>
                           <div class="col-sm-12">
                               <div class="text-right" style="margin-top:5px;text-align:right">
                                    <asp:Button runat="server" ID="btnsubmit" OnClientClick="return validatedata();"
                                        CssClass="btn btn-primary" Text="Submit" OnClick="btnsubmit_Click" style="text-align:center;margin-right:15px;"/>
                                    <asp:Button runat="server" ID="btnUpdate" Visible="false" OnClientClick="return validatedata();"
                                        CssClass="btn btn-success" Text="Update"  style="text-align:center;margin-right:15px;" />
                                    
                            <asp:Button runat="server" ID="btnClear" CssClass="btn btn-danger" Text="Clear" OnClick="btnClear_Click"
                                 style="text-align:center;margin-right:15px;" />
                                   
                                   

                                </div>
                           </div>

                            <div class="row text-right">
                                
                            </div>
                            <%--  <asp:Label ID="Label1" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>--%>
                            <asp:Label ID="lblId" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>
                        </div>
                    </div>
                    <%-- </div>--%>

                    <div class="" id="divgrid" visible="false" runat="server">
                        <div class="row" style="margin: 0px;">

                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding:2px 10px">
                                <asp:GridView ID="grddisplay" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                    AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grddisplay_PreRender" >
                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="70px" HeaderStyle-HorizontalAlign="Center"
                                            ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                             <asp:TemplateField HeaderText="UserID" >
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("LAO_UserID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <%--  select a.IDk as ID, a.ProjectID, B.Project_Name, a.DistrictID,D.DistName, a.NameOFLAO, A.PresentWorkDesignation,A.PhoneNo,A.E_Mail  
   from  Appointment_LAO (nolock) A  --%>
                                        <asp:TemplateField HeaderText="ID" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("IDk") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                   
                                        <asp:TemplateField HeaderText="Project ID" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblprojectID" runat="server" Text='<%# Eval("ProjectID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                   
                                   

                                        <asp:TemplateField HeaderText="Name" HeaderStyle-Width="270px" ItemStyle-HorizontalAlign="left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("NameOFLAO") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Present Working Designation" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="left">
                                            <ItemTemplate>
                                                <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("PresentWorkDesignation") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Selected Role" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRole_ID" runat="server" Text='<%# Eval("Role_ID") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Phone Number" HeaderStyle-Width="150px" ItemStyle-HorizontalAlign="right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblmobile" runat="server" Text='<%# Eval("PhoneNo") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Email-ID" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblemail" runat="server" Text='<%# Eval("E_Mail") %>' />
                                            </ItemTemplate>
                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                        </asp:TemplateField>
                                         
                                        
                                        <asp:TemplateField HeaderText="Actions" ItemStyle-HorizontalAlign="center" HeaderStyle-Width="500px" Visible="false">
                                            <ItemTemplate>
                                               
                                                <asp:Button runat="server" ID="btnEdit" CssClass="btn btn-success"
                                                    OnClientClick="return confirm('Are you sure you want to Edit this record ?')"
                                                 Text="Edit" />
                                                &nbsp;&nbsp;&nbsp;
                                            <asp:Button runat="server" ID="btnDelete" 
                                                OnClientClick="return confirm('Are you sure you want to Delete this Record ?')" CssClass="btn btn-danger" Text="Delete" />

                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
                <Triggers>
                    <asp:PostBackTrigger ControlID="grddisplay" />
                    <asp:PostBackTrigger ControlID="btnsubmit" />
                    <asp:PostBackTrigger ControlID="btnUpdate" />
                    <asp:PostBackTrigger ControlID="btnClear" />
                    <asp:PostBackTrigger ControlID="ddlProjectName" />

                </Triggers>
            </asp:UpdatePanel>
        </div>
    </section>



    <script type="text/javascript" src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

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

    <script type="text/javascript">
        $(function () {

            $("#txtConemail").on('input', function () {
                var email = $("#txtemail").val();
                var Conemail = $("#txtConemail").val();
                $('#eclose').css("display", "block");
                if (email == Conemail) {
                    $('#eopen').css("display", "block");
                    $('#eclose').css("display", "none");
                }
                else {
                    $('#eopen').css("display", "none");
                    $('#eclose').css("display", "block");
                }

            });

        });
    </script>

    <%-- Validations--%>
    <script type="text/javascript">
        function validatedata() {
            if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00") {
                Message('Error', 'Please select Project Name', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
            }
             if (document.getElementById('<%= ddlrole.ClientID %>').value == "00") {
                Message('Error', 'Please select Role', 'error');
                document.getElementById('<%= ddlrole.ClientID %>').focus();
                return false;
            }
        <%--     if (!$("#<%= chkrequest.ClientID %> input:checked").length > 0) {
                 Message('Error', 'Please Select at least one Requisition Number', 'error');


                return false;
            }--%>
          <%--    var flag = false;
                var options = document.getElementById('<%= lstrequest.ClientID %>').options;
                for (var i = 0; i < options.length; i++) {
                    if (options[i].selected == true) {
                        flag = true;
                    }
                }
                if (flag == false) {
                    Message('Error', 'Please Select at least one Requisiton Number', 'error');
                 
                  
                    return false;
                }--%>
            if (document.getElementById('<%= txtLAOname.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name', 'error');
                document.getElementById('<%= txtLAOname.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtdesignation.ClientID %>').value == "") {
                Message('Error', 'Please enter Present Working Designation', 'error');
                document.getElementById('<%= txtdesignation.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtmobile.ClientID %>').value == "") {
                Message('Error', 'Please Enter Phone number', 'error');
                document.getElementById('<%= txtmobile.ClientID %>').focus();
                return false;
            }
            var cMobile = document.getElementById('<%= txtmobile.ClientID %>').value;
            if (document.getElementById('<%= txtmobile.ClientID %>').value != "") {
                if (document.getElementById('<%= txtmobile.ClientID %>').value.length < 10) {
                    Message('Error', 'Phone Number contains atleast 10 digits', 'error');
                    document.getElementById('<%= txtmobile.ClientID %>').focus();
                    document.getElementById('<%= txtmobile.ClientID %>').value = "";

                    return false;
                }
                if (!(cMobile.charAt(0) == "9" || cMobile.charAt(0) == "8" || cMobile.charAt(0) == "7" || cMobile.charAt(0) == "6")) {

                    Message('Error', 'Phone Number Starts with 6 or 7 or 8 or 9 only', 'error');

                    document.getElementById('<%= txtmobile.ClientID %>').focus();
                    document.getElementById('<%= txtmobile.ClientID %>').value = "";
                    return false;
                }
            }

            if (document.getElementById('<%= txtconemobile.ClientID %>').value == "") {
                Message('Error', 'Please Enter Confirm Phone number', 'error');
                document.getElementById('<%= txtconemobile.ClientID %>').focus();
                return false;
            }

            var ConfirmMobile = document.getElementById('<%= txtconemobile.ClientID %>').value;
            <%--if (document.getElementById('<%= txtconemobile.ClientID %>').value != "")
            {--%>
            if (document.getElementById('<%= txtconemobile.ClientID %>').value.length < 10) {
                Message('Error', ' Confirm Phone Number Contain atleast 10 digits', 'error');
                document.getElementById('<%= txtconemobile.ClientID %>').focus();
                document.getElementById('<%= txtconemobile.ClientID %>').value = "";
                return false;
            }
            if (!(ConfirmMobile.charAt(0) == "9" || ConfirmMobile.charAt(0) == "8" || ConfirmMobile.charAt(0) == "7" || ConfirmMobile.charAt(0) == "6")) {
                Message('Error', ' Confirm Phone Number Starts with 6 or 7 or 8 or 9 only', 'error');
                document.getElementById('<%= txtconemobile.ClientID %>').focus();
                document.getElementById('<%= txtconemobile.ClientID %>').value = "";
                return false;
            }
            //}
            if (document.getElementById('<%= txtmobile.ClientID %>').value != document.getElementById('<%= txtconemobile.ClientID %>').value) {
                Message('Error', 'Phone Number Not Matched', 'error');
                document.getElementById('<%= txtconemobile.ClientID %>').focus();
                document.getElementById('<%= txtconemobile.ClientID %>').value = "";
                return false;
            }
            if (document.getElementById('<%= txtemail.ClientID %>').value == "") {
                Message('Error', 'Please Enter Email-ID', 'error');
                document.getElementById('<%= txtemail.ClientID %>').focus();
                return false;
            }
            var email = document.getElementById('<%= txtemail.ClientID %>');
            var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;

            if (email.value != "" && !filter.test(email.value)) {
                Message('Error', 'Please Enter Valid Email-ID', 'error');
                document.getElementById('<%= txtemail.ClientID %>').value = "";
                email.focus();
                return false;
            }

            if (document.getElementById('<%= txtConemail.ClientID %>').value == "") {
                Message('Error', 'Please Enter Confirm Email-ID', 'error');
                document.getElementById('<%= txtConemail.ClientID %>').focus();
                return false;
            }
            var Confirmemail = document.getElementById('<%= txtConemail.ClientID %>');
            var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            if (Confirmemail.value != "" && !filter.test(Confirmemail.value)) {
                Message('Error', 'Please Enter valid Confirm Email-ID', 'error');
                document.getElementById('<%= txtConemail.ClientID %>').value = "";
                Confirmemail.focus();
                return false;
            }
            if (document.getElementById('<%= txtemail.ClientID %>').value != document.getElementById('<%= txtConemail.ClientID %>').value) {
                Message('Error', 'Email-ID Not Matched', 'error');
                document.getElementById('<%= txtConemail.ClientID %>').value = "";
                document.getElementById('<%= txtConemail.ClientID %>').focus();
                return false;
            }
            return true;
        }

    </script>

    <script type="text/javascript">
        function Delete() {

            Message('Error', 'Are you sure want to Delete this Record', 'error');

            return false;
        }

    </script>

</asp:Content>
