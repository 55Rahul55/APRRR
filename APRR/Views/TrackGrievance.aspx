<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrackGrievance.aspx.cs" Inherits="APRR.Views.TrackGrievance" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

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

        @media only screen and (max-width:628px) {

            .radio_btn_ttle {
                display: block !important;
            }

            .radio_btn {
                width: 50%;
            }
        }

        .h3 {
            background-color: #198754;
            text-align: center;
            border-radius: 10px;
            color: #fff;
        }

        #grdTrackGrievent tbody tr:first-child {
            background: #074a86;
            color: white;
        }
    </style>
    <script type="text/javascript">
        function validatedata() {
            debugger;
            if ($('#txtAadharNum').val() == "") {
                //Message('Error', 'Please Enter Aadhar Number', 'error');
                alert("Please Enter Aadhar Number");
                $('#txtAadharNum').val('');
                $('#hdnaadhaar').val('');
                $('#grdTrackGrievent').hide();
               
                return false;
            }

             if ($('#txtAadharNum').val().length<12) {
                //Message('Error', 'Please Enter Aadhar Number', 'error');
                 alert("Please Enter Valid Aadhar Number");
                 $('#txtAadharNum').val('');
                 $('#hdnaadhaar').val('');
                 $('#grdTrackGrievent').hide();
                return false;
            }

       <%-- if (document.getElementById('<%= txtadhar.ClientID %>').value == "") {
            //Message('Error', 'Please Enter Aadhar Number', 'error');
            alert("Please Enter Aadhar Number");
            document.getElementById('<%= txtadhar.ClientID %>').focus();
            return false;
        }
        else
        {
            $('#divDetails').css("display", "block");
        }--%>
        }
    </script>

</head>

<body>
    <script src="/APRR/assets/js/header.js"></script>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <div class="row">
        </div>

        <div class="container">

            <div class="card-style1" style="padding-top: 18px; margin-top: 42px; margin-bottom: 18px; position: relative">
                <%--<h5 class="main-text">Submit Grievance</h5>--%>
                <div style="text-align: center">
                    <img src="../assets/images/track.png" style="width: 250px" />
                </div>
                <a href="Grievances.aspx" class="btn btn-primary" style="position: absolute; top: 18px; right: 18px"><i class="fa fa-arrow-left" aria-hidden="true">back</i></a>
                <div class="row">
                    <div class="col-md-4">
                        <label><b>Enter Aadhar Number<span style="color: red">*</span></b>:</label>
                    </div>
                    <div class="col-sm-4">

                        <asp:TextBox runat="server" ID="txtAadharNum" placeholder="Enter Aadhar Number" CssClass="form-control" onkeyup="mask(event);"
                            MaxLength="12" onpaste="return false" autocomplete="off"></asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <asp:Button ID="btnsearch" runat="server" class="btn btn-primary" Text="Search" OnClientClick="return validatedata()" OnClick="btnsearch_Click" />
                    </div>
                    <%--OnClientClick="return validatedata()"  Onclientclick="validatedata(this)"--%>
                </div>


                <asp:GridView ID="grdTrackGrievent" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                    AutoGenerateColumns="false" OnRowDataBound="grdTrackGrievent_RowDataBound" class="table table-bordered"
                    HorizontalAlign="Center" Font-Bold="True" OnRowCommand="grdTrackGrievent_RowCommand">

                    <Columns>

                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="60px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                <asp:TextBox ID="txtGrid" Visible="false" runat="server"></asp:TextBox>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="District" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Mandal" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblMandalName" runat="server" Text='<%# Eval("MandalName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Village" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblVillageName" runat="server" Text='<%# Eval("VillageName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Aadhar No." HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblAadhaarNo" runat="server" Text='<%# Eval("AadhaarNo") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <%--  <asp:TemplateField HeaderText="RationCard No" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblRationcard" runat="server" Text='<%# Eval("Rationcard") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="VoterID" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblVoterID" runat="server" Text='<%# Eval("VoterID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>--%>

                        <asp:TemplateField HeaderText="Grievance Category" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblgrievancetype" runat="server" Text='<%# Eval("grievancetype") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Grievance Sub Category" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lbloccupation" runat="server" Text='<%# Eval("grievanceSubType") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Document" ItemStyle-HorizontalAlign="center">
                            <ItemStyle Width="15%" />
                            <ItemTemplate>
                                <asp:Label ID="lblDocPath" Width="200" Visible="false" runat="server" Text='<%#Eval("UploadDocument")%>'></asp:Label>
                                <asp:LinkButton ID="LinkButton1" runat="server" CssClass="btn btn-primary" Text="View/Download" CommandName="btnview"
                                    CommandArgument='<%# Eval("UploadDocument") %>' class="max-100" title="Click to View Full Image">
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <asp:HiddenField ID="hdnaadhaar" runat="server" />
        </div>


    </form>
    <script src="../assets/js/footer.js"></script>

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%-- <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>--%>
    <script>
        function mask(e) {
            debugger;
            
           // $('#hdnaadhaar').val() == "";
            //var arronum = new Array();
            //for (i = 0; i < onum.length; i++) {
            if (e.keyCode == 8)
            {
                $('#txtAadharNum').val('');
                $('#hdnaadhaar').val('');
            }
            else {
                var onum = $('#txtAadharNum').val();
                var fnum = $('#hdnaadhaar').val();
                fnum = fnum + onum.substring(onum.length - 1);
                fnum = fnum.substring(0, 12);
                $('#hdnaadhaar').val(fnum);
                if (onum.length < 9) {
                    var mask = onum.substring(0, 9).replace(/\d/g, "*")
                    $('#txtAadharNum').val(mask);
                }
            }
           
            //  }
            //var last4 = onum.substring(onum.length - 4);


        }
    </script>
</body>

</html>
