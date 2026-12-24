<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserManuals.aspx.cs" Inherits="APRR.Views.UserManuals" %>

<!DOCTYPE html>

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
            border: 1px solid #5a688f;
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
    
    <%--New Code--%>
    <style>
    table.UserManual_tbl tr td:last-child{
      text-align: center;
       color:red;
       font-size:22px
    }
     table.UserManual_tbl tr td a i{
      padding-right:5px;
    }
    table.UserManual_tbl tr th:first-child{
       width: 80px;
       vertical-align: middle;
       text-align: center; 
       /*background:#003f6f !important;
       color:#fff*/
      
    }
    table.UserManual_tbl thead tr th{
      text-align: center; 
    }
    table.UserManual_tbl tbody tr td:first-child{
      width: 60px;
      text-align: center;

    }
  </style>
</head>
<body>
    <form id="form1" runat="server">
        <main>

            <script src="/APRR/assets/js/header.js"></script>
        <div style="width:100%">
            <div class="container">
                <div class="col-md-12">
                    <h3 class="contacts">User Manuals (LA Module)</h3>
                    <div class="card">
                        <div class="card-body" style="padding: 10px;" >
                              
                 <table class="table  table-striped table-bordered UserManual_tbl">
      <thead>
        <tr>
          <th >S.NO.</th>
          <th colspan="2"> Designation</td> 
          <th>Download</td>
            
        </tr>
      </thead>
      <tbody>
        <tr>
          <th scope="row">1</th>
          <td colspan="2"> e-LARRM ( Land Acquisition and R&R  Monitoring and Management )</td> 
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/LA Process Telugu (1).pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
            
        </tr>
        <tr>
          <th scope="row">2</th>
          <td colspan="2"> Requiring Body</td> 
         <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/1. LA - User Manual for Requiring Body.pdf" target="_blank">
             <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
        <tr>
          <th scope="row">3</th>
          <td colspan="2">District Collector</td> 
         <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/2. LA - User Manual For District Collector.pdf" target="_blank">
             <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          

        </tr>
        <tr>
          <th rowspan="6">4</th>
          <td colspan="2">Special Collector</td> 
         
              <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/3. LA - User Manual For Special Collector.pdf" target="_blank">
                  <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
         
          <td colspan="0">I</td>
          <td colspan="0">PA Special Collector</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/1. User Manual for PA to Special Collector.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        
        <tr>
       
          <td colspan="0">II</td>
          <td colspan="0"> Special Deputy Tahsildar</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/2. User Manual for Special Deputy Tahsildar.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
          
          <td colspan="0">III</td>
          <td colspan="0">Sr. Assistant</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/3. User Manual for Sr. Assistant.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
         
          <td colspan="0">IV</td>
          <td colspan="0">Inspector of Surveyor</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/4. User Manual for Inspector of Surveyor.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
         
          <td colspan="0">V</td>
          <td colspan="0">Data Entry Operator</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/5. User Manual for Data Entry Operator.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
         

        <tr>
          <th rowspan="6">5</th>
          <td colspan="2">Land Acquisition Officer (LAO)</td> 
            
             <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/4. LA - User Manual For Land Acquisition Officer (LAO).pdf" target="_blank">
                 <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
         
        </tr>
        <tr>
         
          <td colspan="0">I</td>
          <td colspan="0">Deputy Tahsildar</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/1. User Manual for Deputy Tahsildar.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        
        <tr>
       
          <td colspan="0">II</td>
          <td colspan="0">Senior Assistant/Special RI</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/2. User Manual for Senior Assistant Special RI.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
          
          <td colspan="0">III</td>
          <td colspan="0">Deputy Inspector of Survey</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/3. User Manual for Dy. Inspector of Survey.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
         
          <td colspan="0">IV</td>
          <td colspan="0">Land Surveyor</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/4. User Manual for Land Surveyor.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
        <tr>
         
          <td colspan="0">V</td>
          <td colspan="0">Data Entry Operator</td>
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/5. User Manual for DEO.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
        
        </tr>
         

      </tbody>
    </table> 
                        </div>
                    </div>
                </div>
                  <div class="col-md-12">
                    <h3 class="contacts">User Manuals (R & R Module)</h3>
                    <div class="card">
                        <div class="card-body" style="padding: 10px;" >
                              
                 <table class="table  table-striped table-bordered UserManual_tbl">
      <thead>
        <tr>
          <th >S.NO.</th>
          <th colspan="2"> Designation</td> 
          <th>Download</td>
            
        </tr>
      </thead>
      <tbody>
        <tr>
          <th scope="row">1</th>
          <td colspan="2"> Panchayat Secretary</td> 
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/1. R&R - User Manual for Panchayat Secretary.pdf" target="_blank">
              <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
            
        </tr>
        <tr>
          <th scope="row">2</th>
          <td colspan="2"> Tahsildar</td> 
         <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/2. R&R - User Manual for Tahsildar.pdf" target="_blank">
             <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
           <tr>
          <th scope="row">3</th>
          <td colspan="2"> R&R Officer</td> 
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/3. R&R - User Manual for R&R Officer.pdf" target="_blank">
             <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
           <tr>
          <th scope="row">4</th>
          <td colspan="2"> Project Administrator(PA)</td> 
           <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/4. R&R - User Manual for Project Administrator.pdf" target="_blank">
                  <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
       
         

      </tbody>
    </table> 
                        </div>
                    </div>
                </div>
                <div class="col-md-12">
                    <h3 class="contacts">User Manuals (R & R Brown Data Module)</h3>
                    <div class="card">
                        <div class="card-body" style="padding: 10px;" >
                              
                 <table class="table  table-striped table-bordered UserManual_tbl">
      <thead>
        <tr>
          <th >S.NO.</th>
          <th colspan="2"> Designation</td> 
          <th>Download</td>
            
        </tr>
      </thead>
      <tbody>
       
           <tr>
          <th scope="row">1</th>
          <td colspan="2"> R&R Officer</td> 
          <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/1. RRO Login - User Manual for Brown Data Entry.pdf" target="_blank">
             <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
           <tr>
          <th scope="row">2</th>
          <td colspan="2"> Project Administrator(PA)</td> 
           <td><a href="https://elarrm.ap.gov.in/Aprrdownloads/usermanualsinpdf/2. PA Login - User Manual for Brown Data approval.pdf" target="_blank">
                  <i class="fa fa-file-pdf-o" aria-hidden="true"></i> </a></td>
          
        </tr>
       
         

      </tbody>
    </table> 
                        </div>
                    </div>
                </div>
            </div>
        </div>

             <script src="/APRR/assets/js/footer.js"></script>

        </main>
    </form>
     <%--<script src="../assets/js/jquery.min.js"></script>
    <script src="../assets/js/bootstrap.min.js"></script>--%>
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
    <style>
    @media (max-width: 768px) {    
    .topbar {
            display: none !important;
        }
        nav {
            padding-left: 0px !important;
            height: 100%;
            
        }
        .menu-wrap {
            padding: 15px;
            background-color: #245076;
            
        }
        .menu-wrap nav {
            height: 100% !important;
            min-height: 100% !important;
        }
        .headertoggle {
            padding-right: 0px !important;
        }
        .feat-item {
            height: 100% !important;
        }
        .slick-dots > li button {
            background-color: var(--theme-color) !important;
        }
    }
    @media (max-width: 850px) {
        .feat-item {
            padding: 13rem 0 0rem !important;
        }
    }
