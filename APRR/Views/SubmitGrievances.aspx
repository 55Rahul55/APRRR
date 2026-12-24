<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SubmitGrievances.aspx.cs" Inherits="APRR.Views.SubmitGrievances" %>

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
        .pull-right1 {
            position: relative;
            left: 96%;
            bottom: 15px;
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
        
        .card table tr td:first-child,.card table tr td:last-child {
            text-align: center;
        }
        .card table thead{
            color: #fff;
            background: #003f6f;
        }
         body {
            min-height:100vh;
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
        .para{word-break:break-all}
        .form-control {
            background-color: transparent;
        }
        header .menu-wrap{background-image: linear-gradient(90deg , rgba(0 , 63 , 111) 36% ,rgba(75, 209, 80)) 100%);}
        
        .solutions-list > li > h4 {
            color: #fff;
        }
        @media (min-width: 768px) {
            .logo
                {
                    min-height:50px;
                }
            
            
        }
        @media (min-width: 769px) {
            .logo
                {
                    min-height:115px;
                }
        }
        @media(max-width:480px){
            .left-img{width:50% !important}
            .right-img{width:50% !important}
        }
        p {
            text-align:justify;
            text-justify:inter-word;
        }
         @media screen and (max-width:968px) {
            .menu-wrap{
               
                padding:23px !important;
                margin-top:0px !important;
            }
                nav .list-unstyled{
                    z-index:1111;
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
         
        <asp:ScriptManager ID="ScriptManager1" runat="server">   </asp:ScriptManager>
        <script src="/APRR/assets/js/header.js"></script>
        <div class="container">
            <div class="card-style1" style="padding-top: 18px; margin-top: 42px; margin-bottom: 18px; position: relative">
                <%--<h5 class="main-text">Submit Grievance</h5>--%>
                <div style="text-align: center">
                    <img src="../assets/images/submit.png" style="width: 250px" />
                </div>
              
                <a href="Grievances.aspx" class="btn btn-primary" style="position: absolute; top: 18px; right: 18px">
                    <i class="fa fa-arrow-left" aria-hidden="true">back</i></a>
                  <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-4">
                                <label><b>Enter Aadhar Number <span style="color: red">*</span></b>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtadhar" placeholder="Enter Aadhaar Number" CssClass="form-control"
                                    MaxLength="12"></asp:TextBox>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-md-4">
                                <label><b>Enter Phone Number <span style="color: red">*</span></b>:</label>
                            </div>
                            <div class="col-sm-4">

                                <asp:TextBox runat="server" ID="txtphone" placeholder="Enter Phone Number" CssClass="form-control" MaxLength="10"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                               
                                <asp:Label ID="lblmsg" CssClass="bolder" runat="server" ForeColor="green"></asp:Label>
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-4">
                                <label><b>Enter OTP Recieved <span style="color: red">*</span></b>:</label>
                            </div>
                            <div class="col-sm-4">
                                <asp:TextBox runat="server" ID="txtotp" CssClass="form-control"
                                    MaxLength="6"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <asp:Button ID="btnverify" runat="server" class="btn btn-primary" Text="Verify OTP" />
                            </div>
                        </div>
                        <br />

                        <%-- <h4 class="" style="text-align:center;">Enter Your Grievance Details</h4>--%>
                        <%--  <asp:UpdatePanel ID="up1" runat="server">
                            <ContentTemplate>--%>

                        <div class="row">
                            <div class="col-sm-4">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Mandal <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Village/Habitation <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>Name<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtname" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Father/Husband Name<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtfathername" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Email<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtemail" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Aadhar Name<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtAdharNum" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Phone Number<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtphoneNum" CssClass="form-control"></asp:TextBox>
                            </div>


                            <div class="col-sm-4">
                                <label>Project<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlproject" runat="server" CssClass="form-control" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Category<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlcategory" runat="server" CssClass="form-control">
                                    <%--  AutoPostBack="true"
                                        OnSelectedIndexChanged="ddlcategory_SelectedIndexChanged"--%>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Sub Category<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlsubcategory" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                                <asp:HiddenField ID="hdncategory" runat="server" />
                                <asp:HiddenField ID="hdnsubcategory" runat="server" />
                            </div>
                            <div class="col-sm-4">
                                <label>Description<span style="color: red">*</span>:</label>
                                <asp:TextBox runat="server" ID="txtdescription" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-sm-4">
                                <label>Upload Document<span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="uploaddoc" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <label>Enter Captcha<span style="color: red">*</span>:</label>
                            <asp:TextBox runat="server" ID="txtcaptcha" CssClass="form-control"></asp:TextBox>
                        </div>

                    </ContentTemplate>
                   <%-- <Triggers>
                       
                        <asp:PostBackTrigger ControlID="btngenerateOTP" />
                    </Triggers>--%>
                </asp:UpdatePanel>

                <div style="text-align: center;">
                    <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnsubmit_Click"></asp:Button>
                </div>
            </div>





        </div>


        <script src="../assets/js/footer.js"></script>
    </form>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    
    <script src="/APRR/assets/js/popper.min.js"></script>
    <script src="/APRR/assets/js/wow.min.js"></script>
    <script src="/APRR/assets/js/counterup.min.js"></script>
    <script src="/APRR/assets/js/jquery.fancybox.min.js"></script>
    <script src="/APRR/assets/js/perfect-scrollbar.min.js"></script>
    <script src="/APRR/assets/js/slick.min.js"></script>
    <script src="/APRR/assets/js/particles.min.js"></script>
    <script src="/APRR/assets/js/particle-int.js"></script>
    <script src="/APRR/assets/js/custom-scripts.js"></script>
    <script src="/APRR/assets/js/main.js"></script>
</body>

</html>
<script type="text/javascript">
    $("#ddlcategory").on("change", function () {
        if ($(this).val() !== "0") {
            var CategoryID = $(this).val();
            var post_data = JSON.stringify({ "CategoryID": $("#ddlcategory option:selected").val() });
            $.ajax({
                type: "POST",
                url: "SubmitGrievance.aspx/Bind_SubCategory",
                dataType: "json",
                data: post_data,
                contentType: "application/json",
                success: function (res) {
                    $("#ddlsubcategory").empty();
                    $("#ddlsubcategory").append($("<option value='0'>--Select--</option>"));
                    $("#hdncategory").val(CategoryID);

                    $.each(res.d, function () {

                        //row.find("[id*=ContentPlaceHolder1_grd1_ddlVolunteer]").empty();
                        $("#ddlsubcategory").append($("<option></option>").val(this['Value']).html(this['Text']));
                    })
                }
            });

        }
        else {

            $("#ddlsubcategory").empty();
            $("#ddlsubcategory").append($("<option value='0'>--Select--</option>"));
        }

    });
</script>
