<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="grievances.aspx.cs" Inherits="APRR.Views.grievances" %>
 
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
           padding:15px;
           background-color:#003f6f;
           color:white;
           text-align:center;
           font-size:20px; 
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
        .nav-pills .nav-link.active, .nav-pills .show>.nav-link{
   background:none !important;
}
.nav-pills .nav-link {
    border-radius: 0px;
    border: 0;
    margin: 0px 10px;
    color: none;
    padding: 4px 14px;
}
.copyright{
    position:initial !important; 
}
.main-tab img:hover{
    transform:scale(1.1);
    transition:transform .3s;
}
 
.main-tab{
    text-align:center;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
       
            <script src="/APRR/assets/js/header.js"></script>
            <div style="width: 100%; margin-bottom: 20px; " class="m-50-0">
                <div class="container">
                    <div class="">
                        <div class="col-xl-12">
                            <%-- <h3 class="contacts">Grievance</h3>--%>

                            <div class="card" style="height:400px">
                                <div class="card-body" style="padding: 25px; padding-top:15px;">
                                  <%--  <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px; margin-bottom: 50px;">
                                        <div class="row">
                                            <img src="../assets/images/Frame%206.png" />
                                            <div class="mt-3 ps-5">
                                                <strong>Please login to AP centralized grievance recording application <a href="http://spandana.ap.gov.in/" style="color: blue;">http://spandana.ap.gov.in/ </a>to record grievance w.r.to e-LARRM.</strong><br />
                                                <strong>
                                                    <i>Having problem in recording grievance with your Aadhaar number through  <a href="http://spandana.ap.gov.in/" style="color: blue;">http://spandana.ap.gov.in/ </a>portal? Please submit your grievance w.r.to e-LARRM. 
                                          <asp:LinkButton ID="lnkbtngr" runat="server" Style="color: blue"><u>here</u></asp:LinkButton>
                                                    </i>
                                                </strong>

                                            </div>
                                        </div>
                                        <br />
                                    </div>--%> 

                                    <h3 class="main-text">GRIEVANCE</h3>
                                     <div class="row">
                                         <div class="col-md-4">
                                              <div class="main-tab">               
                                                   <a href="SubmitGrievance.aspx"> 
                                                        <img src="../assets/images/submit.png" class="img-fluid" style="width:90%" /></a>
                                                </div>
                                         </div>
                                          <div class="col-md-4">
                                              <div class="main-tab"> 
                                                 <a href="TrackGrievance.aspx"> 
                                                     <img src="../assets/images/track.png" class="img-fluid"  style="width:90%"  /></a>
                                                </div>
                                          </div>
                                          <div class="col-md-4">
                                             <div class="main-tab"> 
                                                 <a href="GrievanceAbstract.aspx"> 
                                                     <img src="../assets/images/abstract.png" style="width:90%"   /></a>
                                            </div>
                                          </div>
                                         </div>
                                     <div class="row mt-lg-5">
                                          <div class="col-md-4">
                                              <div class="main-tab"> 
                                                 <a href="GrievanceVIP.aspx"> 
                                                     <img src="../assets/images/vip%20grievance.png"  style="width:90%" /> </a>
                                            </div>
                                          </div>
                                          <div class="col-md-4">
                                              <div class="main-tab"> 
                                                 <a href="FlowGrievance.aspx">
                                                     <img src="../assets/images/flow%20grievance.png"  style="width:90%" /></a>
                                            </div>
                                          </div>
                                          <div class="col-md-4">
                                              <div class="main-tab"> 
                                                 <a href="FAQ.aspx">
                                                     <img src="../assets/images/FAQ%20grievance.png"  style="width:90%" /> </a>
                                            </div>
                                          </div>
                                     </div>
                                     


                                <%-- <div class="row">
                                <ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
  <li class="nav-item" role="presentation">
    <button class="nav-link active" id="pills-home-tab" data-bs-toggle="pill" data-bs-target="#pills-home" type="button" role="tab" aria-controls="pills-home" aria-selected="true">
         <div class="main-tab">               
             <a href="#">  <img src="../assets/images/submit.png" class="img-fluid" style="width:350px" /></a>
             </div>

    </button>
  </li>
  <li class="nav-item" role="presentation">
    <div class="nav-link" id="pills-profile-tab" data-bs-toggle="pill" data-bs-target="#pills-profile"  role="tab" aria-controls="pills-profile" aria-selected="false">
         <div class="main-tab"> 
              <a href="#"> <img src="../assets/images/track.png" class="img-fluid"  style="width:350px"  /></a>
                     </div>
    </div>
  </li>
  <li class="nav-item" role="presentation">
    <div class="nav-link" id="pills-contact-tab" data-bs-toggle="pill" data-bs-target="#pills-contact"   role="tab" aria-controls="pills-contact" aria-selected="false">
          <div class="main-tab"> 
                 <a href="#"> <img src="../assets/images/abstract.png" class="img-fluid" style="width:350px"/> </a>
           </div>
    </div>
  </li>
  
</ul>
         <div class="container mx-lg-5">
            <div class="tab-content" id="pills-tabContent">
                <div class="tab-pane fade show active" id="pills-home" role="tabpanel" aria-labelledby="pills-home-tab" tabindex="0">
                    jfsdajkf
                </div>
                <div class="tab-pane fade" id="pills-profile" role="tabpanel" aria-labelledby="pills-profile-tab" tabindex="0">
                    45454545
                </div>
                <div class="tab-pane fade" id="pills-contact" role="tabpanel" aria-labelledby="pills-contact-tab" tabindex="0">
                    jaaqerewggu
                </div>
                 
            </div> 
             </div>
                                    </div>--%>

 
                            </div>
                        </div>
                    </div>
                </div>
            </div>

    

            <div style="width: 100%; margin-bottom: 2px;display:none" class="m-50-0" >
                <div class="container">
                    <div class="">
                        <div class="col-xl-12"> 
                            <div class="card">
                                <div class="card-body" style="padding: 5px;">
                                    <div class="table-responsive1" style="box-shadow: 0px 0px 5px #404040; padding: 10px; margin-bottom: 50px;">
                                        <div class="row">
                                            <div class="d-md-flex justify-content-center align-items-center gap2 m-0 p-1 text-white" style="background: #003f6f;">
                                                <h6 class="mb-4 text-white">Grievance Redressal System</h6>
                                            </div>

                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-xl-3">
                                                <div class="form-group">
                                                    <label>Aadhaar No. <span style="color:red;">*</span></label>
                                                    <asp:TextBox ID="txtaadhaar" runat="server"  CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                             <div class="col-xl-3">
                                                <div class="form-group">
                                                    <label>Name  <span style="color:red;">*</span></label>
                                                    <asp:TextBox ID="TextBox1" runat="server"  CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                             <div class="col-xl-3">
                                                <div class="form-group">
                                                    <label>E-Mail ID  <span style="color:red;">*</span></label>
                                                    <asp:TextBox ID="TextBox2" runat="server"  CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                              <div class="col-xl-3">
                                                <div class="form-group">
                                                    <label>Phone No.  <span style="color:red;">*</span></label>
                                                    <asp:TextBox ID="TextBox3" runat="server"  CssClass="form-control"></asp:TextBox>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>


                               
  
                            </div>
                            </div>

 
                            </div>
                       
                </div>
            </div> 
        </div>
        <%--  <script src="/APRR/assets/js/footer.js"></script>--%>
        <%--<script src="../assets/js/login_footer.js"></script>--%>
        <script src="../assets/js/footer.js"></script>
    </form>
   
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
</body>
</html>

