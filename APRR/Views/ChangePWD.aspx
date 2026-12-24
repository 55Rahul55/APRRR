<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChangePWD.aspx.cs" Inherits="APRR.Views.ChangePWD" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
     <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />

    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
  
     <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />

   <link href="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
     <script type="text/javascript">
        function Message(title, msg, type) {
            Swal.fire(
                         {
                             title: title,

                             text: msg,
                             icon: type,

                         }
                     )
        };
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
             margin-bottom: 0px;            
        }
        .bleft {
            border-top-left-radius: 50px;
            border-bottom-left-radius: 50px; 
        }
        .bright {
            border-top-right-radius: 50px;
            border-bottom-right-radius: 50px; 
        }
        input[type="text"],
        input[type="password"] {
            border: 1px solid #ced4da !important;            
        }
        #txtusername, #txtpassword {
            border-left: transparent !important;
        }
        .input-group-text {
            background: transparent !important;
        }
        .registrationform {
            margin: 0px !important;
            border: none;
            border-radius: 15px;
            box-shadow: 0px 0px 5px #4796b5 !important;
        }
        .menu-wrap nav{height:auto;}
        .form-control,
        #btnLogin {
            padding: 0.6rem !important;
        }
        .fa-2x {
        font-size: 1.4em !important;
        color: #0d6efd !important;
        }
        .registrationform::before {
            content: "";
            position: absolute;
            top: 10%;
            left: -6%;
            width: 112%;
            height: 80%;
            background: #f1f3ff;
            z-index: -1;
            border-radius: 15px;
        }

        .copyright {
            position: absolute !important;
            bottom: 0px !important;
            width: 100vh;
        }

        main {
            min-height: 100vh;
        }
        
        header {
            background: #fff !important;
            height: fit-content !important;
        }
        @media screen and (max-width:480px){
    .copyright{
        position:unset !important;
    }
}
        @media screen and (max-width:968px) {
            .headertoggle.visiblemenu{
               
                padding:5px;
            }
            .menu-wrap .container:first-child {
                padding: 0px !important;
            }
            .login {
                margin-top: 60px;
            }  
        }

    </style>
    <style>
        /*only for before login css requiring body*/
.header-right-btns > ul > li:hover > a {
    color: #fff !important;
}
@media (min-width: 968px) {
    
    .header-right-btns.headertoggle {
        display: flex !important;
        gap: 40px;
    }

    .header-right-btns.headertoggle > ul.list-unstyled {
        background-color: #ff5e15;
        padding: 0px 10px;
        border-radius: 40px;
    }

    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
        color: #fff;
        line-height: 30px;
        font-weight: 400;
    }

    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
        min-width: 250px !important;
    }
}

@media (max-width: 768px) {
    .header-right-btns.headertoggle {
        display: flex !important;
    }
}
@media (max-width: 968px) {
    .header-right-btns.headertoggle {
        display: block;
        gap: 40px;
    }

    .header-right-btns.headertoggle ul.list-unstyled {
        background-color: #ff5e15;
        padding: 0px 5px;
        border-radius: 40px;
    }

    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children a {
        color: #fff;
        line-height: 30px;
        font-weight: 400;
    }

    .header-right-btns.headertoggle ul.list-unstyled li.menu-item-has-children ul {
        min-width: 250px !important;
    }
}
    </style>


