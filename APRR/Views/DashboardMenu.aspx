<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DashboardMenu.aspx.cs" Inherits="APRR.Views.DashboardMenu" %>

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
        .formmainheading {
            font-size: 12px;
            padding: 6px 10px;
            border-radius: 40px;
            margin: 0px 12px;
            display: inline-block;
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
.content{
   padding:30px 16px;
   text-align:center;
background: linear-gradient(90deg, rgba(0,65,147,1) 0%, rgba(0,178,214,1) 100%);
}
.cnt2{
    background: linear-gradient(90deg, rgba(96,149,215,1) 0%, rgba(0,152,214,1) 100%);
}
.cnt3{
    background: linear-gradient(90deg, rgba(60,135,228,1) 0%, rgba(24,98,130,1) 100%);
}
.content{
    font-size:20px;
    font-weight:600;
    color:#fff;
    display:flex;
    justify-content:center;
    align-items:center;
}
.registrationform{
    margin-bottom:20px;
    min-height:68vh;
}
.card{
    box-shadow:rgba(0, 0, 0, 0.24) 0px 3px 8px;
}
.mainfooter{
    display:none;
}
.content a{
    margin:0px 12px;
}
    </style>
    
</head>
 

    <body>
    <form id="form1" runat="server">

        <div>

            <main>
                <script src="/APRR/assets/js/header.js"></script>

                <section >
                    <div class="container">
                        <div  class="registrationform">
                             <div>
                                        <h4  style=" background:#003f6f; color:#fff !important; text-align:center; padding:5px; border-radius:5px"> Dashboard </h4>
                                    </div>
                            <br /><br /><br />
                    <div class="row m-2 mt-4">
                        <div class="col-md-4">
                            <div class="card">
                                <%--<div class="content" style="padding:35px"> --%> 
                                <div class="content cnt2">
                                   <%-- <img src="../assets/images/favicon.png" />--%>
                                   <%-- <img src="../assets/images/202392816417690_RR%20Logo%20(1).png" style="height:42px" />--%>
                                  <%-- <a href="Dashboardview.aspx" target="_blank"> <img src="../assets/images/RR%20Logo%20(2).png"  style="height:30px"/></a>--%>
                                  <%-- <a href="Dashboardview.aspx" target="_blank">e-LARRM</a>--%>

                                    <i class="fa fa-pie-chart fa-2x"></i>
                                  <a href="Dashboardview.aspx" target="_blank"> Land Acquisition </a>

                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="card">
                                 <div class="content cnt2">
                                      <i class="fa fa-pie-chart fa-2x"></i>
                                   <a href="javascript:void(0)" onclick="showUnderConstruction();"> R & R Dashboard </a>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <%--<div class="card">
                                 <div class="content cnt3">
                                        <i class="fa fa-user fa-2x"></i>
                                   <a href="BenfDashboard.aspx">Beneficiary </a>
                                    
                                </div>
                            </div>--%>
                        </div>


                        <%-- <a href="#">Beneficiary </a>--%>

                    </div>
                        </div>
                        </div>
                </section>
                <script src="/APRR/assets/js/footer.js"></script>
                 
            </main>



        </div>


    </form> 
        <div class="modal fade" id="underConstructionModal" tabindex="-1" aria-labelledby="underConstructionModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-header bg-warning text-dark">
        <h5 class="modal-title" id="underConstructionModalLabel">Coming Soon</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body text-center">
        🚧 This feature is currently under maintenance. Stay tuned!
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
      </div>
    </div>
  </div>
</div>
   <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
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
    <%--<script src="/APRR/assets/js/main.js"></script>--%>
        <script type="text/javascript">
    function showUnderConstruction() {
        $('#underConstructionModal').modal('show');
            }
            function closeUnderConstruction() {
                $('#underConstructionModal').modal('hide');
            }
        </script>
</body>
</html>
