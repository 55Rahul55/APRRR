<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master"  AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="APRR.Views.ResetPassword" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    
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

            var txtUserID = document.getElementById('<%= txtUserID.ClientID %>').value;
            if (txtUserID == "" || txtUserID == null) {
                alert("Please Enter User ID")
                document.getElementById('<%= txtUserID.ClientID %>').focus();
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
    

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release"></asp:ScriptManager>
    <section class="contact-box">
        <!-- design code -->
        <div class="container-fluid">
            <div class="">
                <div class="d-flex justify-content-center">
                    <div class="card my-5">
                        <div class="card-body">
                        <h5 class="text-center formmainheading">Reset Password</h5>
                        <div class="row">
                            <div class="form-group">
                                <div class="">
                                    <label class="form-label">User ID : </label>


                                    <asp:TextBox ID="txtUserID" runat="server" CssClass="form-control"  placeholder="Enter User ID"></asp:TextBox>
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
                        
                        <div class="row">
                            <div class="col-md-12">
                                <asp:Button ID="btnReset" runat="server" class="btn btn-primary waves-effect waves-light"
                                    Text="Reset Password" OnClientClick="return validatedata(event);" OnClick="btnReset_Click" Style="float: right" />

                            </div>
                        </div>

                        <div class="col-sm-offset-2">

                            <asp:Label ID="ErrorMessage" runat="server" Style="color: red;"></asp:Label>
                        </div>
                    </div>
                        </div>
                </div>
            </div>
        </div>
       
    </section>
</asp:Content>