</style>
    <script type="text/javascript">
        var $affectedElements = $("*");
        $affectedElements.each(function () {
            var $this = $(this);
            $this.data("orig-size", $this.css("font-size"));
        });

        $("#btn-increase").click(function () {

            $("p, a, li, td, th, span, label").css("font-size", "15px");

            $("h1, h2, h3, h4, h5, h6").css("font-size", "17px");

        })

        $("#btn-decrease").click(function () {
            $("p, a, li, td, th, span, label").css("font-size", "12px");

            $("h1, h2, h3, h4, h5, h6").css("font-size", "15px");
        })

        $("#btn-orig").click(function () {
            $affectedElements.each(function () {
                var $this = $(this);
                $this.css("font-size", $this.data("orig-size"));
            });
        })

        function changeFontSize(direction) {
            $affectedElements.each(function () {
                var $this = $(this);
                $this.css("font-size", parseInt($this.css("font-size")) + direction);
            });
        }



        $(".color1").click(function () {
            $(".menu-wrap").css("background", "#e12454");
            $(".topbar").css("background", "#e12454");


        });
        $(".color2").click(function () {
            $(".menu-wrap").css("background", "#5cb75c");
            $(".topbar").css("background", "#5cb75c");
        });

        $(".color3").click(function () {
            $(".menu-wrap").css("background", "#33b2dc");
            $(".topbar").css("background", "#33b2dc");
        });
        $(".color4").click(function () {
            $(".menu-wrap").css("background", "#245076");
            $(".topbar").css("background", "#245076");
        });

        $(".nocolor").click(function () {
            $("body").css({ "-moz-filter": "grayscale(0%)", "-webkit-filter": "grayscale(0%)", "filter": "white", "filter": "grayscale(0%)" });

            $("body").css("background", "url(../images/bg-ts.jpg)");

        });

        $(".color1").click(function () {
            $("body").css({ "-moz-filter": "grayscale(0%)", "-webkit-filter": "grayscale(0%)", "filter": "white", "filter": "grayscale(0%)" });

            $("body").css("background", "url(../images/bg-ts.jpg)");

        });
    </script>	
    <style>
    @media (max-width: 768px) {    
    .topbar {
            display: none !important;
        }
        nav {
            padding-left: 0px !important;
            height: 100%;
            
        }
        .menu-wrap {
            padding: 15px;
            background-color: #245076;
            
        }
        .menu-wrap nav {
            height: 100% !important;
            min-height: 100% !important;
        }
        .headertoggle {
            padding-right: 0px !important;
        }
        .feat-item {
            height: 100% !important;
        }
        .slick-dots > li button {
            background-color: var(--theme-color) !important;
        }
    }
    @media (max-width: 850px) {
        .feat-item {
            padding: 13rem 0 0rem !important;
        }
    }
</style>
    <script type="text/javascript">
        $('.menu-item-has-children a').click(function () {
            //alert('hi');
            $('.menu-item-has-children ul').toggleClass('submenuvisible');
        });
    </script>
    <style>
        @media (max-width: 768px) {
            .menu-item-has-children ul.list-unstyled.submenuvisible {
                display: block !important;
            }

            .menu-item-has-children ul {
                display: none !important;
            }
        }
    </style>
</body>
</html>
