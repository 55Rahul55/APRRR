<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AppointmentofTahsildar.aspx.cs" Inherits="APRR.Views.AppointmentofTahsildar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%--<style>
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

        .swal2-popup {
            padding: 1.25em;
            width: 28em;
            height: 55%;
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
    </style>--%>

    <style type="text/css">
        .on-lable label {
            float: left;
            width: 70%;
        }

        .swal2-popup {
            padding: 1.25em;
            width: 26em;
            height: 52%;
        }

        label {
            font-weight: 400;
            font-size: 15px;
            padding: 7px;
            padding-left: 8px;
        }

        .backs {
            background: #0000001f !important;
            overflow: hidden;
        }

        .card-style1 {
            padding-bottom:0px;
            padding-top:5px;
            
        }

            .card-style1 .form-control {
                margin-bottom: 5px !important;
                height: 35px;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
        <div class="container">
            <asp:UpdatePanel ID="up1" runat="server">
                <ContentTemplate>
                
                <div class="card-style1">
                        <h5 class="formmainheading" style="text-align: center">Appointment of Deputy Tahsildhar</h5>

                        <asp:HiddenField ID="hdnID" runat="server" />
                        <asp:HiddenField ID="hdnProjectID" runat="server" />
                        <asp:HiddenField ID="hdnRequisitionNumer" runat="server" />
                        <asp:HiddenField ID="hdnUnqUserID" runat="server" />
                        <%-- <asp:UpdatePanel ID="up1" runat="server" class="container">

            <ContentTemplate>--%>
                        <%--first--%>
                        <div class="row">

                            <div class="col-sm-3">
                                <%--style="background: #0000001f !important; height:40px; overflow: hidden;"--%>
                                <div class="backs">
                                    <label>Project Name <span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:HiddenField ID="hdnDistrict" runat="server" />
                                <asp:DropDownList ID="ddlProject" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged1">
                                    <%--<asp:ListItem Value="0" Text="Select"></asp:ListItem>--%>
                                </asp:DropDownList>
                            </div>
                        
                            <%--first--%>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Name of the Deputy Tahsildhar<span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtNameTahsildar" runat="server" CssClass="form-control" Autocomplete="off" MaxLength="50" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)" Style="font-size: 22px">
                           
                                </asp:TextBox>
                            </div>
                            <%--first--%>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Present Working Designation <span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtPresentDes" runat="server" CssClass="form-control" Autocomplete="off" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)" MaxLength="50" Style="font-size: 22px">
                           
                                </asp:TextBox>
                            </div>
                            <%--first--%>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Phone Number <span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="form-control" MaxLength="10" onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)" Style="font-size: 22px">
                           
                                </asp:TextBox>
                            </div>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Email-ID <span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtEmail" runat="server" MaxLength="75" Autocomplete="off" onkeyup="return AllowSpace(this.id)" CssClass="form-control" Style="font-size: 22px">
                           
                                </asp:TextBox>
                            </div>
                            <%--first--%>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Confirm Phone Number <span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtConPhoneNo" runat="server" MaxLength="10" CssClass="form-control" onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)" Style="font-size: 22px">
                           
                                </asp:TextBox>
                            </div>
                            <%--first--%>
                            
                            <%--first--%>
                            <div class="col-sm-3">
                                <div class="backs">
                                    <label>Confirm Email-ID<span style="color: red">* </span>:</label>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <asp:TextBox ID="txtConfirmEmail" runat="server" MaxLength="75" CssClass="form-control" Autocomplete="off" onkeyup="return AllowSpace(this.id)" Style="font-size: 22px">
                           
                                </asp:TextBox>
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
                               
                            <div class="col-md-6">
                                <div style="margin:5px;text-align:right">
                                <asp:Button runat="server" ID="btnSubmit" OnClientClick="return validateAll();" CssClass="btn btn-primary" Text="Submit" OnClick="btnSubmit_Click" style="margin-right:15px;text-align:center"/>
                                <asp:Button runat="server" ID="btnUpdate" Visible="false" OnClientClick="return validateAll();" CssClass="btn btn-success" Text="Update" OnClick="btnUpdate_Click" style="margin-right:15px;text-align:center" />
                                
                                 <asp:Button runat="server" ID="btnClear" CssClass="btn btn-danger" Text="Clear" OnClick="btnClear_Click" style="margin-right:15px;text-align:center" />
                                <%--OnClientClick="return validateAll();"--%>
                            </div>
                            </div>
                        </div>


                        <div class="row">
                            
                        </div>
                        
                        <div class="container-fluid" runat="server" id="divContainer" style="border: 1px solid black; height: 35px;">
                            <div class="text-center">
                                <asp:Label ID="lblMsg" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>
                                <%--  <asp:Label ID="lblId" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>--%>
                            </div>
                        </div>
                    </div>
                <div class="" id="divgrid" visible="false" runat="server">
                    <div class="row" style="margin: 0px;">

                        <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding:1px 10px">
                            <asp:GridView ID="GridAppointment" AutoPostBack="true" runat="server" Width="100%"
                                AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                HorizontalAlign="Center"
                                OnPreRender="GridAppointment_PreRender" >
                                <%--Font-Bold="True"--%>
                                <%--EmptyDataText="No Records Found" EmptyDataRowStyle-BorderColor="Black"
                                EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataRowStyle-BackColor="Red"--%>
                                <%--ShowHeaderWhenEmpty="true"--%>

                                <Columns>
                                    <%-- select  A.ProjectID,B.Project_Name As ProjectName,A.DistrictID,NameoftheTahsildar,  
  PresentWorkingDesignation,PhoneNo,A.Email,ConfirmEmail  
  from AppointmentOfTahsildar A with(nolock)  --%>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="UserID"  HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTAHUserID" runat="server" Text='<%# Eval("TAH_UserID") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="ID" HeaderStyle-Width="200px" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblID" runat="server" Text='<%# Eval("ID") %>' />
                                            <%-- <asp:HiddenField ID="hdnID" runat="server" Value='<%# Eval("ID") %>' />--%>
                                        </ItemTemplate>

                                        <HeaderStyle Width="200px"></HeaderStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Project ID" HeaderStyle-Width="200px" Visible="false">
                                        <ItemTemplate>
                                            <asp:Label ID="lblprojectID" runat="server" Text='<%# Eval("ProjectID") %>' />
                                        </ItemTemplate>

                                        <HeaderStyle Width="200px"></HeaderStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                  
                                 
                                    <asp:TemplateField HeaderText="Name of the Tahsildar" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("NameoftheTahsildar") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Present Working Designation" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Left">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("PresentWorkingDesignation") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Phone Number" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblmobile" runat="server" Text='<%# Eval("PhoneNo") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Email-ID" HeaderStyle-Width="160px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblemail" runat="server" Text='<%# Eval("Email") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                       <asp:TemplateField HeaderText="District Name" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lbldistrictname" runat="server" Text='<%# Eval("DistName") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                       <asp:TemplateField HeaderText="Requisition No." HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="left">
                                            <ItemTemplate>
                                                
                                                <asp:HiddenField ID="hdnregid" runat="server" Value='<%# Eval("RequisitionNumber") %>' />
                                                 <asp:Label ID="lblRequisitionNumber" runat="server" Text='<%# Eval("RequisitionNumber") %>' />
                                                 <%--<asp:DropDownList ID="ddlreq" runat="server" CssClass="form-control"></asp:DropDownList>--%>
                                                  &nbsp;&nbsp;&nbsp;
                                            <%--       <asp:Button runat="server" ID="btntag" CssClass="btn btn-success"
                                                    OnClientClick="return confirm('Are you sure you want to TAG this record ?')"
                                                    OnClick="btntag_Click" Text="Map" /> --%>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Actions" ItemStyle-HorizontalAlign="center" HeaderStyle-Width="300px" Visible="false">
                                        <ItemTemplate>
                                            <%-- <asp:LinkButton ID="lnkEdit" runat="server" Font-Bold="true"  CssClass="btn btn-primary"
                                                CommandName="Edit" Text="Edit"  ></asp:LinkButton>--%>
                                            <asp:Button runat="server" ID="btnEdit" CssClass="btn btn-success" OnClientClick="return confirm('Are you sure you want to Edit this record ?')" OnClick="btnEdit_Click" Text="Edit" />
                                            &nbsp;&nbsp;&nbsp;
                                             <%--OnClientClick="return confirm('do you want to Delete  /Are you sure you want to Edit this record')"--%>
                                            <asp:Button runat="server" ID="btnDelete" OnClick="btnDelete_Click"
                                                OnClientClick="return confirm('Are you sure you want to Delete this Record ?')" CssClass="btn btn-danger" Text="Delete" />
                                            <%--OnClientClick="return confirm('Are you sure you want to Delete this Record ?')"--%>
                                            <%--OnClientClick="return DeleteConfirmMessage();"--%>
                                            <%--OnClientClick="return confirm('do you want to Delete  /Are you sure you want to Delete this record')"--%>
                                            <%--OnClientClick="return EditConfirmMessage();"--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Delete" HeaderStyle-Width="150px">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkdelete" OnClick="btnEdit_Click" runat="server" CausesValidation="False"
                                      CommandName="Delete"   OnClientClick="return confirm('Are you sure you want to delete this record')" 
                                      OnClientClick="return confirm('do you want to Delete  /Are you sure you want to delete this record')"
                                         OnClick="lnkdelete_Click">Delete</asp:LinkButton> 
                                            OnClientClick="return Delete();"
                                            <asp:Button runat="server" ID="btnDelete" OnClientClick="return DeleteConfirmMessage();"  OnClick="btnDelete_Click" CssClass="btn btn-primary" Text="Delete" />
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
            
            <Triggers>
                <asp:PostBackTrigger ControlID="GridAppointment" />
                <asp:PostBackTrigger ControlID="btnsubmit" />
                <asp:PostBackTrigger ControlID="btnUpdate" />
                <asp:PostBackTrigger ControlID="btnClear" />
                <asp:PostBackTrigger ControlID="ddlproject" />

            </Triggers>
        </asp:UpdatePanel>
     </div>
        <%--</ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="GridAppointment" />

            </Triggers>
        </asp:UpdatePanel>--%>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <script type="text/javascript">
        function EditConfirmMessage() {

            Message('Error', 'Are you sure want to Edit this Record ?', 'error');

            return false;
        }
        function DeleteConfirmMessage() {

            Message('Error', 'Are you sure want to Delete this Record ?', 'error');

            return false;

        }
    </script>
    <%-- Validations--%>
    <script type="text/javascript">
        function validateAll() {

            var ProjectName = document.getElementById('<%= ddlProject.ClientID %>').value;
            if (ProjectName == "" || ProjectName == null) {
                //alert("Please Select Project")
                Message('Error', 'Please Select Project Name', 'error');
                document.getElementById('<%= ddlProject.ClientID %>').focus();

                return false;
            }
          <%--  if (!$("#<%= chkrequest.ClientID %> input:checked").length > 0) {
                Message('Error', 'Please Select at least one Requisition Number', 'error');


                return false;
            }--%>
             <%--   var flag = false;
                var options = document.getElementById('<%= lstrequest.ClientID %>').options;
                for (var i = 0; i < options.length; i++) {
                    if (options[i].selected == true) {
                        flag = true;
                    }
                }
                if (flag == false) {
                    Message('Error', 'Please Select at least one Requisition Number', 'error');
                 
                  
                    return false;
                }--%>
            <%-- var ddlRequisitionNo = document.getElementById('<%= ddlRequisitionNo.ClientID %>').value;
            if (ddlRequisitionNo == "" || ddlRequisitionNo == null) {
            
                Message('Error', 'Please Select Requisition Number', 'error');
                document.getElementById('<%= ddlRequisitionNo.ClientID %>').focus();

                return false;
            }--%>
            
          <%--  if (document.getElementById('<%= txtDistrictName.ClientID %>').value == "") {
                var ProjectName = document.getElementById('<%= ddlProject.ClientID %>').value;
                if (ProjectName == "" || ProjectName == null) {
                    alert("Please Select Project Name")
                    document.getElementById('<%= ddlProject.ClientID %>').focus();
                    return false;
                }
            }--%>


            if (document.getElementById('<%= txtNameTahsildar.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the Tahsildar', 'error');
                document.getElementById('<%= txtNameTahsildar.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPresentDes.ClientID %>').value == "") {
                Message('Error', 'Please Enter Present Working Designation', 'error');
                document.getElementById('<%= txtPresentDes.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtPhoneNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Phone number', 'error');
                document.getElementById('<%= txtPhoneNo.ClientID %>').focus();
                return false;
            }
            var cMobile = document.getElementById('<%= txtPhoneNo.ClientID %>').value;
            if (document.getElementById('<%= txtPhoneNo.ClientID %>').value != "") {
                if (document.getElementById('<%= txtPhoneNo.ClientID %>').value.length < 10) {
                    Message('Error', 'Phone Number contains atleast 10 digits', 'error');
                    document.getElementById('<%= txtPhoneNo.ClientID %>').focus();
                    document.getElementById('<%= txtPhoneNo.ClientID %>').value = "";

                    return false;
                }
                if (!(cMobile.charAt(0) == "9" || cMobile.charAt(0) == "8" || cMobile.charAt(0) == "7" || cMobile.charAt(0) == "6")) {

                    Message('Error', 'Phone Number  Starts with 6 or 7 or 8 or 9 only', 'error');

                    document.getElementById('<%= txtPhoneNo.ClientID %>').focus();
                    document.getElementById('<%= txtPhoneNo.ClientID %>').value = "";
                    return false;
                }
            }

            if (document.getElementById('<%= txtConPhoneNo.ClientID %>').value == "") {
                Message('Error', 'Please Enter Confirm Phone number', 'error');
                document.getElementById('<%= txtConPhoneNo.ClientID %>').focus();
                return false;
            }

            var ConfirmMobile = document.getElementById('<%= txtConPhoneNo.ClientID %>').value;
            if (document.getElementById('<%= txtConPhoneNo.ClientID %>').value != "") {
                if (document.getElementById('ContentPlaceHolder1_txtConPhoneNo').value.length < 10) {
                    Message('Error', ' Confirm Phone Number Contain atleast 10 digits', 'error');
                    document.getElementById('<%= txtConPhoneNo.ClientID %>').focus();
                    document.getElementById('<%= txtConPhoneNo.ClientID %>').value = "";
                    return false;
                }
                if (!(ConfirmMobile.charAt(0) == "9" || ConfirmMobile.charAt(0) == "8" || ConfirmMobile.charAt(0) == "7" || ConfirmMobile.charAt(0) == "6")) {
                    Message('Error', ' Confirm Phone Number Starts with 6 or 7 or 8 or 9 only', 'error');
                    document.getElementById('<%= txtConPhoneNo.ClientID %>').focus();
                    document.getElementById('<%= txtConPhoneNo.ClientID %>').value = "";
                    return false;
                }
            }
            if (document.getElementById('<%= txtPhoneNo.ClientID %>').value != document.getElementById('<%= txtConPhoneNo.ClientID %>').value) {
                Message('Error', 'Phone Number Not Matched', 'error');
                document.getElementById('<%= txtConPhoneNo.ClientID %>').focus();
                document.getElementById('<%= txtConPhoneNo.ClientID %>').value = "";
                return false;
            }
            if (document.getElementById('<%= txtEmail.ClientID %>').value == "") {
                Message('Error', 'Please Enter Email-ID', 'error');
                document.getElementById('<%= txtEmail.ClientID %>').focus();
                return false;
            }
            var email = document.getElementById('<%= txtEmail.ClientID %>');
            var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;

            if (email.value != "" && !filter.test(email.value)) {
                Message('Error', 'Please Enter Valid Email-ID', 'error');
                document.getElementById('<%= txtEmail.ClientID %>').value = "";
                email.focus();
                return false;
            }

            if (document.getElementById('<%= txtConfirmEmail.ClientID %>').value == "") {
                Message('Error', 'Please Enter Confirm Email-ID', 'error');
                document.getElementById('<%= txtConfirmEmail.ClientID %>').focus();
                return false;
            }
            var Confirmemail = document.getElementById('<%= txtConfirmEmail.ClientID %>');
            var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            if (Confirmemail.value != "" && !filter.test(Confirmemail.value)) {
                Message('Error', 'Please Enter valid Confirm Email-ID', 'error');
                document.getElementById('<%= txtConfirmEmail.ClientID %>').value = "";
                Confirmemail.focus();
                return false;
            }
            if (document.getElementById('<%= txtEmail.ClientID %>').value != document.getElementById('<%= txtConfirmEmail.ClientID %>').value) {
                Message('Error', 'Email-ID Not Matched', 'error');
                document.getElementById('<%= txtConfirmEmail.ClientID %>').value = "";
                document.getElementById('<%= txtConfirmEmail.ClientID %>').focus();
                return false;
            }
        }

    </script>

    <%--textBox validations--%>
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
