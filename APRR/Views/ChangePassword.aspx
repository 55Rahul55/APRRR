<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true"
    CodeBehind="ChangePassword.aspx.cs" Inherits="APRR.Views.ChangePassword" %>

<%--<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>--%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <script type="text/javascript">
        function SuccessMsg() {
            Message('Success', 'Password Changed Successfully', 'Success');
        }
    </script>
    <style>
        .valid {
            color: green;
            font-size: medium;
        }

            .valid:before {
                position: relative;
                left: -35px;
            }

        .invalid {
            color: red;
            font-size: medium;
        }

            .invalid:before {
                position: relative;
                left: -35px;
            }
    </style>

    <script type="text/javascript">

        function validatedata(e) {

            var OldPassword = document.getElementById('<%= txtCurrentPassword.ClientID %>').value;
            if (OldPassword == "" || OldPassword == null) {
                alert("Please Enter Old Password")
                //Message('Error', 'Please Enter Old Password', 'error');
                document.getElementById('<%= txtCurrentPassword.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var NewPassword = document.getElementById('<%= txtNewPassword.ClientID %>').value;
            var filter = /^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z])(?=.*[@$^#!%*?&])([a-zA-Z0-9@$^#!%*?&]{8,20}$)/;
            if (NewPassword == "" || NewPassword == null) {
                alert("Please Enter New Password")
                document.getElementById('<%= txtNewPassword.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (NewPassword != "" && NewPassword.length < 6) {
                alert("Minimum 6 characters required in New Password")
                document.getElementById('<%= txtNewPassword.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (NewPassword != "" && !filter.test(NewPassword)) {
                //Message('Error', 'New Password should contain atleast 1 alphabet,1 number and 1 special character', 'error');
                alert("New Password should contain atleast 1 alphabet,1 number and 1 special character")
                document.getElementById('<%= txtNewPassword.ClientID %>').value = "";
                document.getElementById('<%= txtNewPassword.ClientID %>').focus();
               return false;
           }
           else if (NewPassword != "" && OldPassword != "" && NewPassword == OldPassword) {
               alert("New Password & Old Password should not be equal")
               document.getElementById('<%= txtNewPassword.ClientID %>').focus();
                    //new lines
                    document.getElementById('<%=txtConfirmPassword.ClientID %>').value = "";
                    document.getElementById('<%=txtNewPassword.ClientID %>').value = "";
                    e.preventDefault();
                    return false;
                }

            var ConfirmPassword = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;
            if (ConfirmPassword == "" || ConfirmPassword == null) {
                alert("Please Enter Confirm Password")
                document.getElementById('<%= txtConfirmPassword.ClientID %>').focus();
                e.preventDefault();
                return false;
            }



            if (NewPassword != "" && ConfirmPassword != "" && NewPassword != ConfirmPassword) {
                alert("New Password does not match with Confirm Password")
                document.getElementById('<%= txtConfirmPassword.ClientID %>').focus();
                document.getElementById('<%=txtConfirmPassword.ClientID %>').value = "";
                document.getElementById('<%=txtNewPassword.ClientID %>').value = "";
                e.preventDefault();
                return false;
            }

            var CaptchaCode = document.getElementById('<%= txtCaptchaCode.ClientID %>').value;
            if (CaptchaCode == "" || CaptchaCode == null) {
                alert("Please Enter Captcha Code")
                document.getElementById('<%= txtCaptchaCode.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

        }

    </script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
        }
    </style>
    <style>
        .form-control {
            margin-bottom: 0px;
        }

        .erromsg {
            color: red;
            font-size: 12px;
            display: block;
        }

        .modalBackground {
            background-color: Black;
            filter: alpha(opacity=40);
            opacity: 0.4;
        }

        .modalPopup {
            background-color: #FFFFFF;
            width: 300px;
            border: 3px solid #0DA9D0;
        }

            .modalPopup .header {
                background-color: #2FBDF1;
                height: 30px;
                color: White;
                line-height: 30px;
                text-align: center;
                font-weight: bold;
            }

            .modalPopup .body {
                min-height: 50px;
                line-height: 30px;
                text-align: center;
                font-weight: bold;
            }

            .modalPopup .footer {
                padding: 3px;
            }

            .modalPopup .yes, .modalPopup .no {
                height: 23px;
                color: White;
                line-height: 23px;
                text-align: center;
                font-weight: bold;
                cursor: pointer;
            }

            .modalPopup .yes {
                background-color: #2FBDF1;
                border: 1px solid #0DA9D0;
            }

            .modalPopup .no {
                background-color: #9F9F9F;
                border: 1px solid #5C5C5C;
            }

        .modal-open .modal {
            /*overflow-x: hidden;
            overflow-y: auto;*/
            background: #1514148a !important;
        }

        .modal.show .modal-dialog {
        }

        .modal-content {
            text-align: center;
            /*height: 100vh;*/
            /*overflow: auto;*/
        }

        .modal-dialog {
            /*margin-right: 2800px !important;
           
           padding-right:100px;*/
            width: 30%;
            position: fixed;
            top: 30%;
            left: 35%;
            /*margin: 0 auto !important;*/
        }

        @media screen and (max-width:968px) {
            .registrationform {
                min-height: 345px;
            }
        }

        /*#pwdmessage ol li {
            color: red !important;
        }*/
        .registrationform {
            padding:20px !important;
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release"></asp:ScriptManager>
    <section class="contact-box">
        <!-- design code -->
        <div class="container-fluid">
            <div class="bg-white registrationform">
                <div class="d-flex justify-content-center">
                     
                    <div class="col-xs-12 col-sm-6 col-md-6 col-lg-6" style="margin-top: 1px; margin-left: 2px;">
                        <h5 class="text-center formmainheading mb-3">Change Password</h5>
                        <div id="pwdmessage" style="margin-right: 1%;">
                            <div style="color: red !important">
                                <h4 style="display: inline-block; font-size: 20px; border-bottom: 2px dashed #aba1a1;">Password :</h4>

                                <ol style="margin-left: -16px">
                                    <li id="upper">Atleast one Lower Case (a-z) and one Upper Case (A-Z)</li>
                                    <li id="number">Atleast one Number (0-9)</li>
                                    <li id="special">Atleast one Special Character (Ex. !@#%*.)</li>
                                    <li id="mini">Minimum 6 characters in length</li>
                                    <li id="same">New Password & Confirm Password should be same</li>
                                </ol>

                            </div>
                        </div>
                    </div>
                    <div class="col-xs-12 col-sm-6 col-md-3 col-lg-3">
                        <div class="row mt-5">

                            <div class="form-group">
                                <div class="">
                                    <label class="form-label">Old Password : </label>


                                    <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="15" placeholder="Enter Old Password"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <div class="">
                                    <label class="form-label">New Password : </label>


                                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control" TextMode="Password" MaxLength="15"
                                        placeholder="Enter New password" onkeyup="PasswordValidation()"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <div class="">
                                    <label class="form-label">Confirm Password : </label>


                                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"
                                        MaxLength="15" placeholder="Enter Confirm Password" onkeyup="ConfirmPasswordValidation()"></asp:TextBox>


                                </div>
                            </div>
                        </div>
                        <div class="mb-3">

                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                <ContentTemplate>
                                    <%--<label for="username" class="form-label">Captcha :</label>--%>
                                    <div class="row" style="margin-top: 10px">
                                        <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                            <asp:Image ID="Image1" runat="server" src="CImage.aspx" TabIndex="3"
                                                Style="padding: 0px; width: 100%; border-radius: 3.25rem !important; height: 45px !important;" />
                                        </div>
                                        <div class="col-2 col-xs-2 col-sm-2 col-md-2 col-lg-2">
                                            <%--<img src="../assets/images/refreshsymbol.png" />--%>
                                            <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="../assets/images/refreshsymbol.png" Style="width: 43px; border: none; outline: none;" />
                                        </div>
                                        <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                            <%-- <input type="text" class="form-control rounded-pill" id="txtcaptcha" runat="server" onkeypress="SetFocus();" autocomplete="off"
                                                placeholder="Captcha" />--%>
                                            <asp:TextBox ID="txtCaptchaCode" runat="server" autocomplete="off" class="form-control rounded-pill" MaxLength="5"
                                                placeholder="Enter Captcha" onkeypress="SetFocus();"></asp:TextBox>
                                        </div>


                                    </div>

                                </ContentTemplate>
                            </asp:UpdatePanel>

                        </div>
                        <!--<div class="row">
                                        <div class="col-md-12">

                                            <asp:UpdatePanel ID="up1" runat="server">
                                                <ContentTemplate>

                                                    <label for="username" class="form-label">Captcha :</label>
                                                    <div class="row">


                                                        <div class="col-md-3 col-lg-5">
                                                            <asp:Image ID="imgCaptcha" runat="server" src="PWDCimage.aspx" TabIndex="3"
                                                                Style="padding: 0px; width: 100%; border-radius: .25rem !important; height: 36px;" />

                                                        </div>
                                                        <div class="col-md-3 col-lg-2 text-center">
                                                            <asp:ImageButton ID="btnRefresh" runat="server" ImageUrl="~/Images/refreshsymbol.png" Style="width: 30px; margin-top: 6px;" />
                                                        </div>
                                                        <div class="col-md-3 col-lg-5">


                                                            <asp:TextBox ID="txtCaptchaCodes" runat="server" CssClass="form-control" MaxLength="5"
                                                                placeholder="Enter Captcha"></asp:TextBox>
                                                           
                                                        </div>


                                                    </div>

                                                </ContentTemplate>
                                            </asp:UpdatePanel>
                                        </div>

                                    </div>-->
                        <div class="row">
                            <div class="col-md-12">
                                <label for="aaaaa" class="form-label" style="visibility: hidden;">sasdadssdfsdffgdfd</label>
                                <asp:Button ID="btnUpdate" runat="server" class="btn btn-primary waves-effect waves-light"
                                    Text="Update" OnClientClick="return validatedata(event);" OnClick="btnUpdate_Click" Style="float: right" />

                            </div>
                        </div>

                        <div class="col-sm-offset-2">

                            <asp:Label ID="ErrorMessage" runat="server" Style="color: red;"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%-- design code end --%>

        <!-- Modal -->
        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <%--<div class="modal-header">
                            <h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                        </div>--%>
                    <div class="modal-body">
                        <span style="color: green">Password Changed Successfully</span>
                    </div>
                    <div class="modal-footer">
                        <%--<button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>--%>
                        <center> <a href="/APRR/Views/Login.aspx"><button type="button" class="btn btn-primary">Ok</button></a></center>
                    </div>
                </div>
            </div>
        </div>

        <script type="text/javascript">
            $(document).ready(function () {
                PasswordValidation();
                var Password = $("#ContentPlaceHolder1_txtNewPassword").val();
                var ConfirmPwd = $("#ContentPlaceHolder1_txtConfirmPassword").val();
                if (Password != "" && ConfirmPwd != "") {
                    if (ConfirmPwd = "" && Password.match == ConfirmPwd.match) {
                        same.classList.remove("valid");
                        same.classList.add("invalid");
                    } else {
                        same.classList.remove("invalid");
                        same.classList.add("valid");
                    }
                }
                else {

                    same.classList.remove("valid");
                    same.classList.add("invalid");
                }
            });
            function PasswordValidation() {

                var Password = $("#ContentPlaceHolder1_txtNewPassword").val();
                var ConfirmPwd = $("#ContentPlaceHolder1_txtConfirmPassword").val();
                var lower = /[a-z]/g;
                var Upper = /[A-Z]/g;
                //Upper and Lower
                if (Password.match(lower) && Password.match(Upper)) {
                    upper.classList.remove("invalid");
                    upper.classList.add("valid");
                } else {
                    upper.classList.remove("valid");
                    upper.classList.add("invalid");
                }
                if (Password != "" && ConfirmPwd != "") {
                    if (Password.match != ConfirmPwd.match) {
                        same.classList.remove("valid");
                        same.classList.add("invalid");

                    }
                    else {

                        same.classList.remove("valid");
                        same.classList.add("invalid");
                    }

                }
                else {

                    same.classList.remove("valid");
                    same.classList.add("invalid");
                }




                //Number
                var Num = /[0-9]/g;
                if (Password.match(Num)) {
                    number.classList.remove("invalid");
                    number.classList.add("valid");
                } else {
                    number.classList.remove("valid");
                    number.classList.add("invalid");
                }

                //Special Characters
                var spl = /[!@#$%^&*]/g;
                if (Password.match(spl)) {
                    special.classList.remove("invalid");
                    special.classList.add("valid");
                } else {
                    special.classList.remove("valid");
                    special.classList.add("invalid");
                }


                if (Password.length >= 6) {
                    mini.classList.remove("invalid");
                    mini.classList.add("valid");
                }
                else {
                    mini.classList.remove("valid");
                    mini.classList.add("invalid");
                }


            }
            function ConfirmPasswordValidation() {

                var Password = $("#ContentPlaceHolder1_txtNewPassword").val();
                var ConfirmPwd = $("#ContentPlaceHolder1_txtConfirmPassword").val();

                if (Password != "" && ConfirmPwd != "" && Password.match == ConfirmPwd.match) {
                    if (!ConfirmPwd.match(Password)) {
                        same.classList.remove("valid");
                        same.classList.add("invalid");

                    }
                    else if (ConfirmPwd.match(Password)) {

                        same.classList.remove("invalid");
                        same.classList.add("valid");
                    }
                    else {

                        same.classList.remove("valid");
                        same.classList.add("invalid");
                    }

                }
                else {

                    same.classList.remove("valid");
                    same.classList.add("invalid");
                }
            }
        </script>

        <script type="text/javascript">



            function EncryptPassword1_CNF(ele, rno) {
                //debugger;
                var element = $("#" + ele + "");
                if (element.keyCode != 13) {
                    var pwdval = element.val();
                    if (pwdval != '') {
                        var pwd = $.trim(pwdval);
                        var enc_pwd = ($.md5(pwd));
                        element.val(enc_pwd);
                    }
                    return true;
                }
            }

            function EncryptPassword1_OPWD(ele, rno) {
                //debugger;
                var element = $("#" + ele + "");
                if (element.keyCode != 13) {
                    var pwdval = element.val();
                    if (pwdval != '') {
                        var pwd = $.trim(pwdval);
                        var enc_pwd = $.md5($.md5(pwd) + rno);
                        element.val(enc_pwd);
                    }
                    return true;
                }
            }

            function EncryptPassword1_Newpwd(ele, rno) {
                //debugger;
                var element = $("#" + ele + "");
                if (element.keyCode != 13) {
                    var pwdval = element.val();
                    if (pwdval != '') {
                        var pwd = $.trim(pwdval);
                        var enc_pwd = ($.md5(pwd));
                        $("#ContentPlaceHolder1_hdncnfpwd").val(enc_pwd);

                        // element.val(enc_pwd);
                    }
                    return true;
                }
            }

        </script>
    </section>
</asp:Content>