</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server"></asp:ScriptManager>
        <asp:HiddenField ID="hfUserid" runat="server" />
        <asp:HiddenField ID="hfDBPassword" runat="server" />
        <div style="background: url('../assets/images/bg-5.png'); background-repeat: no-repeat; background-size: cover; height: 100%;background-position: center;">

            <main>
                <script src="/APRR/assets/js/header.js"></script>               
                <section style="margin-top: -10px;">
                    <div class="container login pswd">
                        <div class="row">
                        <div class="col-xs-12 col-sm-6 col-md-7 col-lg-7" style="margin-top: 1px; margin-left: 2px;">
                        <div id="pwdmessage" style="margin-right: 1%;" class="mt-md-5">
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
                                                   
                         <div class="col-md-4 registrationform" style="position: relative;">
                                    <div style=" position: relative;padding:20px 20px 20px 20px;">
                                        <h1 class="changepwdtitle" id="changepwdtitle" 
                                             style="background-color: transparent !important;
                                                    display: block !important;
                                                    text-align: center !important;
                                                    color: #ff5e15 !important;
                                                    font-size: 20px !important;
                                        ">Change Password</h1>
                                        <div class="oldpwd">
                                            
                                            <div class="input-group mb-3">
                                                <span class="input-group-text bleft"><i class="fa fa-key fa-2x" style="font-size: 15px !important;"></i></span>
                                                <asp:TextBox ID="txtCurrentPassword" runat="server" CssClass="form-control bright" TextMode="Password" MaxLength="15" placeholder="Enter Old Password"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="newpwd">
                                            
                                            <div class="input-group mb-3">
                                                <span class="input-group-text bleft"><i class="fa fa-lock fa-2x"></i></span>
                                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control bright" TextMode="Password" MaxLength="15"
                                                        placeholder="Enter New password" onkeyup="PasswordValidation()"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="confirmnewpwd">
                                           
                                            <div class="input-group mb-3">
                                                <span class="input-group-text bleft"><i class="fa fa-lock fa-2x"></i></span>
                                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control bright" TextMode="Password"
                                                        MaxLength="15" onkeyup="ConfirmPasswordValidation()" placeholder="Enter Confirm Password"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="mb-3">
                                                <asp:UpdatePanel ID="up1" runat="server">
                                                    <ContentTemplate>
                                                        <div class="row">
                                                            <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                                <asp:Image ID="imgCaptcha" runat="server" src="PWDCimage.aspx" TabIndex="3"
                                                                    Style="padding: 0px; width: 100%; border-radius: 3.25rem !important; height: 45px !important;" />
                                                             </div>
                                                            <div class="col-2 col-xs-2 col-sm-2 col-md-2 col-lg-2">
                                                                <asp:ImageButton ID="btnRefresh" runat="server" ImageUrl="../assets/images/refreshsymbol.png" Style="width: 43px;border:none;outline: none;" />
                                                             </div>
                                                            <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                                <asp:TextBox ID="txtCaptchaCode" runat="server" CssClass="form-control rounded-pill" MaxLength="5"
                                                                    placeholder="Enter Captcha" ></asp:TextBox>
                                                             </div>
                                                        </div>
                                                        <div class="row">                                                                
                                                                <%--<ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                                    TargetControlID="txtCaptchaCode" ValidChars="0123456789">
                                                                </ajax:FilteredTextBoxExtender>--%>
                                                            </div>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>                                           
                                        </div>
                                        <div class="">
                                            
                                                <asp:Button ID="btnUpdate" runat="server" class="btn btn-primary rounded-pill btn-block"
                                                    Text="UPDATE" OnClientClick="return validatedata(event);" OnClick="btnUpdate_Click" style="padding: 0.6rem;width: 100%;font-weight: 700;" />                                                     
                                        </div>
                                        <div class="mt-1">  
                                            <asp:Label ID="ErrorMessage" runat="server" Style="color: red;"></asp:Label>
                                        </div>
                                    </div>
                                </div>
                       
                    </div>

                         </div>
                </section>
                <div class="copyright w-100 text-center bg-color6 position-relative">
                    <div class="container">
                        <div class="row ">
                            <div class="col-lg-6 col-sm-6 col-md-6">
                               <p style="text-align: left;"><i class="fa fa-copyright"></i> Commissioner Rehabilitation & Resettlement 2023 || All Rights Reserved.</p>
                            </div>
                            <div class="col-lg-6 col-sm-6 col-md-6">
                              <p style="text-align:right;">Designed &amp; Developed by <img class="aptonline" src="../assets/images/ap-logo.png" alt="image"></p>
                            </div>
                         </div>
                    </div>
               </div>
            </main>
            <script src="/APRR/assets/js/md5.js"></script>
            <script>
                $(document).ready(function () {
                    $("#btnLogin").click(function () {
                        var txtusername = $("#txtusername");
                        if (txtusername.val() == "") {
                            alert("Please enter username");
                            txtusername.focus();
                            return false;
                        }

                        var txtpassword = $("#txtpassword");

                        if (txtpassword.val() == "") {
                            alert("Please enter password");
                            txtpassword.focus();
                            return false;
                        }

                        var txtcaptcha = $("#txtcaptcha");

                        if (txtcaptcha.val() == "") {
                            alert("Please enter Captcha");
                            txtcaptcha.focus();
                            return false;
                        }


                    });

                });


                function EncryptPassword(e) {
                    //debugger;
                    if (e.keyCode == 13) {
                        if (document.getElementById('txtpassword').value != '') {
                            var pwd = document.getElementById('txtpassword').value;
                            var enc_pwd = MD5(pwd);
                            document.getElementById('txtpassword').value = enc_pwd;
                        }
                        return true;
                    }
                }

                function EncryptPassword1(e) {
                    //debugger;
                    if (e.keyCode != 13) {
                        if (document.getElementById('txtpassword').value != '') {
                            var pwd = document.getElementById('txtpassword').value;
                            var enc_pwd = MD5(pwd);
                            document.getElementById('txtpassword').value = enc_pwd;
                        }
                        return true;
                    }
                }


            </script>


        </div>

         <script type="text/javascript">
        $('.mobiletoggle').click(function (e) {
            //alert('hi');
            e.preventDefault();
            //$('.headertoggle').css('display', 'block');
            $('.headertoggle').toggleClass('visiblemenu');
            //$('');
        });
    </script>
        <style>
            #changepwdtitle {
                background-color: transparent !important;
                display: block !important;
                text-align: center !important;
                color: #ff5e15 !important;
                font-size: 20px !important;
            }
            @media (max-width: 968px) {
                section {
                    margin-top: 100px;
                }
                .topbar {
                    display: none;
                }
                .menu-wrap {
                    margin-top: 0px;
                }
                .menu-wrap {
                    background-color: #ebebeb !important;
                }
                .copyright p {
                    text-align: center !important;
                }
                .registrationform {
                    margin-bottom:20px !important;
                }
                 .rspn-mnu-btn {
                    height: 2.2rem !important;
                    margin: 0px !important;
                }
            }
            footer {
                display: none!important;
            }
        </style>
    </form>
</body>
</html>
<script type="text/javascript">
            $(document).ready(function () {
                PasswordValidation();
                var Password   =   document.getElementById('<%= txtNewPassword.ClientID %>').value;
                var ConfirmPwd = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;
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

                var Password =   document.getElementById('<%= txtNewPassword.ClientID %>').value;
                var ConfirmPwd = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;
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

                var Password = document.getElementById('<%= txtNewPassword.ClientID %>').value;

                var ConfirmPwd = document.getElementById('<%= txtConfirmPassword.ClientID %>').value;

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
