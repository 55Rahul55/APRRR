<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="GrievanceVIP.aspx.cs" Inherits="APRR.Views.GrievanceRR" %>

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
    <script src="../assets/js/ValidationJScript.js"></script>
    <%--<link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link href="../assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/sweetalert2.min.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/SwalContent.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <script src="../assets/bootstrap/jquery.min.js"></script>

    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />

    <style>
        /*header {
            height: 150px;
        }*/

        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
        }

        .copyright {
            position: absolute !important;
            bottom: 0px;
        }

        .card table tr td:first-child, .card table tr td:last-child {
            text-align: center;
        }

        .card table thead {
            color: #fff;
            background: #003f6f;
        }

        body {
            min-height: 100vh;
        }

        .main-tab h3 {
            padding: 15px;
            background-color: #003f6f;
            color: white;
            text-align: center;
            font-size: 20px;
        }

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

        .para {
            word-break: break-all;
        }

        .form-control {
            background-color: transparent;
            border: 1px solid #5a688f;
        }

        header .menu-wrap {
            background-image: linear-gradient(90deg, rgba(0, 63, 111) 36%,rgba(75, 209, 80)) 100%);
        }

        .solutions-list > li > h4 {
            color: #fff;
        }

        @media (min-width: 768px) {
            .logo {
                min-height: 50px;
            }
        }

        @media (min-width: 769px) {
            .logo {
                min-height: 115px;
            }
        }

        @media(max-width:480px) {
            .left-img {
                width: 50% !important;
            }

            .right-img {
                width: 50% !important;
            }
        }

        p {
            text-align: justify;
            text-justify: inter-word;
        }

        @media screen and (max-width:968px) {
            .menu-wrap {
                padding: 23px !important;
                margin-top: 0px !important;
            }

            nav .list-unstyled {
                z-index: 1111;
            }
        }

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

        .nav-pills .nav-link.active, .nav-pills .show > .nav-link {
            background: none !important;
        }

        .nav-pills .nav-link {
            border-radius: 0px;
            border: 0;
            margin: 0px 10px;
            color: none;
            padding: 4px 14px;
        }

        .copyright {
            position: initial !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <div>
            <asp:ScriptManager ID="ScriptManager1" runat="server">
            </asp:ScriptManager>
            <script src="/APRR/assets/js/header.js"></script>
            <div class="container">
                <div class="card-style1" style="padding-top: 18px; margin-top: 42px; margin-bottom: 18px; position: relative">
                    <div style="text-align: center">
                        <img src="../assets/images/vip%20grievance.png" style="width: 250px" />
                    </div>
                    <a href="Grievances.aspx" class="btn btn-primary" style="position: absolute; top: 18px; right: 18px"><i class="fa fa-arrow-left" aria-hidden="true">&nbsp Back</i></a>

                    <div class="row">
                        <div class="col-sm-4">
                            <label class="lblVIP">Enter VIP Name <span style="color: red">*</span></label>
                            <asp:TextBox ID="txtvipname" runat="server" MaxLength="25" onkeypress="return onlyAlphabets(this);" Autocomplete="off" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label class="lblvipDesigne">Enter VIP Desgination<span style="color: red">*</span></label>
                            <asp:TextBox ID="txtdesignation" runat="server" onkeypress="return onlyAlphabets(this);" MaxLength="25" Autocomplete="off" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label class="lblVIP">Select VIP Office <span style="color: red">*</span></label>
                            <asp:DropDownList ID="ddlvipffice" runat="server" CssClass="form-control" Autocomplete="off" RepeatDirection="Vertical">
                                <asp:ListItem Value="0" Text="--Select--"></asp:ListItem>
                                <asp:ListItem Value="1" Text="PMO"></asp:ListItem>
                                <asp:ListItem Value="2" Text="CMO"></asp:ListItem>
                                <asp:ListItem Value="3" Text="District Collector"></asp:ListItem>
                                <asp:ListItem Value="4" Text="Project Administrator & Ex Officio Joint Collector"></asp:ListItem>
                                <asp:ListItem Value="5" Text="MP"></asp:ListItem>
                                <asp:ListItem Value="6" Text="MLA"></asp:ListItem>
                                <asp:ListItem Value="7" Text="Others"></asp:ListItem>
                            </asp:DropDownList>

                        </div>
                    </div>

                    <div class="row">
                        <div class="col-sm-4">
                            <label class="lblVIP">Enter Full Name <span style="color: red">*</span></label>
                            <asp:TextBox ID="txtName" runat="server" AutoComplete="off" onkeypress="return onlyAlphabets(this);" MaxLength="30" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label class="lblVIP">Enter AadharNumber <span style="color: red">*</span></label>
                            <asp:TextBox ID="txtAadhar" runat="server" AutoComplete="off" onkeypress="return onlyNumbers(this);" MaxLength="12" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label class="lblNo">Mobile Number <span style="color: red;">*</span></label>
                            <asp:TextBox ID="txtMobileno" runat="server" MaxLength="10" onkeypress="return onlyNumbers(this);" AutoComplete="off" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-sm-4">
                            <label class="lbltypegrievance">Type of Grievance <span style="color: red">*</span></label>
                            <asp:TextBox ID="txtgrievancetype" runat="server" onkeypress="return onlyAlphabets(this);" CssClass="form-control"></asp:TextBox>
                        </div>
                    </div>

                    <div class="col-sm-4">
                        <label>Upload Document<span style="color: red">*</span>:</label>
                        <asp:FileUpload ID="uploadfile" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                    </div>

                    <div style="text-align: center;">
                        <asp:Button ID="btnSubmit" runat="server" OnClientClick="return VIPGrievance()" OnClick="btnSubmit_Click" class="btn btn-primary" Text="Submit" />
                    </div>

                </div>
            </div>
        </div>
        <script src="../assets/js/footer.js"></script>
    </form>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
</body>
</html>
<script type="text/javascript">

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
            (text.substring(text.indexOf('.')).length > 25) &&
            (event.which != 0 && event.which != 8) &&
            ($(this)[0].selectionStart >= text.length - 2)) {
            event.preventDefault();
        }
    });
    //function (evt) {
    //    var iKeyCode = (evt.which) ? evt.which : evt.keyCode
    //    if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
    //        return false;    
    //}
    function allowAlphaNumericSpace(e) {
        var code = ('charCode' in e) ? e.charCode : e.keyCode;
        if (!(code > 47 && code < 58) && // numeric (0-9)
            !(code > 64 && code < 91) && // upper alpha (A-Z)
            !(code > 96 && code < 123)) { // lower alpha (a-z)
            e.preventDefault();
        }
    }
