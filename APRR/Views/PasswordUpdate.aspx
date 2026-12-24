<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PasswordUpdate.aspx.cs" Inherits="APRR.Views.PasswordUpdate" EnableEventValidation="false" %>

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
        <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css" />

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


    <%--<link rel="stylesheet" href="/eRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/eRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/eRR/assets/css/animate.min.css" />
    <script src="../assets/js/ValidationJScript.js"></script>
   
    <link href="/eRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    
    <link href="../assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <script src="../assets/assets/libs/spectrum-colorpicker2/sweetalert2.min.js"></script>

    <link rel="stylesheet" href="/eRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/eRR/assets/css/perfect-scrollbar.css" />

    <script src="../assets/assets/libs/spectrum-colorpicker2/SwalContent.js"></script>
    <link rel="stylesheet" href="/eRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/eRR/assets/css/style.css" />
    <link rel="stylesheet" href="/eRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/eRR/assets/css/color.css" />
    <script src="../assets/bootstrap/jquery.min.js"></script>

    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />--%>


    <style>
        .pull-right1 {
            position: relative;
            
            bottom: -2px;
            height: 0px;
            /* -webkit-transform:rotate(270deg);
        transform:rotate(270deg)*/
        }
    </style>


    <style>
        .form-label {
            font-weight: bold;
        }

        .form-control {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
        }

        #fileproject {
            margin-bottom: 5px !important;
        }

        #txtotp {
            margin-bottom: 0px !important;
        }
    </style>

    <style>
        .formmainheading {
            font-size: 12px;
            padding: 6px 10px;
            border-radius: 40px;
            margin: 0px 12px;
            display: inline-block;
        }
    </style>

    <style>
        /*header {
            height: 150px;
        }*/

        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
            margin-top: 50px !important;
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
    <style>
        .para {
            word-break: break-all;
        }

        .form-control {
            background-color: transparent;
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
        section{
            display:block !important;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div>

            <main>
                <script src="/APRR/assets/js/header.js"></script>
                <asp:ScriptManager ID="ScriptManager1" runat="server">
                </asp:ScriptManager>
                <asp:UpdatePanel ID="up1" runat="server" class="container">
                    <ContentTemplate>
                        <section>
                            <div class="">
                                <div class="justify-content-evenly registrationform">

                                    <div>

                                        <div class="row" style=" align-content: center; text-align:center;">

                                            <h5>Create Password</h5>


                                            <div class="col-xs-12">
                                                <label class="formlabel">User ID: <span style="color: red">*</span> </label>
                                                <asp:TextBox ID="txtrefnum" runat="server" Style="width: 230px;margin:0 auto" CssClass="form-control" MaxLength="75"
                                                    Autocomplete="off" Enabled="false"></asp:TextBox>

                                            </div>

                                            <div class="col-xs-12">
                                                <label class="formlabel">New Password: <span style="color: red">*</span> </label>



                                                <asp:TextBox ID="txtnewpassword" type="password" runat="server" Style="width: 230px;margin:0 auto" CssClass="form-control" MaxLength="15"
                                                    Autocomplete="off"></asp:TextBox>


                                            </div>
                                            <div class="col-xs-12" style="position: relative;">
                                                <label class="formlabel">Confirm Password: <span style="color: red">*</span> </label>

                                                <span style="position: absolute; right: 536px; bottom: 30px;">
                                                    <i id="ppclose" class="fa fa-close pull-right1" style="color: red; display: none;"></i>
                                                    <i id="ppopen" class="fa fa-check pull-right1" style="color: green; display: none;"></i>

                                                </span>
                                                <asp:TextBox ID="txtconpassword" type="password" class="pull-right" runat="server" Style="width: 230px;margin:0 auto" CssClass="form-control" MaxLength="15"
                                                    Autocomplete="off"></asp:TextBox>

                                            </div>

                                            <div class="col-xs-12">

                                                <asp:Button ID="btnupdate" Text="Update" CssClass="btn btn-primary pull-center my-3" OnClientClick="return validate();" OnClick="btnupdate_Click" runat="server" />


                                            </div>


                                        </div>

                                    </div>

                                </div>
                            </div>


                        </section>
                    </ContentTemplate>

                </asp:UpdatePanel>
                 <script src="/APRR/assets/js/footer.js"></script>

                <%-- <script src="../assets/js/jquery.min.js"></script>
                <script src="../assets/assets/libs/jquery/jquery.min.js"></script>--%>
            </main>



        </div>


    </form>
    <%--<script src="../assets/js/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <%--<link href="../assets/bootstrap/bootstrap.min.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/js/popper.min.js"></script>
    <script src="/APRR/assets/js/wow.min.js"></script>
    <script src="/APRR/assets/js/counterup.min.js"></script>
    <script src="/APRR/assets/js/jquery.fancybox.min.js"></script>
    <script src="/APRR/assets/js/perfect-scrollbar.min.js"></script>
    <script src="/APRR/assets/js/slick.min.js"></script>
    <script src="/APRR/assets/js/particles.min.js"></script>
    <script src="/APRR/assets/js/particle-int.js"></script>
    <script src="/APRR/assets/js/custom-scripts.js"></script>
    <%--<script src="/APRR/assets/js/main.js"></script>--%>

   <%-- <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/js/popper.min.js"></script>
    <script src="../assets/js/wow.min.js"></script>
    <script src="../assets/js/counterup.min.js"></script>
    <script src="../assets/js/jquery.fancybox.min.js"></script>
    <script src="../assets/js/perfect-scrollbar.min.js"></script>
    <script src="../assets/js/custom-scripts.js"></script>--%>

    <script type="text/javascript">
        $(function () {
            $("#txtconpassword").on('input', function () {
                var newpassword = $("#txtnewpassword").val();
                var conpassword = $("#txtconpassword").val();
                $('#ppclose').css("display", "block");
                if (newpassword == conpassword) {
                    $('#ppopen').css("display", "block");
                    $('#ppclose').css("display", "none");
                }
                else {
                    $('#ppopen').css("display", "none");
                    $('#ppclose').css("display", "block");
                }

            });
        });
    </script>


    <script>
        function validate() {
            if (document.getElementById('<%= txtnewpassword.ClientID %>').value == "") {
                Message('Error', 'Please Enter Password', 'error');
                document.getElementById('<%= txtnewpassword.ClientID %>').focus();
            return false;
        }

        if (document.getElementById('<%= txtconpassword.ClientID %>').value == "") {
                Message('Error', 'Please Enter Confirm Password', 'error');
                document.getElementById('<%= txtconpassword.ClientID %>').focus();
            return false;
        }

        if (document.getElementById('<%= txtnewpassword.ClientID %>').value != document.getElementById('<%= txtconpassword.ClientID %>').value) {
                Message('Error', 'Password and Confirm Password not matched', 'error');
                document.getElementById('<%= txtconpassword.ClientID %>').focus();
                 return false;
             }

         }
    </script>


</body>
</html>
