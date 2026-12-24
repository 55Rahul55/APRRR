<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrackStatus.aspx.cs" Inherits="APRR.TrackStatus" %>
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
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.6.2/css/font-awesome.min.css"
        integrity="sha384-aNUYGqSUL9wG/vP7+cWZ5QOM4gsQou3sBfWRr/8S3R1Lv0rysEmnwsRKMbhiQX/O" crossorigin="anonymous" />--%>
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <%--<script src="/APRR/assets/js/jquery.min.js"></script>--%>
    <link href="../assets/css/latest-style.css" rel="stylesheet" />
    
      <script type="text/javascript">

          function onSpIndentData() {

          }

          function onViewEdit() {
              var Pid = $("#txtReferenceNo").val();
              $.ajax({
                  type: "POST",
                  url: "TrackStatus.aspx/GetProjectData",
                  data: "{'Pid':'" + Pid + "'}",
                  contentType: "application/json; charset=utf-8",
                  dataType: "json",
                  success: function (data) {
                      alert("Success");
                      return false;
                  },
                  failure: function (response) {
                      alert("Fail");
                      return false;
                  }
              });

              //window.location="ViewRegDetails.aspx"
              return false;
          }
          function MyFunction(obj) {
              Status = obj;
              // var Status = "Pending at Superintendent,R&R";
              //var Status = "Pending at JointDirectior,R&R";
              //var Status = "Pending at Commissioinerr,R&R"
              Status = Status.toUpperCase();
               //Status = "S";
              if (Status == "S") {

                  var elemSP = document.getElementById('divSP');
                  elemSP.className += "order-tracking completed";

                  var elemJD = document.getElementById('divJD');
                  // elemJD.className += "order-tracking";
                  elemJD.className += " completed";
                  $("#lblJDStat").removeClass('is-complete').addClass('not-complete');

                  var elemCmsnr = document.getElementById('divCmsnr');
                  elemCmsnr.className += "order-tracking";
              }
              else if (Status == "J") {
                  var elemJD = document.getElementById('divJD');
                  // elemJD.className += " order-pending";
                  elemJD.className += "order-tracking completed";

                  var elemCmsnr = document.getElementById('divCmsnr');
                  // elemCmsnr.className += "not-complete";
                  elemCmsnr.className += " completed";


                 // var elemJD = document.getElementById('divJD');
                  //elemJD.className += "order-tracking completed";

                 // var elemCmsnr = document.getElementById('divCmsnr');
                 // elemCmsnr.className += "not-complete";
              }
              else if (Status == "C") {
                   //var elemJD = document.getElementById('lblJDStat');
                   //elemJD.className += "not-complete is-complete";

                  var elemCmsnr = document.getElementById('lblcmsnr');
                  elemCmsnr.className += " is-complete";

              }
              else if (Status == "CR") {
                  var elemSP = document.getElementById('divSP');
                  elemSP.className += "order-tracking";

                  var elemJD = document.getElementById('divJD');
                  elemJD.className += "order-tracking";

                  var elemCmsnr = document.getElementById('divCmsnr');
                  elemCmsnr.className += "order-tracking";
              }
          }
          $(document).ready(function () {

              $("#divMainPanel").hide();
              $("#lblNoData").hide();
              return false;

          });
          function onGo() {
              var RefNo = $("#txtReferenceNo").val();
              if (RefNo == "" || RefNo == undefined || RefNo == null) {
                  alert("Please Enter Reference No.");
                  return false;
              }
              //else {
              //    $("#lblrefNo").text(RefNo);

              //    //return false;
              //}

          }
          function AllowSpace(txt) {
              var txtbx = txt;
              var amount = document.getElementById('' + txtbx + '').value;
              var de1 = amount.charAt(0);
              var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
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



          function onlyNum() {
              var ch = String.fromCharCode(event.keyCode);
              var filter = /[0-9 ]/;
              if (!filter.test(ch)) {
                  event.returnValue = false;
              }
          }
    </script>


    <style>
        #lblSPName {
            position: absolute;
            left: 33%;
            top: -30px;
        }

        #lblJDName {
            position: absolute;
            left: 35%;
            top: -30px;
        }

        #lblCmsnrName {
            position: absolute;
            left: 35%;
            top: -30px;
        }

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
        .contact-box{padding-bottom:0px !important}
        .form-control {
            margin-bottom: 20px;
        }

        .form-label {
            font-weight: 600;
            font-size: 14px;
        }
    </style>
     <style>
         .hh-grayBox {
             background-color: #F8F8F8;
             margin-bottom: 20px;
             margin-top: 10px;
         }

         .pt45 {
             padding-top: 45px;
         }

         .order-tracking {
             text-align: center;
             width: 33.33%;
             position: relative;
             display: block;
         }

             .order-tracking .is-complete {
                 display: block;
                 position: relative;
                 border-radius: 50%;
                 height: 30px;
                 width: 30px;
                 border: 0px solid #AFAFAF;
                 background-color: #f7be16;
                 margin: 0 auto;
                 transition: background 0.25s linear;
                 -webkit-transition: background 0.25s linear;
                 z-index: 2;
             }

                 .order-tracking .is-complete:after {
                     display: block;
                     position: absolute;
                     content: '';
                     height: 14px;
                     width: 7px;
                     top: -2px;
                     bottom: 0;
                     left: 5px;
                     margin: auto 0;
                     border: 0px solid #AFAFAF;
                     border-width: 0px 2px 2px 0;
                     transform: rotate(45deg);
                     opacity: 0;
                 }

             .order-tracking.completed .is-complete {
                 border-color: #27aa80;
                 border-width: 0px;
                 background-color: #27aa80;
             }

                 .order-tracking.completed .is-complete:after {
                     border-color: #fff;
                     border-width: 0px 3px 3px 0;
                     width: 7px;
                     left: 11px;
                     opacity: 1;
                 }

             .order-tracking p {
                 color: #A4A4A4;
                 font-size: 16px;
                 margin-top: 8px;
                 margin-bottom: 0;
                 line-height: 20px;
             }

                 .order-tracking p span {
                     font-size: 14px;
                 }

             .order-tracking.completed p {
                 color: #000;
             }

             .order-tracking::before {
                 content: '';
                 display: block;
                 height: 3px;
                 width: calc(100% - 40px);
                 background-color: #f7be16;
                 top: 13px;
                 position: absolute;
                 left: calc(-50% + 20px);
                 z-index: 0;
             }

             .order-tracking:first-child:before {
                 display: none;
             }

             .order-tracking.completed:before {
                 background-color: #27aa80;
             }

         .not-complete {
             display: block;
             position: relative;
             border-radius: 50%;
             height: 30px;
             width: 30px;
             border: 0px solid #AFAFAF;
             background-color: #f7be16;
             margin: auto;
             -webkit-transition: background 0.25s linear;
             z-index: 2;
         }

         .order-pending:before {
             content: '' !important;
             display: block !important;
             height: 3px !important;
             width: calc(100% - 40px) !important;
             background-color: #27aa80 !important;
             top: 13px !important;
             position: absolute !important;
             left: calc(-50% + 20px) !important;
             z-index: 0 !important;
         }

         ol.progtrckr {
             margin: 0;
             padding: 0;
             list-style-type none;
         }

             ol.progtrckr li {
                 display: inline-block;
                 text-align: center;
                 line-height: 3.5em;
             }

             ol.progtrckr[data-progtrckr-steps="2"] li {
                 width: 49%;
             }

             ol.progtrckr[data-progtrckr-steps="3"] li {
                 width: 33%;
             }

             ol.progtrckr[data-progtrckr-steps="4"] li {
                 width: 24%;
             }

             ol.progtrckr[data-progtrckr-steps="5"] li {
                 /*width: 19%;*/
             }

             ol.progtrckr[data-progtrckr-steps="6"] li {
                 width: 16%;
             }

             ol.progtrckr[data-progtrckr-steps="7"] li {
                 width: 14%;
             }

             ol.progtrckr[data-progtrckr-steps="8"] li {
                 width: 12%;
             }

             ol.progtrckr[data-progtrckr-steps="9"] li {
                 width: 11%;
             }

             ol.progtrckr li.progtrckr-done {
                 color: black;
                 border-bottom: 4px solid yellowgreen;
             }

             ol.progtrckr li.progtrckr-todo {
                 color: silver;
                 border-bottom: 4px solid silver;
             }

             ol.progtrckr li:after {
                 content: "\00a0\00a0";
             }

             ol.progtrckr li:before {
                 position: relative;
                 bottom: -2.5em;
                 float: left;
                 left: 50%;
                 line-height: 1em;
             }

             ol.progtrckr li.progtrckr-done:before {
                 content: "\2713";
                 color: white;
                 background-color: yellowgreen;
                 height: 2.2em;
                 width: 2.2em;
                 line-height: 2.2em;
                 border: none;
                 border-radius: 2.2em;
             }

             ol.progtrckr li.progtrckr-todo:before {
                 content: "\039F";
                 color: silver;
                 background-color: white;
                 font-size: 2.2em;
                 bottom: -1.2em;
             }
        
         .h100vh {
            height: 100%;
            min-height: 100vh;
         }
         .registrationform {
            margin-bottom: 60px; 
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
</head>

<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="h100vh">

            <main>
                <script src="/APRR/assets/js/header.js"></script>

                <asp:UpdatePanel ID="up1" runat="server" class="container md-p-0">
                    <ContentTemplate>
                        <section>
                                <asp:Panel ID="pnlgrid" runat="server">
                                        <div class="container">
                                            <div class="registrationform">
                                                <h1>Requiring Body Registration Status Details <i class="fa fa-search"></i></h1>
                                                <div class="row" style="margin: 0px;">                                               
                                                <div>
                                                    <div>
                                                        <div class="row">
                                                            <div class="col-xs-12 col-sm-6 col-md-5 col-lg-5 col-xl-5">
                                                                <div class="input-group">
                                                                    <span class="input-group-text fw-bold"  id="lblProjectId">Enter Project ID/ Ref No:</span>                                                   
                                                                    <asp:TextBox ID="txtReferenceNo"  onkeyup="return AllowSpace(this.id)" CssClass="form-control m-0 bg-transparent" placeholder="Enter Reference No" MaxLength="10" runat="server"></asp:TextBox>
                                                                    <asp:Button ID="btnGo" runat="server" OnClientClick="return onGo();"  CssClass="btn btn-primary" Text="Go" OnClick="btnGo_Click" /> 
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <div id="divMainPanel" runat="server">
                                 
                                                        <div class="alert alert-success p-1 mt-2 b-l-3">
                                                            <div class="md-d-flex m-0">
                                                                <div><b>Project Name :</b>  <span id="lblPrjctName" runat="server"></span></div> 
                                                                <div><b>Status  :</b> <span id="lblStatus" runat="server"></span></div>
                                                            </div>
                                                        </div>

                                                        <div class="">
                                                            <div class="">
                                                                <ol class="progtrckr" data-progtrckr-steps="5">
                                                                <div class="col-12 col-md-12 pt45">
                                                                    <div class="row justify-content-between mobileviewstatus">
                                                    
                                                                        <div id="divSP" class="order-tracking completed">
                                                                            <span id="lblSPName" runat="server"> Superintendent,R&R<br></span>
                                                                            <span class="is-complete"></span>
                                                                            <li id="liSpIndent" onclick="return onSpIndentData(this);" "> 
                                                                              <p id="PSP">
                                                                               <span id="lblstatusAtSP" runat="server"></span>
                                                                                <span id="lblSPSubmitDate" runat="server"></span>
                                                                            </p>
                                                                            </li>
                                                                        </div>

                                                                        <div id="divJD" class="order-tracking completed">
                                                                            <%--<span id="lblJDStat" class="not-complete"></span>--%>
                                                                            <span id="lblJDName" runat="server">Joint Director,R&R<br></span>
                                                                            <span id="lblJDStat" class="is-complete"></span>
                                                                            <li id="liJD" onclick="return onJDData(this);" "> 
                                                                            <p>
                                                                                <span id="lblstatusAtJD" runat="server"></span>
                                                                                <span id="lblJDAprvalDate" runat="server"></span>
                                                                            </p>
                                                                             </li>
                                                                        </div>

                                                                        <div id="divCmsnr" class="order-tracking completed">
                                                                        <%--<div id="divCmsnr" class="order-tracking order-pending">--%>
                                                                            <span id="lblCmsnrName" runat="server">Commissioner, R&R<br></span>
                                                                            <%--<span class="is-complete"></span>--%>
                                                                            <span id="lblcmsnr" class="not-complete"></span>
                                                                            <li id="liComissioner" onclick="return onComissionerData(this);" "> 
                                                                            <p>
                                                                               <span id="lblstatusAtCmsnr" runat="server"></span>
                                                                                <span id="lblCmsnrAprvalDate" runat="server"></span>
                                                                            </p>
                                                                            </li>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                    </ol>
                                                            </div>
                                                        </div>


                                                            <style>
                                                                #tbltrackDetails td {
                                                                    border-width: 1px;
                                                                    border-top-width: 0;
                                                                }

                                                                #tbltrackDetails .lefttd {
                                                                    background: #c5dcff;
                                                                    text-align: right;
                                                                    font-weight: bold !important;
                                                                }

                                                                #tbltrackDetails tbody tr:nth-child(odd) {
                                                                    background: #bce9bc !important;
                                                                }
                                                                #trackDetails table {
                                                                    font-size: 14px;
                                                                }
                                                            </style>

                                                        <div id="trackDetails" style="">
                                                            <table id="tbltrackDetails" class="table table-bordered table-responsive table-primary">
                                                                <tr>
                                                                    <td class="lefttd">Project Name </td>
                                                                    <td><asp:Label ID="lblProjectName" runat="server"  style="" /></td>
                                                                </tr>

                                                                <tr>
                                                                    <td class="lefttd">Submitted Date</td>   
                                                                        <td><asp:Label runat="server" ID="lblSubmittedDate" style="" /></td>
                                                                </tr>

                                                                <tr>
                                                                    <td class="lefttd">Status At Superintendent, R&R </td>  
                                                                                                   
                                                                <td><asp:Label runat="server" ID="lblSPStatus" style="" />
                                                               <asp:LinkButton ID="lnkViewEdit" runat="server" style="margin-left:200px;color:blue;font-family:none;font-size:20px;"    OnClick ="btnView_Click" Text="Edit/View Details"/></td>
 
                                                                </tr>

                                                               <%-- <tr>
                                                                    <td class="lefttd">Remarks by Superintendent, R&R 
                                                                                                                       </td>
                                                                    <td> <asp:Label runat="server" ID="lblSPRemarks" style="" />
                                                                        <%--OnClientClick="return onViewEdit();"
                                                                        <asp:LinkButton ID="lnkViewEdit" runat="server"   OnClick ="btnView_Click" Text="Edit/View Details"/>
                    </td>
                                               
                                                                </tr>--%>

                                                                <tr>
                                                                    <td class="lefttd">Date of Approval/Clarification   
                                                    
                                                                    </td>
                                                                    <td>
                                                                        <asp:Label runat="server" ID="lblSPDateofDelivery" style="" />
                                                                    </td>

                                                                </tr>

                                                                <tr>
                                                                    <td class="lefttd">Status At Joint Director, R&R 
                                                 
                                                                    </td>
                                                                    <td>
                                                                           <asp:Label runat="server" ID="lblJDStatus" style="" />

                                                                    </td>
                                                                </tr>

                                                               <%-- <tr>
                                                                    <td class="lefttd">Remarks by Joint Director, R&R  
                                                  
                                                                    </td>
                                                                    <td>
                                                                          <asp:Label runat="server" ID="lblJDRemarks" style="" />
                                                                    </td>
                                                                </tr>--%>

                                                                <tr>
                                                                    <td class="lefttd">Date of Approval/Clarification   
                                                                                                                       </td>
                                                                    <td>
                                                                        <asp:Label runat="server" ID="lblJDDateofDelivery" style="" />
 

                                                                    </td>
                                                                </tr>

                                                                  <tr>
                                                                    <td class="lefttd">Status At Commissioner, R&R   
                                                                                                                        </td>
                                                                      <td><asp:Label runat="server" ID="lblCmsnrStatus" style="" />
                    </td>
                                                                </tr>

                                                                <%--<tr>
                                                                    <td class="lefttd">Remarks by Commissioner, R&R  
                                                    
                                                                    </td>
                                                                    <td><asp:Label runat="server" ID="lblCmsnrRemarks" style="" /></td>
                                                                </tr>--%>

                                                                <tr>
                                                                    <td class="lefttd">Date of Approval/Clarification   
                                                    
                                                                    </td>
                                                                    <td><asp:Label runat="server"  ID="lblCmsnrDateofDelivery" style="" /></td>
                                                                </tr>

                                                            </table>
                                                        </div>

                                                            <div id="divNoData" runat="server">
                                                                <span id="lblNoData" runat="server"></span>
                                                            </div>
                                                        </div>
                                                       </div>
                                                    </div>
                                                </div>
                                            </div>
                                            </div>
                                        </div>
                                </asp:Panel>
                        </section>
                    </ContentTemplate>
                    <Triggers>
                     

                    </Triggers>
                </asp:UpdatePanel>
                <script src="/APRR/assets/js/footer.js"></script>
            </main>



        </div>

        <asp:HiddenField ID="hdnStatus" runat="server" />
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
        header {
            height: 150px;
        }
        
        .contacts {
            text-align: center;
            color: #fff;
            margin: 10px 0px;
            background: #003f6f;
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
        section {
                margin-bottom: 45px;
                margin-top: 15px;
            }
        .registrationform {
            margin-top: 0px !important;
        }
        #trackDetails {
            width: 80%; 
            margin: 0 auto;
        }
        @media (max-width: 768px) {
            .mobileviewstatus {
                display: block;
                text-align: center;
            }
            .order-tracking {
                width: 100% !important;
            }
            .order-tracking::before {
                display: none;
            }
            .registrationform h1 {
                font-size: 12px;
                margin: 0px 10px;
                margin-bottom: 5px;
                text-align: center;
                display: block;
            }
           .registrationform {
            margin-top: 10px !important;
        }
           #trackDetails {
            width: 100%; 
            margin: 0 auto;
        }
             section {
                margin-bottom: 35px;
            }
            .input-group > span,
            .input-group > input {
                min-width: 100% !important;
            }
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