</script>

<script type="text/javascript">
    function onlyNumbers(evt) {
        var e = event || evt;
        var charcode = (e.which) ? e.which : e.keyCode;
        if (charcode != 46 && charcode > 31 && (charcode < 48 || charcode > 57))
            return false;
        return true;
    }
</script>

<script lang="Javascript" type="text/javascript">

    function onlyAlphabets(e, t) {
        try {
            if (window.event) {
                var charCode = window.event.keyCode;
            }
            else if (e) {
                var charCode = e.which;
            }
            else { return true; }
            if ((charCode > 64 && charCode < 91) || (charCode > 96 && charCode < 123))
                return true;
            else
                return false;
        }
        catch (err) {
            alert(err.Description);
        }
    }

</script>

<script lang="javascript" type="text/javascript">

    function VIPGrievance() {


        if (document.getElementById('<%=txtvipname.ClientID %>').value == "") {
            Message('Error', 'Please Enter VIP Name', 'error');
            // alert("Please Enter VIP Name");
            document.getElementById('<%=txtvipname.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%=txtdesignation.ClientID %>').value == "") {
            Message('Error', 'Please Enter VIP Designation', 'error');
            // alert("Please Enter VIP Name");
            document.getElementById('<%=txtdesignation.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= ddlvipffice.ClientID%>').value == "0") {
            Message('Error', 'Please Select VIP Office', 'error');
            //alert("please Enter Aadhae NO");
            document.getElementById('<%= ddlvipffice.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%=txtName.ClientID%>').value == "") {
            Message('Error', 'Please Enter Full Name', 'error');
            document.getElementById('<%=txtName.ClientID %>').focus();
            return false;
        }

        if (document.getElementById('<%=txtAadhar.ClientID%>').value == "") {
            Message('Error', 'Please Enter Aadhaar Number', 'error');
            document.getElementById('<%=txtAadhar.ClientID %>').focus();
            return false;
        }

        var Aadhar = document.getElementById("txtAadhar").value;
        var AadharcardTwelveDigit = /^\d{12}$/;
        if (Aadhar != '') {
            if (Aadhar.match(!AadharcardTwelveDigit)) {
                Message('Error', 'Aadhar Number contains must 12 digits', 'error');
                document.getElementById('<%=txtAadhar.ClientID %>').focus();
                return false;
            }

        }

        debugger;
        var Contact = document.getElementById('<%=txtMobileno.ClientID %>').value; {
            if (Contact == "" || Contact == null) {
                Message('Error', 'Please Enter Mobile Number', 'error');
                document.getElementById('<%= txtMobileno.ClientID%>').focus();
                return false;
            }
            if (Number(Contact.length < 10)) {
                Message('Error', 'Please Enter 10digits Mobile Number', 'error');
                document.getElementById('<%= txtMobileno.ClientID%>').focus();
                document.getElementById('<%= txtMobileno.ClientID%>').value = "";
                return false;

            }
            if (!(Contact.charAt(0) == "9" || Contact.charAt(0) == "8" || Contact.charAt(0) == "7" || Contact.charAt(0) == "6")) {
                Message('Error', 'Please Enter Mobile Number With 6,7,8,9', 'error');
                document.getElementById('<%= txtMobileno.ClientID%>').focus();
                document.getElementById('<%= txtMobileno.ClientID%>').value = "";
                return false;
            }
        }

        if (document.getElementById('<%=txtgrievancetype.ClientID %>').value == "") {
            Message('Error', 'Please Enter Type of Grievance', 'error');
            //alert("please Enter Aadhae NO");
            document.getElementById('<%= txtgrievancetype.ClientID %>').focus();
            return false;
        }
        var x = document.getElementById('<%=uploadfile.ClientID %>').value;
        if (x == '') {
            Message('Error', 'Please Upload Document', 'error');
            document.getElementById('<%=uploadfile.ClientID%>').focus();
            return false;
        }
        var ar_name = x.split('.');

        if (ar_name != null) {
            if (ar_name.length == "2") {
                if (ar_name[ar_name.length - 1].toLowerCase() != "pdf") {
                    Message('Error', 'Please upload file only in pdf format', 'error');

                    document.getElementById('<%=uploadfile.ClientID %>').value = "";
                    return false;
                }
               
            }
            else {
                Message('Error', 'Invalid File Name', 'error');
                document.getElementById('<%=uploadfile.ClientID %>').value = "";
                document.getElementById('<%=uploadfile.ClientID %>').focus();
                return false;
            }
        }
    }

</script>

