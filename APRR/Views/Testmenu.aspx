<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Testmenu.aspx.cs" Inherits="APRR.Views.Testmenu" %>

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
    <%-- <link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css"/>--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <%--<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.6.2/css/font-awesome.min.css"
        integrity="sha384-aNUYGqSUL9wG/vP7+cWZ5QOM4gsQou3sBfWRr/8S3R1Lv0rysEmnwsRKMbhiQX/O" crossorigin="anonymous" />--%>
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <!--------------------------datatable----------------------------------------->
    <link href="/APRR/assets/DataTables/datatables.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/buttons.dataTables.min.css" />
     <%-- <link rel="stylesheet" href="/APRR/assets/css/jquery.dataTables.min.css" />
    <link href="/APRR/assets/assets/libs/datatables.net-bs4/css/dataTables.bootstrap4.min.css" rel="stylesheet" />--%>
    <script language="javascript" type="text/javascript">        window.onback = history.forward();</script>

    <link href="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />
    <script src="/APRR/assets/assets/libs/sweetalert2/sweetalert2.min.js"></script>
      <link href="../Styles/signstyle.css" rel="stylesheet" />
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

        function ConfirmMessage1(msg) {
            Swal.fire({
                title: 'Are you sure?',
                text: msg,
                icon: 'warning',
                showCancelButton: true,
                timerProgressBar: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'
            }).then((result) => {
                if (result.isConfirmed) {
                    return true; // Post the surrounding form

                }
                else {
                    return false;
                }
            });

            //swal({
            //    title: "Are you sure?",
            //    text: msg,
            //    icon: "warning",
            //    buttons: [
            //      'No',
            //      'Yes'
            //    ],

            //}).then(function (isConfirm) {
            //    if (isConfirm) {
            //        return true;
            //    } else {
            //        return false;
            //    }
            //});
        }

    </script>
    <style>
        .form-control {
            background: #f9f9f9 !important;
        }

        body {
            background: #fff;
        }

        header {
            background: #fff !important;
        }

        .bg-white {
            background: #fff !important;
        }

        .p10 {
            padding: 10px;
        }

        .mainsection {
            position: relative;
            height: 100%;
            min-height: 100vh;
        }

        .footerdiv {
            position: absolute;
            bottom: 0px;
            width: 100%;
        }

        .contact-box {
            min-height: calc(100vh - 234px);
        }
    </style>

    <style type="text/css">
        @media (min-width: 1200px) {
            .container {
                padding: 0px;
                width: 1280px !important;
                max-width: 1280px !important;
                min-width: 1280px !important;
            }

            .logo-info-bar-wrap {
                height: 80px !important;
            }
        }

        .fixed-table-toolbar .columns label {
            padding: 3px 5px !important;
            font-size: 11px !important;
        }

        .export .dropdown-menu > li > a {
            padding: 3px 5px !important;
            font-size: 12px !important;
        }



        nav > div ul ul {
            min-width: 270px !important;
        }



        /*.menu-wrap {
            display: none;
        }*/
        .menu-wrap nav {
            height: auto !important;
        }

        nav > div > ul > li {
            line-height: 1.875rem;
        }

        .paginate_button {
            color: #fff !important;
        }

        .paging_simple_numbers {
            background-color: #e0d4d4 !important;
            /*background-color: #003f6f !important;*/
            border-radius: 20px !important;
            padding: 2px !important;
            /* newly added */
            font-size: 13px;
            font-weight: bold;
        }

        .paginate_button.current {
            background-color: #fff !important;
        }

        .paginate_button {
            padding: 8px !important;
            line-height: 10px !important;
        }
        /*.paging_simple_numbers *,
       .paging_simple_numbers a {
        color: #fff !important;
       }*/

        .menu-wrap {
            background-color: #aba6a62b !important;
            margin-top: 0px;
            padding: 3px;
        }

        .header-right-btns {
            margin-top: 0px !important;
        }

        nav > div > ul > li {
            margin-right: 2px !important;
            background-color: #245076 !important;
            padding: 3px !important;
            border-radius: 5px !important;
        }

        .headertoggle i {
            font-size: 14px !important;
            background-color: #fff;
            padding: 3px;
            color: #245076;
            margin-right: 1px;
            border-radius: 20px;
            height: 20px;
            width: 20px;
            text-align: center;
        }

        table.table.table-bordered {
            margin-bottom: 5px;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        @media (max-width: 920px) {
            .md-mb-2 {
                margin-bottom: 10px;
            }
        }

        .aspNetDisabled {
            pointer-events: none;
            opacity: 0.65;
        }

        .modalmaster {
            position: fixed;
            z-index: 998;
            height: 100% !important;
            width: 100% !important;
            top: 0;
            display: block;
            background-color: Black !important;
            filter: grayscale(100%);
            opacity: 0.6;
        }

        .loadingmaster {
            font-family: Arial;
            font-size: 10pt;
            border: 5px solid #245076;
            width: 200px;
            height: 100px;
            display: none;
            position: fixed;
            background-color: #fff;
            z-index: 999;
        }
        nav > div ul .sub ul{
            left:-61%;
            min-width:164px !important;
        }
    </style>
  
</head>
<body>
    <form id="form1" runat="server">
   <div class="mainsection">
       <header class="stick style1 w-100">
           <div class="topbar bg-color1 w-100">
               <div class="container">
                   <div class="topbar-inner d-flex flex-wrap justify-content-between align-items-center w-100">
                       <ul class="topbar-info-list mb-0 list-unstyled d-inline-flex">
                           <li><i class="thm-clr fa fa-map-marker"></i>

                               <span id="lblUserName" style="font-weight: bold;">User ID : LAO00319, Designation : LAO</span>
                           </li>


                       </ul>
                       <ul class="topbar-links mb-0 list-unstyled d-inline-flex">
                           <li><b>Last Login Information : </b>
                               <span id="lblLastLoginInfo" style="font-weight: bold;">Dec 21 2023 12:53PM</span></li>

                       </ul>
                   </div>
               </div>
           </div>
           <div class="logo-info-bar-wrap w-100">
               <div class="container">

                   <div class="row">

                       <div class="col-md-1">
                           <a href="#" title="APLOGO">
                               <img src="/APRR/assets/images/aplogo-shadow.png"></a>
                       </div>
                       <div class="col-md-6">
                           <div class="logo">
                               <div class="mb-0 logotext">
                                   <a href="#" title="Home"><span class="fs-35">e-LARRM</span>
                                       <br>
                                       <span class="fs-18">Land Acquisition and R&amp;R Management</span>
                                       <br>
                                       <span class="fs-12">Commissioner Rehabilitation and Resettlement</span>
                                       <br>
                                       <span class="fs-11">Government of Andhra Pradesh</span></a>
                               </div>
                           </div>
                       </div>
                       <div class="col-md-5">
                           <div class="cm bluetext" style="line-height: 18px;">
                               <a href="#" title="Home" style="float: left; margin-top: 10px; margin-right: 20px;"><span class="fs-14">Sri YS Jagan Mohan Reddy</span>
                                   <br>
                                   <span class="fs-12">Hon'ble Chief Minister</span>
                                   <br>
                                   <span class="fs-12">Government of Andhra Pradesh</span></a>
                               <img src="/APRR/assets/images/apcm.png">
                           </div>
                       </div>
                   </div>
               </div>
           </div>

           <div class="menu-wrap stickyheadernew bg-color1">


               <div class="container md-p-0">
                   <nav class="d-inline-flex justify-content-between align-items-center w-100">
                       <span class="rspn-mnu-btn mobiletoggle"><i class="fa fa-list-ul"></i></span>
                       <div class="header-left headertoggle">
                           <ul class="mb-0 list-unstyled d-inline-flex">

                               <li class=""><a href="/APRR/Views/LAODashboard.aspx" title=""><i class="fa fa-tachometer"></i>&nbsp;Dashboard </a></li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-file-text"></i>&nbsp;Requisition </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/LAOReqRpt.aspx" id="Distreports">View Project &amp; Requisition Details</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-binoculars"></i>&nbsp;PN </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"> 
                                            <a href="javascript:void(0);" title=""> &nbsp;FORM - VI (A) </a> </li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/ViewDraftPNLAO.aspx" id="A2">Submit Draft PN</a></li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/ViewPNLAO.aspx" id="A3">View/ Download PN</a></li>
                                       <li style="transition-delay: 200ms;"><a runat="server" href="/APRR/Views/PNPubDetails.aspx" id="A4">Enter the Published Details of PN</a></li>
                                       <li style="transition-delay: 250ms;"><a runat="server" href="/APRR/Views/Vib.aspx" id="A5">Generate VI(B) Notice</a></li>
                                       <li style="transition-delay: 300ms;"><a runat="server" href="/APRR/Views/sixbnoticeprofarmagenaration.aspx" id="A6">View / Download VI(B) Notice</a></li>
                                       <li style="transition-delay: 350ms;"><a runat="server" href="/APRR/Views/Projectwisebudgetdetails.aspx" id="A7">Project wise Sanctions</a></li>
                                       <li style="transition-delay: 400ms;"><a runat="server" href="/APRR/Views/Blockchain.aspx" id="A8">Post the Document to Blockchain</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user"></i>&nbsp;Dy. Tahsildar </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/AppointmentofTahsildar.aspx" id="A9">Appointment of Deputy Tahsildar</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-book"></i>&nbsp;DD </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/LAOReqRpteditpnwise.aspx" id="A10">Finalize Requisition Details</a></li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/DDEntry.aspx" id="A11">FORM - VII</a></li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/ViewDraftDDLAO.aspx" id="A12">Submit Draft DD</a></li>
                                       <li style="transition-delay: 200ms;"><a runat="server" href="/APRR/Views/ViewDDLAO.aspx" id="A13">View / Download DD</a></li>
                                       <li style="transition-delay: 250ms;"><a runat="server" href="/APRR/Views/PubDetails.aspx" id="A14">Enter the Published Details of Declaration</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-inr"></i>&nbsp;Award </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/DeterminationofMVRequests.aspx" id="A15">Determination of Market Value</a></li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/FormIXnew.aspx" id="A16">Enter Details for Form - IX</a></li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/FormIXProfarmaGenaration.aspx" id="A17">Generate Form - IX [As per Land Percel]</a></li>
                                       <li style="transition-delay: 200ms;"><a runat="server" href="/APRR/Views/AwardEnquiryNotice.aspx" id="A18">Award Enquiry Notice [21(1)]</a></li>
                                       <li style="transition-delay: 250ms;"><a runat="server" href="/APRR/Views/AwardEnquiryNoticeProfarmagenaration.aspx" id="A19">View / Download Award Enquiry Notice [21(1)]</a></li>
                                       <li style="transition-delay: 300ms;"><a runat="server" href="/APRR/Views/FormIXPrfaAdhaar.aspx" id="A20">Generate Form - IX [Individual]</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user"></i>&nbsp;Payments </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/InitiatePayment.aspx" id="A21">Initiate Payments</a></li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/Possessiontaken.aspx" id="A22">Possession Taken</a></li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/Possessionhanded.aspx" id="A23">Possession Handover</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user"></i>&nbsp;Legal Management </a>
                                   <ul class="mb-0 list-unstyled">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/LegalCaselao.aspx" id="A24">View Legal Case Details</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user"></i>&nbsp;Brown Data </a>
                                   <ul class="mb-0 list-unstyled sub">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/ReqBrownDataNewDashboard.aspx" id="A25">Enter Details for Preliminary Notification</a></li>
                                        <li class="menu-item-has-children">
                                                <a href="javascript:void(0);" title=""> &nbsp;PNghjghj </a>
                                                       <ul class="mb-0 list-unstyled">
                                                           <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/Form6A.aspx" id="A1"> dfgdfg</a></li>
                                                           <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/ViewDraftPNLAO.aspx" id="A40">dfgdfg</a></li>
                                                          <li style="transition-delay: 400ms;"><a runat="server" href="/APRR/Views/Blockchain.aspx" id="A41">sdfdsf</a></li>
                                                       </ul>
                                              </li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/ReqBrownDataDashboard.aspx" id="A26">Enter Details for Preliminary Notification (Existing Project)</a></li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/ReqBrownDataNewDDDashboard.aspx" id="A27">Enter Details for Draft Decleration</a></li>
                                       <li style="transition-delay: 200ms;"><a runat="server" href="/APRR/Views/ReqBrownDataDDDashboard.aspx" id="A28">Enter Details for Draft Decleration (Existing Project)</a></li>
                                   </ul>
                               </li>
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user"></i>&nbsp;Act 2018 </a>
                                   <ul class="mb-0 list-unstyled sub">
                                       <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/LAOReqRpt18act.aspx" id="A29">View Project &amp; Requisition Details - 2018 Act</a></li>
                                       <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/Form6A18Act.aspx" id="A30">FORM - C</a></li>
                                        <li class="menu-item-has-children">
                                                <a href="javascript:void(0);" title=""> &nbsp;PNghjghj </a>
                                                       <ul class="mb-0 list-unstyled">
                                                           <li style="transition-delay: 50ms;"><a runat="server" href="/APRR/Views/Form6A.aspx" id="A38"> dfgdfg</a></li>
                                                           <li style="transition-delay: 100ms;"><a runat="server" href="/APRR/Views/ViewDraftPNLAO.aspx" id="A39">dfgdfg</a></li>
                                                          <li style="transition-delay: 400ms;"><a runat="server" href="/APRR/Views/Blockchain.aspx" id="A45">sdfdsf</a></li>
                                                       </ul>
                                              </li>
                                       <li style="transition-delay: 150ms;"><a runat="server" href="/APRR/Views/ViewDraftPNLAO18ACT.aspx" id="A31">Submit Draft Form C</a></li>
                                       <li style="transition-delay: 200ms;"><a runat="server" href="/APRR/Views/ViewPNLAO18act.aspx" id="A32">View/ Download Form C</a></li>
                                       <li style="transition-delay: 250ms;"><a runat="server" href="/APRR/Views/PNPublications18Act.aspx" id="A33">Enter the Published Details of Form-C</a></li>
                                       <li style="transition-delay: 300ms;"><a runat="server" href="/APRR/Views/FormD18Act.aspx" id="A34">FORM - D</a></li>
                                       <li style="transition-delay: 350ms;"><a runat="server" href="/APRR/Views/DLNCProceedings.aspx" id="A35">Upload DLNC Proceedings</a></li>
                                       <li style="transition-delay: 400ms;"><a runat="server" href="/APRR/Views/FormG3Generation.aspx" id="A36">FORM - GIII</a></li>
                                       <li style="transition-delay: 450ms;"><a runat="server" href="/APRR/Views/AwardGeneration.aspx" id="A37">Award Proceedings</a></li>
                                   </ul>
                               </li>

                           </ul>
                       </div>
                       <div class="header-right-btns headertoggle">
                           <ul class="mb-0 list-unstyled d-inline-flex">
                               <li class="menu-item-has-children"><a href="javascript:void(0);" title=""><i class="fa fa-user fa-2x"></i></a>
                                   <ul class="mb-0 list-unstyled" id="rightmenuul">
                                       <li style="transition-delay: 50ms;"><a href="UserTokenRegistration.aspx" title="" class="text-warning"><i class="fa fa-home"></i>Token Registration</a></li>
                                       <li style="transition-delay: 100ms;"><a href="/APRR/Views/ChangePassword.aspx" class="text-success"><i class="fa fa-lock"></i>Change Password</a></li>
                                       <li style="transition-delay: 150ms;"><a href="/APRR/Views/Logout.aspx" title="" class="text-danger"><i class="fa fa-power-off"></i>Logout</a></li>
                                   </ul>
                               </li>
                           </ul>
                       </div>

                   </nav>
               </div>
           </div>



       </header>
       </div>
    </form>
</body>
</html>
