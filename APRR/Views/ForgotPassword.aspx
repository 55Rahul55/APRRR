<%@ Page Language="C#" AutoEventWireup="true" EnableEventValidation="false" CodeBehind="ForgotPassword.aspx.cs" Inherits="APRR.Views.ForgotPassword" %>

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

    <%--<link rel="stylesheet" href="/eRR/assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <%--<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.6.2/css/font-awesome.min.css"
        integrity="sha384-aNUYGqSUL9wG/vP7+cWZ5QOM4gsQou3sBfWRr/8S3R1Lv0rysEmnwsRKMbhiQX/O" crossorigin="anonym--%>
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <script src="../assets/js/jquery.min.js"></script>
    <%--<script src="/APRR/assets/js/jquery.min.js"></script>--%>
    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/assets/libs/jquery/jquery.min.js"></script>
    <link href="../assets/css/latest-style.css" rel="stylesheet" />

    <link href="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.js"></script>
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

    <script>

    </script>
    <style>
        .modal-box {
            display: none;
            position: absolute;
            z-index: 1000;
            width: 98%;
            background: white;
            border-bottom: 1px solid #aaa;
            border-radius: 4px;
            box-shadow: 0 3px 9px rgba(0, 0, 0, 0.5);
            border: 1px solid rgba(0, 0, 0, 0.1);
            background-clip: padding-box;
        }

            .modal-box header,
            .modal-box .modal-header {
                padding: 1.25em 1.5em;
                border-bottom: 1px solid #ddd;
            }

                .modal-box header h3,
                .modal-box header h4,
                .modal-box .modal-header h3,
                .modal-box .modal-header h4 {
                    margin: 0;
                }

            .modal-box .modal-body {
                padding: 2em 1.5em;
            }

            .modal-box footer,
            .modal-box .modal-footer {
                padding: 1em;
                border-top: 1px solid #ddd;
                background: rgba(0, 0, 0, 0.02);
                text-align: right;
            }

        .modal-overlay {
            opacity: 0;
            filter: alpha(opacity=0);
            position: absolute;
            top: 0;
            left: 0;
            z-index: 900;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.3) !important;
        }

        a.close {
            line-height: 1;
            font-size: 1.5em;
            position: absolute;
            top: 5%;
            right: 2%;
            text-decoration: none;
            color: #bbb;
        }

            a.close:hover {
                color: #222;
                -webkit-transition: color 1s ease;
                -moz-transition: color 1s ease;
                transition: color 1s ease;
            }

        @media (min-width: 32em) {
            .modal-box {
                width: 70%;
            }
        }
    </style>
    <style>
        .form-control {
            margin-bottom: 20px;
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
                min-height: 150px;
                line-height: 130px;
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
            /*-webkit-transform: translate(0, 0);
            transform: translate(0, 0);
            margin-top: 0px;*/
            /*height: 100vh;
            overflow: auto;*/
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
        @media(max-width:480px){
            .forg{width:100% !important;}
        }
    </style>
    <style>
        .form-control {
            margin-bottom: 20px;
        }



        main {
            min-height: 100vh;
        }

        header {
            background: #fff !important;
            height: fit-content !important;
        }
    </style>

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
        .menu-wrap nav{
            height:auto;
        }
        main {
            min-height: 100vh;
        }
        /*.login .registrationform{
            background:url(../assets/images/login-bg.jpg);
        }*/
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
    <style>
        .table-striped > tbody > tr:nth-of-type(odd) > * {
            background-color: #f5f5f5 !important;
        }
        .table-striped > tbody > tr:nth-of-type(even) > * {
            background-color: rgba(0,0, 0, 0.075) !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="sm1" runat="server">
        </asp:ScriptManager>

        <div style="background: url('../assets/images/bg-5.png'); background-repeat: no-repeat; background-size: cover; height: 100%;background-position: center;">
            <main>
            <script src="/APRR/assets/js/header.js"></script>
            <section style="margin-top: 50px !important;">
                <div class="container login">
                        <div class="d-flex justify-content-center align-items-center">
                        <div class="col-md-4 registrationform" style="position: relative;">
                            <div class="forg" style="position: relative;padding:50px 20px 20px 20px;text-align:center">
                                <h1>Forgot Password</h1>
                                <div class="dept-prf">
                                        <img src="../assets/images/user-3d.png" style="padding: 9px !important; border-radius: 0px !important;" />
                                    </div>
                                <div class="input-group mb-3">
                                    <%--<label class=""><b>User Name :</b> <span style="color: red">*</span></label>--%>
                                    <span class="input-group-text bleft"><i class="fa fa-user fa-2x"></i></span>
                                    <asp:TextBox ID="txtname" runat="server" CssClass="form-control" placeholder="Enter User Name" MaxLength="50" 
                                        autocomplete="off" OnTextChanged="txtname_TextChanged" AutoPostBack="true"></asp:TextBox>
                                </div>
                                <div class="input-group mb-3">
                                    <%--<label class=""><b>Mobile Number :</b> <span style="color: red">*</span></label>--%>
                                    <span class="input-group-text bleft"><i class="fa fa-phone fa-2x"></i></span>
                                    <asp:TextBox ID="txtmbl" runat="server" CssClass="form-control" placeholder="Enter Mobile Number" ReadOnly="true"
                                        MaxLength="10" onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>

                                </div>

                                <div style="text-align:right">


                                    <%--OnClick="btnotp_Click"--%>
                                    <asp:Button ID="btnotp" runat="server" class="btn btn-primary "
                                        Text="Send OTP" OnClientClick="return validatedata(event)" OnClick="btnotp_Click" />


                                    <span id="lbldemo" style="color:red"></span>
                                    <span id="Resendlbldemo" style="color:red"></span>
                                </div>
                                <br />
                                <%--<asp:UpdatePanel ID="up1" runat="server">
                                    <ContentTemplate>--%>
                                        <div id="divOTP" runat="server">

                                            <div class="">
                                                <div class="">
                                                    <span>

                                                        <%--<asp:Button ID="btnResend" runat="server" class="btn btn-primary " Style="float: right"
                                                            Text="Resend OTP" OnClientClick="return OnResend(this); return false;" OnClick="btnResend_Click1" />--%>
                                                        <asp:Button ID="btnResend" runat="server" class="btn btn-primary " Style="float: right"
                                                            Text="Resend OTP" OnClientClick="return validatedata(event)" OnClick="btnResend_Click" />
                                                    </span>
                                                </div>
                                                <br />
                                                <br />
                                                <div style="margin-bottom:10px">
                                                    <label class="form-label"><b>Enter OTP :</b> <span style="color: red">*</span></label>
                                                    <%--<input type="text" class="form-control" id="txtOTP" runat="server" placeholder="Enter username">--%>
                                                    <asp:TextBox ID="txtOTP" runat="server" CssClass="form-control" placeholder="Enter OTP" MaxLength="6" autocomplete="off"></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender2" runat="server" Enabled="True"
                                                        TargetControlID="txtOTP" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>

                                                </div>
                                                <div class="mb-3">

                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                            <ContentTemplate>
                                                <%--<label for="username" class="form-label">Captcha :</label>--%>
                                                <div class="row">
                                                    <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                        <asp:Image ID="Image1" runat="server" src="CImage.aspx" TabIndex="3"
                                                            Style="padding: 0px; width: 100%; border-radius: 3.25rem !important; height: 45px !important;" />
                                                    </div>
                                                    <div class="col-2 col-xs-2 col-sm-2 col-md-2 col-lg-2">
                                                        <%--<img src="../assets/images/refreshsymbol.png" />--%>
                                                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="../assets/images/refreshsymbol.png" Style="width: 43px;border:none;outline: none;" />
                                                    </div>
                                                    <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                       <%-- <input type="text" class="form-control rounded-pill" id="txtcaptcha" runat="server" onkeypress="SetFocus();" autocomplete="off"
                                                            placeholder="Captcha" />--%>
                                                        <asp:TextBox ID="txtCaptchaImgCode" runat="server" CssClass="form-control" MaxLength="5" placeholder="Enter Captcha" autocomplete="off"></asp:TextBox>

                                                        <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                            TargetControlID="txtCaptchaImgCode" ValidChars="0123456789">
                                                        </ajax:FilteredTextBoxExtender>
                                                    </div>


                                                </div>

                                            </ContentTemplate>
                                        </asp:UpdatePanel>

                                    </div>
                                                

                                                <!-- Modal -->
                                                <!-- Modal End  validatePwd-->





                                                <div class="divUpdate">

                                                    <asp:Button ID="btnupdate" runat="server" OnClientClick="return validatePwd(event)" class="btn btn-primary " OnClick="btnupdate_Click"
                                                        Text="Update" style="display: block; width: 100%;"/>
                                                </div>


                                                <%--<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-body">
                                                                <span style="color: green">Password Updated Successfully</span>
                                                            </div>
                                                            <div class="modal-footer">
                                                               
                                                                <input type="button" value="OK" class="btn btn-primary" onclick="return Navigate();" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>--%>
                                            </div>
                                           
                                            <%--<div id="popup" class="modal-box">
                                                <header>
                                                    <a href="#" class="js-modal-close close">×</a>
                                                    <h3>Modal Title</h3>
                                                </header>
                                                <div class="modal-body">
                                                    <p>Modal Body</p>
                                                </div>
                                                <footer>
                                                    <a href="#" class="js-modal-close">Close Button</a>
                                                </footer>
                                            </div>--%>
                                            <div class="col-sm-offset-2">

                                                <asp:Label ID="ErrorMessage" runat="server" Style="color: red;"></asp:Label>
                                            </div>

                                        </div>
                                   <%-- </ContentTemplate>
                                </asp:UpdatePanel>--%>


                            </div>
                        </div>
                    </div>
                </div>

            </section>
            <script src="/APRR/assets/js/footer.js"></script>
            </main>

        </div>
    </form>
</body>
<script type="text/javascript">
    var global = 0;
    function OnResend(obj) {
        ResendSetTimer();
        var obj = obj.id;
        if (obj == "btnResend") {
            global++;
            if (global >= 2) {
                //$("#Resendlbldemo").show();
                //$("#btnResend").attr("disabled", true);
                //$("#Resendlbldemo").hide();
                return false;
            }
        }

    }
    $(function () {


    });
    function validateAlphabets() {
        var ch = String.fromCharCode(event.keyCode);
        var filter = /[A-Za-z ]/;
        if (!filter.test(ch)) {
            event.returnValue = false;
        }
    }

    function ResendSetTimer() {
        var timeLeft = 59;
        var elem = document.getElementById('Resendlbldemo');
        var timerId = setInterval(countdown, 1000);

        function countdown() {
            if (timeLeft == -1) {
                clearTimeout(timerId);
                $("#Resendlbldemo").hide();

            }
            else {
                elem.innerHTML = timeLeft + ' seconds remaining for Resend OTP';
                timeLeft--;

            }

        }

    }
    function SetTimer(obj) {

        var timeLeft = 59;
        var elem = document.getElementById('lbldemo');
        var timerId = setInterval(countdown, 1000);

        function countdown() {
            if (timeLeft == -1) {
                clearTimeout(timerId);
                $("#lbldemo").hide();
                EnableResendOTPButton();
            }
            else {
                elem.innerHTML = timeLeft + ' seconds remaining for Resend OTP';
                timeLeft--;

            }

        }

    }

    function EnableResendOTPButton() {
        $("#btnResend").attr("disabled", false);
        return false;
    }
    $(document).ready(function () {
        //$("#divOTP").hide();
        return false;
    });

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




    function validatedata(e)
    {

        if (document.getElementById('<%= txtname.ClientID %>').value == "") {
            alert('Please Enter User Name ');
            document.getElementById('<%= txtname.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        if (document.getElementById('<%= txtmbl.ClientID %>').value == "") {
            alert('Please Enter Mobile Number');
            document.getElementById('<%= txtmbl.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        //$("#btnotp").hide();
        //$("#divOTP").show();
        //$("#btnResend").attr("disabled", true);

        //SetTimer(e);
        //return false;
    }

    function validatePwd(e) {

        if (document.getElementById('<%= txtname.ClientID %>').value == "") {
            alert('Please Enter User Name ');
            document.getElementById('<%= txtname.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        if (document.getElementById('<%= txtmbl.ClientID %>').value == "") {
            alert('Please Enter Mobile Number');
            document.getElementById('<%= txtmbl.ClientID %>').focus();
            e.preventDefault();
            return false;
        }

        if (document.getElementById('<%= txtOTP.ClientID %>').value == "") {
            alert('Please Enter OTP');
            document.getElementById('<%= txtOTP.ClientID %>').focus();
            e.preventDefault();
            return false;
        }

        if (document.getElementById('<%= txtCaptchaImgCode.ClientID %>').value == "") {
            alert('Please Enter Captcha');
            document.getElementById('<%= txtCaptchaImgCode.ClientID %>').focus();
            e.preventDefault();
            return false;
        }
        
    }

    function MyFunction() {
        $('#exampleModal').modal('show');
        return false;
    }
    function Navigate() {
        //<a href="/eRR/Views/Login.aspx"></a>
        window.location = "/APRR/Views/Login.aspx";
        return false;
    }

    function OpenModalpopup() {
        var appendthis = ("<div class='modal-overlay js-modal-close'></div>");

        $('a[data-modal-id]').click(function (e) {
            e.preventDefault();
            $("body").append(appendthis);
            $(".modal-overlay").fadeTo(500, 0.7);
            //$(".js-modalbox").fadeIn(500);
            var modalBox = $(this).attr('data-modal-id');
            $('#' + modalBox).fadeIn($(this).data());
        });


        $(".js-modal-close, .modal-overlay").click(function () {
            $(".modal-box, .modal-overlay").fadeOut(500, function () {
                $(".modal-overlay").remove();
            });
        });

        $(window).resize(function () {
            $(".modal-box").css({
                top: ($(window).height() - $(".modal-box").outerHeight()) / 2,
                left: ($(window).width() - $(".modal-box").outerWidth()) / 2
            });
        });

        $(window).resize();

    }


</script>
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
            
        </style>
    <style type="text/css">
        @media (max-width: 968px) {
            .topbar {
                display: none;
            }
        }
        #txtname,
        #txtmbl {
            border-top-right-radius: 30px;
            border-bottom-right-radius: 30px;
        }
        footer {
                display: none!important;
            }
    </style>
</html>
