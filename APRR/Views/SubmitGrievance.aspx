<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SubmitGrievance.aspx.cs" Inherits="APRR.Views.SubmitGrievance" EnableEventValidation="false" %>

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

        .main-text {
            text-align: center;
            margin: 0 auto;
            background: linear-gradient(90deg, #00761F 13.11%, #00B42F 149.12%);
            padding: 8px;
            width: 19%;
            border-radius: 30px;
            font-weight: 400;
            color: white;
        }
    </style>
    <script type="text/javascript">
        function validatedata() {

            if (document.getElementById('<%= txtadhar.ClientID %>').value == "") {
                //Message('Error', 'Please Enter Aadhar Number', 'error');
                alert("Please Enter Aadhar Number");
                document.getElementById('<%= txtadhar.ClientID %>').focus();
                return false;
            }
            else {
                $('#divDetails').css("display", "block");
            }
        }
    </script>

</head>
<body>
    <script src="/APRR/assets/js/header.js"></script>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>


        <section>
            <div class="container">
                <div class="card-style1" style="padding-top: 18px; margin-top: 42px; margin-bottom: 18px; position: relative">
                    <%--<h5 class="main-text">Submit Grievance</h5>--%>
                    <div style="text-align: center">
                        <img src="../assets/images/submit.png" style="width: 250px" />
                    </div>
                    <asp:UpdatePanel ID="up1" runat="server">
                        <ContentTemplate>
                            <a href="Grievances.aspx" class="btn btn-primary" style="position: absolute; top: 18px; right: 18px">
                                <i class="fa fa-arrow-left" aria-hidden="true">&nbsp Back</i></a>
                            <div class="row">
                                <div class="col-md-3">
                                    <label><b>Enter Aadhar Number <span style="color: red">*</span></b>:</label>
                                </div>
                                <div class="col-sm-4">
                                    <asp:TextBox runat="server" ID="txtadhar" placeholder="Enter Aadhaar Number" CssClass="form-control"
                                        MaxLength="12" onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>

                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <label><b>Enter Phone Number <span style="color: red">*</span></b>:</label>
                                </div>
                                <div class="col-sm-4">

                                    <asp:TextBox runat="server" ID="txtphone" placeholder="Enter Phone Number" CssClass="form-control" MaxLength="10"
                                        onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                                <div class="col-sm-2">
                                    <asp:Button ID="btngenerateOTP" runat="server" OnClick="btngenerateOTP_Click" Text="Generate OTP" class="btn btn-primary" />
                                    <%--onClientClick="ValidateGenerateOTP()"--%>
                                </div>
                                <div class="col-sm-3">
                                    <asp:Label ID="lblmsg" CssClass="bolder" runat="server" ForeColor="green" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-3">
                                    <label><b>Enter OTP Recieved <span style="color: red">*</span></b>:</label>

                                </div>
                                <div class="col-sm-4">
                                    <asp:TextBox runat="server" ID="txtotp" CssClass="form-control" MaxLength="6"
                                        onkeypress="onlyNum()" AutoComplete="off" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                </div>
                                <div class="col-sm-2">
                                    <asp:Button ID="btnverify" runat="server" class="btn btn-primary w-75" Text="Verify OTP" OnClick="btnverify_Click"
                                        Visible="false" />
                                    <%--onClientClick="ValidateVerifyOTP()"--%>
                                </div>
                                <div class="col-sm-3">
                                    <asp:Label ID="lblverifyMsg" CssClass="bolder" runat="server" ForeColor="green" Visible="false"></asp:Label>
                                </div>
                            </div>

                            <br />

                            <%-- <h4 class="" style="text-align:center;">Enter Your Grievance Details</h4>--%>
                            <%-- <asp:UpdatePanel ID="up2" runat="server">
                            <ContentTemplate>--%>
                            <div id="divDetails" runat="server" visible="false">
                                <div class="row">
                                    <div class="col-sm-4">
                                        <label>District <span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged"
                                            AutoPostBack="true">
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Mandal <span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged"
                                            AutoPostBack="true">
                                        </asp:DropDownList>
                                        <asp:HiddenField ID="hdnDist" runat="server" />
                                        <asp:HiddenField ID="hdnMandal" runat="server" />
                                        <asp:HiddenField ID="hdnvillage" runat="server" />
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Village/Habitation <span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Name<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtname" CssClass="form-control" onkeypress="validateAlphabets()" onkeyup="return AllowSpace(this.id)"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Phone Number<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtphoneNum" onkeypress="onlyNum()" CssClass="form-control"></asp:TextBox>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Aadhar Name<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtAdharNum" onkeypress="onlyNum()" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Voter ID<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtVoterid" onkeypress="OnlyalphaNumSpace()" MaxLength="20" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Ration Card No<%--<span style="color: red">*</span>--%>:</label>
                                        <asp:TextBox runat="server" ID="txtRationcardno" onkeypress="OnlyalphaNumSpace()" MaxLength="20" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Age<%--<span style="color: red">*</span>--%>:</label>
                                        <asp:TextBox runat="server" ID="txtAge" MaxLength="3" onkeypress="onlyNum()" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Caste<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlcategory" runat="server" CssClass="form-control" AutoPostBack="true"
                                            OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Marital Status<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlMartialstatus" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Occupation<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtOccupation" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Grievance Category<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlGrievancetype" runat="server"
                                            AutoPostBack="true" OnSelectedIndexChanged="ddlGrievancetype_SelectedIndexChanged" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="col-sm-4" id="Divsubland" runat="server">
                                        <label>Grievance Sub-Category<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlSubgrievanceland" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>

                                    <%--<div class="col-sm-4" id="Divsubses" runat="server">
                                        <label>Grievance Ses<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlsubses" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>--%>

                                    <%--<div class="col-sm-4" id="DivsubRR" runat="server">
                                        <label>Grievance R & R<span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlsubRR" runat="server" CssClass="form-control">
                                        </asp:DropDownList>
                                    </div>--%>

                                    <div class="col-sm-4" id="DivGriOthers" runat="server" visible="false">
                                        <label>Others<span style="color: red">*</span>:</label>
                                        <asp:TextBox runat="server" ID="txtGriOthers" CssClass="form-control"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Upload Grievance Copy<span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="uploaddoc" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                                    </div>

                                    <div class="col-sm-6">

                                        <div class="row mt-3">
                                            <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                <asp:Image ID="imgCaptcha" runat="server" src="CImage.aspx" TabIndex="3"
                                                    Style="padding: 0px; width: 100%; border-radius: 3.25rem !important; height: 45px !important;" />
                                            </div>
                                            <div class="col-2 col-xs-2 col-sm-2 col-md-2 col-lg-2">
                                                <%--<img src="../assets/images/refreshsymbol.png" />--%>
                                                <asp:ImageButton ID="btnRefresh" runat="server" ImageUrl="../assets/images/refreshsymbol.png" Style="width: 43px; border: none; outline: none;" />
                                            </div>
                                            <div class="col-5 col-xs-5 col-sm-5 col-md-5 col-lg-5">
                                                <input type="text" class="form-control rounded-pill" id="txtCaptchaCode" runat="server" onkeypress="onlyNum();" autocomplete="off"
                                                    placeholder="Captcha" maxlength="5" />
                                            </div>


                                        </div>

                                    </div>
                                </div>

                                <div style="text-align: center;">
                                    <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnsubmit_Click"></asp:Button>
                                    <%--   OnClientClick="ValidateControls();"--%>
                                </div>
                            </div>
                        </ContentTemplate>
                        <Triggers>

                            <asp:PostBackTrigger ControlID="btngenerateOTP" />
                            <asp:PostBackTrigger ControlID="btnverify" />
                            <asp:PostBackTrigger ControlID="btnsubmit" />

                            <%--<asp:PostBackTrigger ControlID="btnsubmit" />--%>
                            <%--<asp:PostBackTrigger ControlID="ddlDistrict" />--%>
                            <%--<asp:PostBackTrigger ControlID="ddlMandal" />--%>
                            <%--<asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />--%>
                        </Triggers>
                    </asp:UpdatePanel>
                </div>

            </div>
        </section>


        <script src="../assets/js/footer.js"></script>
    </form>

    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script src="/APRR/assets/js/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>

    <script src="/APRR/assets/js/popper.min.js"></script>
    <script src="/APRR/assets/js/wow.min.js"></script>
    <script src="/APRR/assets/js/counterup.min.js"></script>
    <script src="/APRR/assets/js/jquery.fancybox.min.js"></script>
    <script src="/APRR/assets/js/perfect-scrollbar.min.js"></script>
    <script src="/APRR/assets/js/slick.min.js"></script>
    <script src="/APRR/assets/js/particles.min.js"></script>
    <script src="/APRR/Styles/Datatables/jquery.dataTables.min.js"></script>
    <script src="/APRR/assets/js/custom-scripts.js"></script>

</body>
<script type="text/javascript">
    $(function () {
        //Binding Sub-Category 





    });
</script>


<%--Generate button validations--%>
<script type="text/javascript">
    function ValidateGenerateOTP() {

        if (document.getElementById('<%= txtadhar.ClientID %>').value == "") {
            Message('Error', 'Please Enter Aadhar Number', 'error');
            document.getElementById('<%= txtadhar.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= txtphone.ClientID %>').value == "") {
            Message('Error', 'Please Enter Phone Number', 'error');
            document.getElementById('<%= txtphone.ClientID %>').focus();
            return false;
        }
    }
</script>

<%--Verify button validations--%>

<script type="text/javascript">
    function ValidateVerifyOTP() {

        if (document.getElementById('<%= txtadhar.ClientID %>').value == "") {
            Message('Error', 'Please Enter Aadhar Number', 'error');
            document.getElementById('<%= txtadhar.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= txtphone.ClientID %>').value == "") {
            Message('Error', 'Please Enter Phone Number', 'error');
            document.getElementById('<%= txtphone.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= txtotp.ClientID %>').value == "") {
            Message('Error', 'Please Enter Received OTP', 'error');
            document.getElementById('<%= txtotp.ClientID %>').focus();
            return false;
        }
    }
</script>

<%--Submit button validations--%>

<script type="text/javascript">
    function ValidateControls() {

        if (document.getElementById('<%= ddlDistrict.ClientID %>').value == "0") {
            Message('Error', 'Please Select District', 'error');
            document.getElementById('<%= ddlDistrict.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= ddlMandal.ClientID %>').value == "0") {
            Message('Error', 'Please Select Mandal', 'error');
            document.getElementById('<%= ddlMandal.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= ddlVillage.ClientID %>').value == "0") {
            Message('Error', 'Please Select Village', 'error');
            document.getElementById('<%= ddlVillage.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= txtname.ClientID %>').value == "") {
            Message('Error', 'Please Enter Name', 'error');
            document.getElementById('<%= txtname.ClientID %>').focus();
            return false;
        }
        <%--if (document.getElementById('<%= txtfathername.ClientID %>').value == "") {
            Message('Error', 'Please Enter Father Name', 'error');
            document.getElementById('<%= txtfathername.ClientID %>').focus();
            return false;
        }--%>
        <%--if (document.getElementById('<%= txtemail.ClientID %>').value == "") {
            Message('Error', 'Please Enter E-mail ID', 'error');
            document.getElementById('<%= txtemail.ClientID %>').focus();
            return false;
        }
        var emailID = document.getElementById('<%= txtemail.ClientID %>');
        var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
        if (emailID.value != "" && !filter.test(emailID.value)) {
            Message('Error', 'Please Enter Valid E-mail ID', 'error');
            document.getElementById('<%= txtemail.ClientID %>').value = "";
            emailID.focus();
            return false;
        }--%>
       <%-- if (document.getElementById('<%= ddlproject.ClientID %>').value == "0") {
            Message('Error', 'Please Select Project', 'error');
            document.getElementById('<%= ddlproject.ClientID %>').focus();
            return false;
        }--%>
        if (document.getElementById('<%= ddlcategory.ClientID %>').value == "0") {
            Message('Error', 'Please Select Caste', 'error');
            document.getElementById('<%= ddlcategory.ClientID %>').focus();
            return false;
        }

        <%-- FileUpload Validation--%>


        var x = document.getElementById('<%=uploaddoc.ClientID %>').value;
        if (x == '') {
            Message('Error', 'Please Upload Document', 'error');
            document.getElementById('<%=uploaddoc.ClientID %>').focus();
            return false;
        }
        var ar_name = x.split('.');

        if (ar_name != null) {
            if (ar_name.length == "2") {
                if (ar_name[ar_name.length - 1].toLowerCase() != "pdf") {
                    Message('Error', 'Please upload file only in pdf format', 'error');
                    document.getElementById('<%=uploaddoc.ClientID %>').value = "";
                    return false;
                }
            }
            else {
                Message('Error', 'Invalid File Name', 'error');
                document.getElementById('<%=uploaddoc.ClientID %>').value = "";
                document.getElementById('<%=uploaddoc.ClientID %>').focus();
                return false;
            }

        }
        if (document.getElementById('<%= txtCaptchaCode.ClientID %>').value == "") {
            Message('Error', 'Please Enter Captcha', 'error');
            document.getElementById('<%= txtCaptchaCode.ClientID %>').focus();
            return false;
        }
        //return false;
    }

    function SetFocus() {
        //debugger;
        var CaptchaCode = document.getElementById('<%= txtCaptchaCode.ClientID %>').value;
        if (CaptchaCode != "" || CaptchaCode != null) {
            if (CaptchaCode.length == 4) {
                setTimeout(function () {
                    $("#btnsubmit").focus();
                }, 100)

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
    function OnlyalphaNumSpace(evt) {
        var ch = String.fromCharCode(event.keyCode);
        var filter = /^[0-9a-zA-Z ]*$/;

        if (!filter.test(ch)) {
            event.returnValue = false;
        }

    }

    function validateAlphabets() {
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
</script>
</html>
