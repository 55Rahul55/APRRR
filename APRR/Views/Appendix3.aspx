<%--<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Appendix3.aspx.cs" Inherits="APRR.Views.Appendix3" %>--%>

<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Appendix.Master" AutoEventWireup="true" CodeBehind="Appendix3.aspx.cs" Inherits="APRR.Views.Appendix3" %>

<%--<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>--%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
       <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
      <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    
      <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--<link href="../assets/canvas/DatePicker.css" rel="stylesheet" />--%>
    <%--<link href="../assets/canvas/bootstrap.min.css" rel="stylesheet" />--%>

    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
    <script type="text/javascript">
        function CheckZeroSeries() {
            var Firstval = $('#ContentPlaceHolder1_txtEstimatedcostofProject').val().replace(/[\s\0\n\r]/g, "");
            if (Firstval.indexOf(0) == "0" || Firstval.indexOf(0) == 0) {
                alert('should not be 0');
                $('#ContentPlaceHolder1_txtEstimatedcostofProject').val("");
                $('#ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                return false;
            }
        }

    </script>
    <style>
        /*#ContentPlaceHolder1_lstnonagri_gvNonAgri1_0 tbody:first-child,
        #ContentPlaceHolder1_lstagri_gvAgri1_0 tbody:first-child {
            display: none;
        }*/

        .copyright {
            position: absolute !important;
        }

        .card-style1 {
            padding-top: 30px !important;
        }

        .form-control {
            margin-bottom: 20px;
            height: 40px;
        }

        .on-lable label {
            float: left;
            width: 70%;
        }

        /*label {
            font-weight: 600;
            font-size: 15px;
            height: 50px;
            padding: 5px;
            padding-left: 8px;
        }*/

        .backs {
            background: #0000001f !important;
            overflow: hidden;
        }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 8px 14px;
            font-size: 12px;
        }

        .remarks .form-control {
            height: 52px;
        }

        .file-s {
            margin-bottom: 20px;
        }

            .file-s input {
                width: 100%;
                padding: 2px;
            }

        .contact-box table td {
            padding: 5px 10px !important;
        }

        .contact-box table tr {
            background: #fff !important;
        }
    </style>


    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />


    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <meta charset="utf-8" />
    <%--<link href="../assets/css/bootstrap.min.css" rel="stylesheet" />--%>


    <style type="text/css">
        .gvHeader table thead th:first-child {
            display: none;
        }

        .gvHeader table thead th:first-child {
            display: none;
        }

        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }
    </style>
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }

        .total-border {
            border: 2px solid black;
            height: auto !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
            padding: 20px !important;
        }

        /*table {
            width: 100% !important;
            min-width: 100% !important;
        }

        #ContentPlaceHolder1_gvAgri1,
        #ContentPlaceHolder1_gvAgri1 * {
            width: 100% !important;
        }*/

        /*#ContentPlaceHolder1_gvAgri1 td:first-child {
                display: none;
            }

            #ContentPlaceHolder1_gvAgri1 tr:first-child {
                display: none;
            }

        #ContentPlaceHolder1_gvNonAgri1 td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvNonAgri1 tr:first-child {
            display: none;
        }*/

        .gvFooter {
            background-color: #2c587e !important;
            color: white !important;
        }
    </style>


    <style>
        /*data table css starts*/
        table.dataTable thead th,
        table.dataTable tfoot th,
        table.dataTable tbody td,
        .table thead th,
        .table tbody td {
            font-weight: 100 !important;
            font-size: 12px !important;
        }
        /*data table css ends*/
    </style>


    <script>

        function EnableDisableButtons(e) {
            var hdnSubmitFlag = document.getElementById('<%= hdnSubmitFlag.ClientID %>').value;

            if (hdnSubmitFlag == "Y") {
                $("#btnDisplay").prop("disabled", true);
                $("#btnFinal").prop("disabled", true);

            }
            else {
                $("#btnDisplay").prop("disabled", false);
                $("#btnFinal").prop("disabled", false);
            }

            e.preventDefault();
        }


        //function hidebutton() {

        //    $("#btnDisplay").prop("disabled", true);
        //    $("#btnFinal").prop("disabled", true);
        //}
        //function ShowButton() {
        //    $("#btnDisplay").prop("disabled", false);
        //    $("#btnFinal").prop("disabled", false);
        //}


    </script>


     <style type="text/css">
    /*.modalclass
    {
        position: fixed;
        top: 0;
        left: 0;
        background-color: black;
        z-index: 99;
        opacity: 0.8;
        filter: alpha(opacity=80);
        -moz-opacity: 0.8;
        min-height: 100%;
        width: 100%;
    }*/
    .loading
    {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #67CFF5;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: White;
        z-index: 999;
    }
</style>


    <script type="text/javascript">
    function ShowProgress() {
        setTimeout(function () {
            debugger;
            var modal = $('<div />');
            modal.addClass("modal");
            $('body').append(modal);
            var loading = $(".loading");
            loading.show();
            var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
            var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
            loading.css({ top: top, left: left });
        }, 200);
    }
    
    //$(document).ready(function () {

    //    //$("#ContentPlaceHolder1_btnSave").bind("click", function () {
    //    //    debugger;
    //    //    ShowProgress();
    //    //})
    //    //$("#ContentPlaceHolder1_btnSubmit").bind("click", function () {
    //    //    debugger;
    //    //    ShowProgress();
    //    //})
    //});
</script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <asp:HiddenField ID="hfuserid" runat="server" />
        <asp:HiddenField ID="hfappno" runat="server" />
        <asp:HiddenField ID="hfrole" runat="server" />
        <asp:HiddenField ID="hdnSubmitFlag" runat="server" />

        <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>
        <div class="container-fluid">
            <div class="card-style1 append3">
                <h5 class="formmainheading" style="text-align: center; margin-bottom: 0px; margin-left: 90px;">Appendix - III </h5>

                <asp:UpdatePanel ID="up1" runat="server" style="width: 85%; border: 1px solid #000; padding: 10px 30px; margin-top: 10px !important; margin: auto; box-shadow: -1px -1px 9px 2px #383838; margin-bottom: 20px">
                    <ContentTemplate>
                        <asp:Panel ID="panel1" runat="server">
                            <div>
                                <h4 style="text-transform: uppercase; font-size: 16px; text-align: center; font-weight: 700">Certificate to be furnished along with the requisition for acquisition of land by the requiring authorities</h4>
                            </div>
                            <div class="text1">
                                <div class="row">
                                    <div class="col-lg-12">

                                        <h5 style="font-size: 15px">Name of the Project:
                                        <asp:Label ID="txtProjectName" runat="server"></asp:Label></h5>
                                        <%--<asp:TextBox ID="txtProjectName" runat="server" ReadOnly="true"></asp:TextBox>--%>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <h6 style="font-size: 15px">Certified By :-</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <%--<p style="font-size: 16px; color: #000; line-height: 35px">--%>
                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">
                                        1) The Project for which the land is sought to be acquired has been 
                                    Administratively approved vide Department letter No:
                                    </p>
                                </div>
                                <div class="col-lg-3" style="padding-right: 0px">
                                    <%--<asp:TextBox CssClass="form-control" ID="txtDepartmentletterNo" placeholder="Ex: ABCD12EF" runat="server" onkeypress="javascript:return allowAlphaNumericSpace(event);" Style="margin-right: 10px"></asp:TextBox>--%>

                                    <asp:TextBox CssClass="form-control" ID="txtDepartmentletterNo" placeholder="" runat="server"
                                        Style="margin-right: 10px; margin-bottom: 10px"></asp:TextBox>

                                </div>
                                <div class="col-lg-1" style="padding: 0px; text-align: center">
                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">Dated</p>
                                </div>
                                <div class="col-lg-3" style="padding: 0px;">

                                    <asp:TextBox CssClass="form-control" ID="txtDate" placeholder="Enter Date" runat="server" Style="margin-left: 5px; margin-bottom: 10px"
                                        AutoComplete="off" onkeypress="return false;">
                                    </asp:TextBox>
                                </div>
                                <%--<asp:TextBox ID="TextBox1" runat="server" onkeypress="return false;"></asp:TextBox>--%>
                                <%--<ajax:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy"
                                        OnClientDateSelectionChanged="CheckDate" TargetControlID="txtDate">
                                    </ajax:CalendarExtender>--%>
                            </div>


                            <div class="row ">
                                <div class="col-lg-4 ">
                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">
                                        2) The estimated cost of the project is of Rs.
                                    </p>
                                </div>
                                <div class="col-lg-3" style="padding: 0px;">
                                    <asp:TextBox ID="txtEstimatedcostofProject" placeholder="Ex: 0.00" onblur="return CheckZeroSeries();" Style="margin-bottom: 10px" runat="server" CssClass="decimal form-control" onkeypress="javascript:return isNumber(event)"></asp:TextBox>
                                </div>
                                <div class="col-lg-5 ">
                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">
                                        and necesary budget 
                                    was sanctioned and funds are
                                    </p>

                                </div>
                                <div class="col-lg-12">
                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">
                                        <%--and necesary budget 
                                    was sanctioned and funds are--%> 
                                        available towards the cost of acquisition. The funds 
                                    will be deposited as and when required.
                                    </p>
                                </div>

                            </div>

                            <div class="row">
                                <div class="col-lg-12">

                                    <p style="font-size: 16px; color: #000; margin-top: 5px; margin-bottom: 0px">
                                        3) The Department undertakes to pay the full amount, incase of decree by the land
                                    Acquisition, Rehabilitation and Resettlement Authority / High Court / Supreme Court
                                    as and when asked to do so by the Collector/District Collector.
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <div class="float-end">
                                        <h6>Requiring Body</h6>
                                    </div>
                                </div>
                            </div>


                            <div class="row">
                                <div class="float-end">
                                    <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />
                                    <input id="btnDisplay" type="button" class="btn btn-primary" value="Save" />
                                    <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save" Style="display: none" OnClick="btnSave_Click" />

                                    <asp:Button ID="btnPreview" runat="server" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#staticBackdrop"
                                        Text="Preview" Visible="true" OnClientClick="return EnableDisableButtons(event);" />

                                    <input id="btnFinal" type="button" class="btn btn-primary" value="Submit" />
                                    <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit" Style="display: none" OnClick="btnSubmit_Click" />



                                    <%--<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#staticBackdrop">
                                  Launch static backdrop modal
                                </button>--%>
                                </div>
                            </div>






                        </asp:Panel>






                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnSave" />
                        <asp:PostBackTrigger ControlID="btnSubmit" />
                        <asp:AsyncPostBackTrigger ControlID="btnPreview" EventName="Click" />
                        <%--<asp:PostBackTrigger ControlID="btnSubmitDisplay" />--%>
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>
    </section>





    <%--New code start--%>
    <!-- Modal -->
    <div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header" style="border-bottom: none;">
                    <%--<h1 class="modal-title fs-5" id="staticBackdropLabel">Modal title</h1>--%>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close" style="color: red !important;"></button>
                </div>
                <div class="modal-body">


                    <div id="divPopup" runat="server">
                        <%-- first page starts --%>
                        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                            <div class="container-fluid total-border">
                                <div id="divPrints">
                                    <div class="row" runat="server" style="border: 1px">
                                        <div class="col-md-12">
                                            <div class="mb-2">


                                                <h5 style="text-align: center; font-size: 20px; font-family: Poppins;">FORM-I
                                       <br />
                                                    [See rule-3]
                                                 <br />
                                                    <br />
                                                    Requisition for Land Acquisition
                                                 <br />
                                                </h5>

                                            </div>
                                        </div>
                                    </div>
                                    <br />
                                    <br />
                                    <br />
                                    <br />
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="">
                                                <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                                    <b style="color: black">From : </b>
                                                    <br />
                                                    <strong>
                                                        <asp:Label ID="lblDesignationName" runat="server"></asp:Label>
                                                        , &nbsp;&nbsp;
                                                        <asp:Label ID="lblName" runat="server"></asp:Label>
                                                    </strong>
                                                    <%-- Name :
                                                    <strong>
                                                        <asp:Label ID="lblName" runat="server"></asp:Label>
                                                       
                                                    </strong>--%>
                                                    <%--Designation--%>
                                                    <%-- and/or   <strong>
                                        
                                    </strong>of the Requiring Body --%>
                                                </p>

                                            </div>

                                        </div>

                                    </div>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="">
                                                <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                                    <b style="color: black">To : </b>
                                                    <br />
                                                    1. The District Collector , &nbsp;&nbsp;
                                   
                                                   <%-- District :&nbsp; <strong>
                                                        <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                                                    </strong>--%>
                                                    <strong>
                                                        <asp:Label ID="lblDistrict" runat="server"></asp:Label>
                                                    </strong>
                                                    <br />
                                                    <%--2.Commissioner,<br />
                                                    Rehabilitation &amp; Resettlement, Andhra Pradesh State.--%>
                                                    2. Commissioner,  Rehabilitation &amp; Resettlement, Andhra Pradesh State.
                                                </p>

                                            </div>

                                        </div>

                                    </div>
                                    <br />
                                    <br />
                                    <%-- <p style="text-align: center">****</p>--%>
                                    <section>

                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                            It is requested to acquire
                                 <strong>
                                     <asp:Label ID="lblAcquire" runat="server"></asp:Label>
                                 </strong>&nbsp;acre(s) of land for <strong>
                                     <asp:Label ID="lblProjectName" runat="server"></asp:Label>
                                 </strong>&nbsp;project/purpose and the details are furnished in Appendix I,II &amp; III along with three Combined Sketch showing the lands to be acquired.
                                        </p>

                                    </section>
                                    <section>

                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                            Requisite cost of acquisition including cost of social impact assessment study  (SIA) is available and will be deposited in your office, as and all further necessary information and assistance will be provided on the date/time appointed/stipulated by you.
                                        </p>
                                    </section>
                                    <p style="text-align: right; font-size: 12px; font-family: Poppins;">
                                        <br />
                                        <br />
                                        <strong>Yours faithfully</strong>
                                        <br />
                                        <strong style="color: black">Requiring body</strong>
                                    </p>
                                    <div style="min-height: 40px;"></div>
                                    <%--new code--%>
                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div style="float: left; font-size: 12px; font-family: Poppins;">
                                                <label><b>Requisition No. :</b></label>
                                                <asp:Label ID="lblFProjectId" runat="server"></asp:Label>
                                            </div>
                                        </div>

                                        <div class="col-sm-6">
                                            <div style="float: right; font-size: 12px; font-family: Poppins;">
                                                <label><b>Project Name :</b></label>
                                                <asp:Label ID="lblFProjectName" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="col-md-1"></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <%-- first page ends --%>

                        <%-- second page starts --%>
                        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                            <div class="container-fluid total-border">
                                <h5 class="text-center" style="font-size: 16px; font-family: Poppins;">Appendix-I</h5>
                                <br />
                                <div class="row" style="margin: 0px">
                                    <div class="col-md-12" style="margin: 0px; padding: 0px !important;">
                                        <table class="table table-bordered" style="font-weight: bold; vertical-align: middle; width: 100%; line-height: 20px; font-size: 12px; font-family: Poppins;">
                                            <tr style="width: 100%; background-color: #074a86 !important; color: whitesmoke">
                                                <td style="background-color: #074a86 !important; color: whitesmoke; width:50px;">1</td>
                                                <td style="background-color: #074a86 !important; color: whitesmoke">Name of the Project </td>
                                                <td style="background-color: #074a86 !important; color: whitesmoke">
                                                    <asp:Label ID="lblProject" runat="server" Text=""></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>2</td>
                                                <td>Name of the District </td>
                                                <td>
                                                    <asp:Label ID="lblDistricName" runat="server" Text=""></asp:Label></td>
                                            </tr>

                                            <tr>
                                                <td>3</td>
                                                <td>Name of the Mandal / Municipality  </td>
                                                <td>
                                                    <asp:Label ID="lblMandalName" runat="server" Text=""></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: 0">4</td>
                                                <td style="border-bottom: 0">Name of the Village </td>
                                                <td style="border-bottom: 0">
                                                    <asp:Label ID="lblVillageName" runat="server" Text=""></asp:Label></td>
                                            </tr>
                                            <tr>
                                                <td>5</td>
                                                <td colspan="2">Annexures attached below (Agriculture)  </td>

                                            </tr>

                                            <%--<tr>
                                                <td>6
                                                </td>
                                                <td>Area of the agricultural and irrigated multi-cropped land</td>
                                                <td>
                                                    <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label></td>
                                            </tr>--%>
                                            <tr>
                                                <td style="border-bottom: 0">6a</td>
                                                <td style="border-bottom: 0">Total area under requisition (in acres) (Agriculture Lands):</td>
                                                <td style="border-bottom: 0">
                                                    <b>
                                                        <asp:Label ID="lbltotalareaunderrequisitionagri" runat="server"></asp:Label></b>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="border-bottom: 0">6b</td>
                                                <td style="border-bottom: 0">Total area under requisition (in Sq.Yards) (Non-Agriculture Lands)
                                    :</td>
                                                <td style="border-bottom: 0">
                                                    <b>
                                                        <asp:Label ID="lbltotalareaunderrequisitionnonagri" runat="server"></asp:Label></b>
                                                </td>
                                            </tr>
                                        </table>


                                        <%--<tr>
                                                <td>7
                                                </td>
                                                <td>Reasons for inclusion of agricultural and irrigated multi-cropped land</td>
                                                <td>
                                                    <asp:Label ID="lblReason" runat="server" Text=""></asp:Label></td>
                                            </tr>--%>

                                        <asp:Panel ID="pnlappendix1agri" runat="server" Visible="false">
                                            <div style="float: left">
                                                <label>
                                                    <b>7a. Classification of the lands proposed for acquisition (Agriculture Lands)
:</b></label>

                                            </div>
                                            <asp:Repeater ID="repappendix1agri" runat="server">
                                                <HeaderTemplate>
                                                    <table class="table table-bordered  pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                                        <tr>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                                            </th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                                            </th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Acres
                                                            </th>
                                                        </tr>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <tr>
                                                        <td align="center">
                                                            <label><%# Container.ItemIndex+1 %></label>
                                                        </td>
                                                        <td>
                                                            <label><%# Eval("Agri_ClasificationLand") %> </label>
                                                        </td>
                                                        <td align="center">
                                                            <label><%# Eval("Agri_Total") %> </label>
                                                        </td>
                                                    </tr>

                                                </ItemTemplate>
                                                <FooterTemplate>
                                                    <tr >
                                <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center"></td>
                                <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center">Total:</td>
                                 <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center"><asp:Label ID="lblagritotal" runat="server"></asp:Label></td>
                            </tr>
                                                    </table>
                                                </FooterTemplate>
                                            </asp:Repeater>
                                        </asp:Panel>




                                        <asp:Panel ID="pnlappendix1nonagri" runat="server" Visible="false">
                                            <div style="float: left">
                                                <label>
                                                    <b>7b. Classification of the lands proposed for acquisition (Non-Agriculture Lands)

:</b></label>

                                            </div>
                                            <br />
                                            <asp:Repeater ID="repappendix1nonagri" runat="server">
                                                <HeaderTemplate>
                                                    <table class="table table-bordered pad-2" style="vertical-align: middle; width: 100%; line-height: 15px; font-size: 15px; font-family: Poppins;">
                                                        <tr>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">S.No.
                                                            </th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Land Classification
                                                            </th>
                                                            <th style="background-color: #074a86 !important; color: white; font-weight: bold; text-align: center">Area in Sq. Yards
                                                            </th>
                                                        </tr>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <tr>
                                                        <td align="center">
                                                            <label><%# Container.ItemIndex+1 %></label>
                                                        </td>
                                                        <td>
                                                            <label><%# Eval("Non_Agri_ClasificationLand") %> </label>
                                                        </td>
                                                        <td align="center">
                                                            <label><%# Eval("Non_Agri_Total") %> </label>
                                                        </td>
                                                    </tr>
                                                </ItemTemplate>
                                                <FooterTemplate>
                                                     <tr >
                                <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center"></td>
                                 <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center">Total:</td>
                                 <td style="background-color: #074a86 !important; color: white; font-weight: bold;text-align:center"><asp:Label ID="lblnonagritotal" runat="server"></asp:Label></td>
                            </tr>
                                                    </table>
                                                </FooterTemplate>
                                            </asp:Repeater>
                                        </asp:Panel>

                                       <table class="table table-bordered" style="font-weight: bold; vertical-align: middle; width: 100%; line-height: 20px; font-size: 12px; font-family: Poppins;">
                                            <tr>
                                                <td>8</td>
                                                <td>Annexures attached below (Non-Agriculture)  </td>
                                                <td>
                                                    <b>Annexures attached below</b>
                                                </td>
                                            </tr>
                                            
                                            <tr>
                                                <td>9</td>
                                                <td>Area of the agricultural and irrigated multi-cropped land</td>
                                                <td>
                                                    <b>
                                                        <asp:Label ID="lblAreaAgri" runat="server" Text=""></asp:Label>
                                                    </b>

                                                </td>
                                            </tr>
                                            <tr>
                                                <td>10</td>
                                                <td>Reasons for inclusion of agricultural and irrigated multi-cropped land</td>
                                                <td>
                                                    <b>
                                                        <asp:Label ID="lblReason" runat="server" Text=""></asp:Label>
                                                    </b>

                                                </td>
                                            </tr>
                                            <tr>
                                                <td>11</td>
                                                <td>Details of buildings and other structures, tanks, wells, trees, etc.,: </td>
                                                <td>
                                                    <b>Annexures attached below</b>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td>12</td>
                                                <td>Reasons for the inclusion of religious building, grave yard or tomb etc. for acquisition, if any.</td>
                                                <td>
                                                    <b>
                                                        <asp:Label ID="lblReason2" runat="server"></asp:Label>
                                                    </b>

                                                </td>
                                            </tr>

                                        </table>
                                    </div>
                                </div>
                                <div style="min-height: 40px;"></div>
                                <p style="text-align: right; font-size: 12px; font-family: Poppins;">
                                    <strong style="color: black">Requiring body</strong>
                                </p>
                                <%--new code--%>
                                <div style="min-height: 100px;"></div>
                                <div class="row" style="font-size: 12px; font-family: Poppins;">
                                    <div class="col-sm-6">
                                        <div style="float: left">
                                            <label><b>Requisition No. :</b></label>
                                            <asp:Label ID="lblAProjectId" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div style="float: right;">
                                            <label><b>Project Name :</b></label>
                                            <asp:Label ID="lblAProjectName" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <%-- second page ends --%>

                        <%-- third page starts --%>
                        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                            <div class="container-fluid total-border">
                                <h5 style="text-align: center; font-size: 16px;">Appendix-II</h5>
                                <br />
                                <div class="row" runat="server" style="font-size: 12px; font-family: Poppins; margin: 0px">
                                    <div class="col-md-12" style="margin: 0px; padding: 0px !important;">
                                        <center>
                          <table id="tbl3" style="font-size: 12px; font-family:Poppins;" class="table table-bordered"> <%--style="width:100%; line-height:40px;"--%>
                              <thead> <tr>
                                 <td style="background-color:#074a86 !important;color:whitesmoke" ></td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"  >Name of the Project </td>
                                <td style="background-color:#074a86 !important;color:whitesmoke"> <asp:Label ID="lblNameOfProject" runat="server"></asp:Label></td>
                            </tr></thead>
                            <tbody>
                               
                                <tr>
                                 <td>1</td>
                                <td>Name of the Department or Government or Company,Local Authority,Institution : </td>
                                <td> <asp:Label ID="lblDepartment" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>2</td>
                               <td>Official Designation of the representative of the requiring body authorised to sign the requisition : </td>
                              <td> <asp:Label ID="lblDesignation" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>3</td>
                                <td>Purpose of Acquisition (in detail) : </td>
                                <td> <asp:Label ID="lblPurpose" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td>4</td>
                                <td>Whether the requisition is Filed u/s 2(1) of the
                                     Act by the Government or Department for its own use hold and control : </td>
                               <td> <asp:Label ID="lblReq1" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                 <td>5</td>
                                <td>Whether the requisition is Filed u/s 2(1)(a) to 2(1)(f) of the Act :</td>
                                <td><asp:Label ID="lblReq2" runat="server"></asp:Label></td>
                                </tr>
                               <tr>
                                 <td>6</td>
                                <td>Whether the requisition is Filed u/s 2(2)(a) or (b) of the Act : </td>
                               <td> <asp:Label ID="lblReq3" runat="server"></asp:Label></td>
                            </tr>
                               <tr>
                                 <td>7</td>
                                <td>How many families are affected as described u/s 3(c)(i) to (vi) of the Act :</td>
                                <td>  <asp:Label ID="lblFamilies" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                <td>8</td>
                               <td> Whether the requisition is Filed u/s 40 of the Act :</td>
                              <td> <asp:Label ID="lblReq4" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>9</td>
                                <td>if so, on what ground ?</td>
                             <td>  <asp:Label ID="lblGround" runat="server"></asp:Label></td>
                            </tr>
                             <tr>
                                 <td>10</td>
                                <td>Has the land to be acquired already been taken over form the owners by private negotiation :</td>
                                <td><asp:Label ID="lblLandacquired" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>11</td>
                               <td>If so, on what date and on what terms(please state the terms of negotiation in short and attach the copy of it)</td>
                               <td> <asp:Label ID="lblDate" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>12</td>
                                <td>Date of issue of administrative approval for the project (copy to be attached)</td>
                               <td><asp:Label ID="lblDateofissue" runat="server"></asp:Label> </td>
                            </tr>
                              <tr>
                                 <td>13</td>
                                <td>Reason for delay in filing requisition is filed after 6 weeks from the date of administrative of the project.</td>
                                <td><asp:Label ID="lblDelayReason" runat="server"></asp:Label></td>
                            </tr>
                              <tr>
                                 <td>14</td>
                                <td>By what time possession of the land is required</td>
                                <td><asp:Label ID="lblpossession" runat="server"></asp:Label> </td>
                            </tr>
                             
                        </tbody></table>
                            </center>
                                    </div>
                                </div>
                                <div style="min-height: 20px;"></div>
                                <p style="text-align: right; font-size: 12px; font-family: Poppins;">
                                    <br />
                                    <br />
                                    <strong style="color: black; font-weight: bold">Requiring body</strong>
                                </p>
                                <div style="min-height: 110px;"></div>
                                <%--new code--%>
                                <div class="row">
                                    <div class="col-sm-6">
                                        <div style="float: left; font-size: 12px; font-family: Poppins;">
                                            <label><b>Requisition No. :</b></label>
                                            <asp:Label ID="lblA2ProjectId" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div style="float: right; font-size: 12px; font-family: Poppins;">
                                            <label><b>Project Name :</b></label>
                                            <asp:Label ID="lblA2ProjectName" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <%-- third page ends --%>

                        <%-- fourth page starts --%>
                        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
                            <div class="container-fluid total-border">
                                <div id="divtoprint">
                                    <div class="row" runat="server" style="border: 1px">
                                        <div class="col-md-12">
                                            <div class="mb-2">
                                                <h5 style="text-align: center; font-size: 16px;">Appendix-III</h5>
                                                <br />
                                            </div>
                                        </div>
                                    </div>
                                    <br />
                                    <center><span style="text-align: center; font-weight:bold; font-size: 14px">Certificate to be furnished along with the requisition for acquisition of land by the requiring authorities</span></center>
                                    <div class="row" style="margin-left: 5px; margin-right: 5px;">
                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">


                                            <br />
                                            <br />
                                            <br />
                                            <br />
                                            Name of the Project :
                                  <strong>
                                      <asp:Label ID="lblNameproject" runat="server"></asp:Label>
                                  </strong>
                                            <br />
                                            <br />
                                            Certified that : -
                                   
                                        </p>
                                        <%-- <section style="width: 100%">--%>
                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                            1) The project for which the land is sought to be acquired has been
                                    administratively approved vide Department letter No <strong>&nbsp;<asp:Label ID="lblDeparmentLetter" runat="server"></asp:Label>
                                    </strong>, Dated <strong>
                                        <asp:Label ID="lblDeptDate" runat="server"></asp:Label>


                                    </strong>


                                        </p>
                                        <br />
                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                            2) The estimated cost of the project is of Rs.<strong>
                                                <asp:Label ID="lblEstimateCost" runat="server"></asp:Label>&nbsp;</strong>and necessary budget
                                    was sanctioned and funds are available towards the cost of acquisition. The funds
                                        
                                         
                                    will be deposited as and when required.
                                        

                                        </p>
                                        <br />
                                        <p style="text-align: left; font-size: 12px; font-family: Poppins;">
                                            3)      The Department undertakes to pay the full amount, in case of decree by the Land
                                    Acquisition, Rehabilitation and Resettlement Authority / High Court / Supreme Court
                                        
                                      
                                    as and when asked to do so by the Collector/District Collector.
                                        </p>
                                        <br />
                                        <%-- </section>--%>
                                        <div style="min-height: 40px;">
                                        </div>
                                        <p style="text-align: right; margin-right: 15%; font-size: 12px; font-family: Poppins;">
                                            <strong>Requiring body

                                            </strong>

                                        </p>

                                        <div style="min-height: 100px;">
                                        </div>

                                        <%--new code--%>
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-6">
                                            <div style="float: left; font-size: 12px; font-family: Poppins;">
                                                <label><b>Requisition No. :</b></label>
                                                <asp:Label ID="lblA3ProjectId" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="col-sm-6">
                                            <div style="float: right; font-size: 12px; font-family: Poppins;">
                                                <label><b>Project Name :</b></label>
                                                <asp:Label ID="lblA3ProjectName" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                            </div>
                        </div>
                        <%-- fourth page ends --%>

                        <%-- fifth page starts --%>
                        <div style="background-color: White; font-family: Poppins !important;">
                            <div class="">
                                <div>
                                    <div class="row" runat="server">
                                        <div class="col-md-12">
                                            <div class="mb-2 text-center">
                                                <br />
                                                <h5 style="text-align: center; font-size: 16px; border-bottom: 1px solid #111; display: inline-block;">Agriculture</h5>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- <asp:ListView ID="lstargri" runat="server">
                                            <ItemTemplate>--%>
                                    <div class="container-fluid" style="width: 100% !important; padding: 0px !important;">
                                        <div id="divAG1" runat="server">
                                            <br />



                                            <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered table-stripped gvRow"
                                                AutoGenerateColumns="false" ShowFooter="true" OnRowDataBound="gvAgri1_RowDataBound"
                                                FooterStyle-BackColor="#2c587e" FooterStyle-ForeColor="White">

                                                <Columns>
                                                    <asp:TemplateField>
                                                        <HeaderTemplate>



                                                            <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Survey No</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 20%;" rowspan="2">Name of the Address Interested</th>
                                                                <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 50%;" colspan="4">Boundaries of the area to be accquired</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%" rowspan="2" colspan="1">No.of Trees</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%" rowspan="2" colspan="1">No.of Structures </th>

                                                            </tr>
                                                            <tr style="width: 100%; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold">North</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold">East</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold">West</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold">South</th>
                                                            </tr>

                                                        </HeaderTemplate>
                                                        <ItemTemplate>

                                                            <td style="width: 3%; text-align: center; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                            </td>
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                                            </td>
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                                            </td>
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                                            </td>

                                                            
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 3%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 7%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                            </td>



                                                        </ItemTemplate>

                                                        <FooterTemplate>

                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter">Total:</td>
                                                            <td class="gvFooter">
                                                                <asp:Label ID="lblTotalRSR_SubDivisionExtent" runat="server"></asp:Label>
                                                            </td>
                                                            <td class="gvFooter">
                                                                <asp:Label ID="lblTotalAreaUnderRequisition" runat="server"></asp:Label>
                                                            </td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>

                                                        </FooterTemplate>

                                                    </asp:TemplateField>
                                                </Columns>


                                            </asp:GridView>

                                            <%-- <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered table-stripped gvRow"
                                                AutoGenerateColumns="false" ShowFooter="true" OnRowDataBound="gvAgri1_RowDataBound"
                                                FooterStyle-BackColor="#2c587e" FooterStyle-ForeColor="White"
                                                HeaderStyle-BackColor="#2c587e" HeaderStyle-ForeColor="White"
                                                >

                                                <Columns>
                                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                        <ItemTemplate>
                                                            <span>

                                                                <%# Container.DataItemIndex+1 %>
                                                            </span>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                  
                                                    <asp:TemplateField HeaderText="Survey No">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            Total : 
                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Total Extent<br> in Acres" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                             <asp:Label ID="lblTotalRSR_SubDivisionExtent" runat="server"></asp:Label>
                                                        </FooterTemplate>
                                                    </asp:TemplateField>

                                                     <asp:TemplateField HeaderText="Extent Under Acquisition A.Cs" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                        </ItemTemplate>
                                                         <FooterTemplate>
                                                             <asp:Label ID="lblTotalAreaUnderRequisition" runat="server"></asp:Label>
                                                        </FooterTemplate>

                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="Name of the Address Interested">
                                                        <ItemTemplate>
                                                             <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    

                                                  
                                                   
                                                    <asp:TemplateField HeaderText="East">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="West">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="North">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="South">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                                    <asp:TemplateField HeaderText="No. of Trees" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                            <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>

                                                    <asp:TemplateField HeaderText="No. of Structures" ItemStyle-HorizontalAlign="Right">
                                                        <ItemTemplate>
                                                           <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                        </ItemTemplate>
                                                        <FooterTemplate>

                                                        </FooterTemplate>
                                                    </asp:TemplateField>

                                                    
                                                </Columns>

                                            </asp:GridView>--%>


                                            <br />
                                            <br />
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div style="float: left; font-size: 12px; font-family: Poppins;">
                                                        <label><b>Requisition No. :</b></label>
                                                        <asp:Label ID="lblProjectIDAG1" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div style="float: right; font-size: 12px; font-family: Poppins;">
                                                        <label><b>Project Name :</b></label>
                                                        <asp:Label ID="lblProjecNameAG1" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                            </div>
                                            <br />
                                        </div>
                                        <%--<div id="AG1" runat="server" style="page-break-after: always !important;"></div>--%>
                                        <%--</ItemTemplate>
                                        </asp:ListView>--%>
                                    </div>
                                </div>
                            </div>
                            <%-- fifth page starts --%>
                            <div style="height: 100px;"></div>
                            <%-- sixth page starts --%>
                            <div style="background-color: White; font-family: Poppins !important;">
                                <div class="">
                                    <div id="divnonagri" runat="server">
                                        <div class="col-md-12">
                                            <div class="mb-2 text-center">
                                                <br />
                                                <h5 style="text-align: center; font-size: 16px; border-bottom: 1px solid #111; display: inline-block;">Non Agriculture</h5>
                                            </div>
                                        </div>
                                        <%-- <asp:ListView ID="lstnonagri" runat="server">
                                            <ItemTemplate>--%>
                                        <div id="divNonAG1" runat="server" class="container-fluid">
                                            <asp:GridView ID="gvNonAgri1" runat="server" class="table table-bordered gvRow"
                                                Width="100%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true"
                                                ShowFooter="true" OnRowDataBound="gvNonAgri1_RowDataBound"
                                                FooterStyle-BackColor="#2c587e" FooterStyle-ForeColor="White">
                                                <Columns>
                                                    <asp:TemplateField>
                                                        <HeaderTemplate>
                                                            <%-- HeaderStyle-CssClass="gvHeader"--%>
                                                            <%--<thead>--%>
                                                            <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; font-size: 12px !important; margin-bottom: 1rem !important;">

                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Survey No</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                                                <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 50%;" colspan="4">Boundaries of the area to be acquired</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2" colspan="1">No. of Trees</th>
                                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2" colspan="1">No. of Structures </th>

                                                            </tr>
                                                            <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">
                                                                <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                                                <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                                                <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>
                                                                
                                                                <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>

                                                            </tr>
                                                            <%--</thead>--%>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>

                                                            <td style="width: 3%; text-align: center">
                                                                <asp:Label ID="lblnonagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                            </td>
                                                             <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                                            </td>
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                                            </td>
                                                            <td style="font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                                            </td>

                                                           
                                                            <td style="width: 12%; font-size: 12px; font-family: Poppins;">
                                                                <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 3%; font-size: 12px; text-align: right; font-family: Poppins;">
                                                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                            </td>
                                                            <td style="width: 7%; font-size: 12px; text-align: right; font-family: Poppins;">
                                                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                            </td>



                                                        </ItemTemplate>

                                                        <FooterTemplate>

                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter">Total:</td>
                                                            <td class="gvFooter">
                                                                <asp:Label ID="lblTotalRSR_SubDivisionExtent" runat="server"></asp:Label>
                                                            </td>
                                                            <td class="gvFooter">
                                                                <asp:Label ID="lblTotalAreaUnderRequisition" runat="server"></asp:Label>
                                                            </td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>
                                                            <td class="gvFooter"></td>

                                                        </FooterTemplate>

                                                    </asp:TemplateField>
                                                </Columns>
                                                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                                            </asp:GridView>
                                            <br />
                                            <br />
                                            <div class="row">
                                                <div class="col-md-6">
                                                    <div style="float: left; font-size: 12px; font-family: Poppins;">
                                                        <label><b>Requisition No. :</b></label>
                                                        <asp:Label ID="lblProjectIDNAG1" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                                <div class="col-md-6">
                                                    <div style="float: right; font-size: 12px; font-family: Poppins;">
                                                        <label><b>Project Name :</b></label>
                                                        <asp:Label ID="lblProjecNameNAG1" runat="server"></asp:Label>
                                                    </div>
                                                </div>
                                            </div>
                                            <br />
                                        </div>
                                        <%-- <br />--%>

                                        <%-- <div id="NAG1" runat="server" style="page-break-after: always;"></div>--%>
                                        <%-- </ItemTemplate>
                                        </asp:ListView>--%>
                                    </div>
                                </div>
                            </div>
                            <%-- sixth page ends --%>
                        </div>


                    </div>
                    <%--<div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary">Understood</button>
                    </div>--%>
                </div>
            </div>
        </div>

    </div>
    <%--New code endss--%>




    <%--  <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtDate]').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",

        });
    </script>
    <script type="text/javascript">
        function OnlyNumber(e) {
            var regex = new RegExp("^[0-9]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        function allowAlphaNumericSpace(e) {
            //alert("Working");
            //var k = e.keyCode == 0 ? e.charCode : e.keyCode;
            //var ok = ((k >= 48 && k <= 57) ||
            //    (k >= 65 && k <= 90) ||
            //    k == 32 ||
            //    (k >= 97 && k <= 112) ||
            //    k == 9 ||
            //    k == 46 ||
            //    k == 8
            //    );
            //if (!ok || (e.ctrlKey && e.altKey)) {
            //    e.preventDefault();
            //}
            //var code = ('charCode' in e) ? e.charCode : e.keyCode;
            //if (!(code > 47 && code < 58) && // numeric (0-9)
            //  !(code > 64 && code < 91) && // upper alpha (A-Z)
            //  !(code > 96 && code < 123) && !(code == 32) && (code >= 32 && code <= 32)) { // lower alpha (a-z)
            //    e.preventDefault();
            //}
            ////((code>=32 && code<=32)||)
            var regex = /^[0-9a-zA-Z]+$/;
            //var regex = new RegExp("/^(?=\d)[a-zA-Z0-9-]+$/");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            else {
                //alert("Please Enter at least one Number");
                e.preventDefault();
                return false;
            }
        }
        function OnlyAlphNumaric(e) {
            var regex = new RegExp("/^(?=\d)[a-zA-Z0-9-]+$/");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {

                return true;
            }
            else {
                alert("Please Enter at least one Number");
                e.preventDefault();
                return false;
            }
        }
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        $('.decimal').keypress(function (event) {
            var $this = $(this);
            if ((event.which != 46 || $this.val().indexOf('.') != -1) &&
    ((event.which < 48 || event.which > 57) &&
    (event.which != 0 && event.which != 8))) {
                event.preventDefault();
            }

            var text = $(this).val();
            if ((event.which == 46) && (text.indexOf('.') == -1)) {
                setTimeout(function () {
                    if ($this.val().substring($this.val().indexOf('.')).length > 3) {
                        $this.val($this.val().substring(0, $this.val().indexOf('.') + 3));
                    }
                }, 1);
            }

            if ((text.indexOf('.') != -1) &&
    (text.substring(text.indexOf('.')).length > 2) &&
    (event.which != 0 && event.which != 8) &&
    ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });
        function hidebutton() {

            $("#btnDisplay").prop("disabled", true);
            $("#btnFinal").prop("disabled", true);
        }
        function ShowButton() {
            $("#btnDisplay").prop("disabled", false);
            $("#btnFinal").prop("disabled", false);
        }
        var object = { status: false, ele: null };

        $("#btnDisplay").click(function () {
            debugger;
            var regex = /\d/;
            var status = true;
            if (document.getElementById('ContentPlaceHolder1_txtProjectName').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('ContentPlaceHolder1_txtProjectName').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                status = false
                return false;
            }
            else if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value != "" &&
            /^[a-zA-Z0-9- ]*$/.test(document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value.charAt(0)) == false) {
                alert('Department letter No First Character Should not allow Special Characters');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                return false;
            }
            //if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value != "") {
            //    var str = document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value;
            //    if (!regex.test(str)) {
            //        Message('Error', 'Please Enter Department letter No Contain at Least one Numaric value. like Ex : ABCD09DC ', 'error');
            //        status = false
            //        return false;
            //    }
            //}
            if (document.getElementById('ContentPlaceHolder1_txtDate').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDate').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                status = false
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value != "") {
                var str1 = document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value;
                var validdec = /^\d+\.?\d*$/;
                if (!validdec.test(str1)) {
                    Message('Error', 'Please Enter Estimated cost is Valied Decimal Number. Like Ex: 10.00,1.25', 'error');
                    document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                    status = false
                    return false;
                }
            }
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Save',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    object.status = true;
                    ShowProgress();
                    $("[id*=btnSave]").click();
                }
            })
        });
        //})
        $("#btnFinal").click(function () {

            if (document.getElementById('ContentPlaceHolder1_txtProjectName').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('ContentPlaceHolder1_txtProjectName').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtDate').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDate').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                return false;
            }

            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Submit',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    object.status = true;
                    ShowProgress();
                    $("[id*=btnSubmit]").click();
                }
            })
        })
        function validate() {
            debugger;
            if (document.getElementById('ContentPlaceHolder1_txtProjectName').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('ContentPlaceHolder1_txtProjectName').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').value == "") {
                Message('Error', 'Please Enter Department letter No', 'error');
                document.getElementById('ContentPlaceHolder1_txtDepartmentletterNo').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtDate').value == "") {
                Message('Error', 'Please Select Date ', 'error');
                document.getElementById('ContentPlaceHolder1_txtDate').focus();
                return false;
            }
            if (document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').value == "") {
                Message('Error', 'Please Enter Estimated cost of the Project in Rs.', 'error');
                document.getElementById('ContentPlaceHolder1_txtEstimatedcostofProject').focus();
                return false;
            }

        }
        //function CheckDate(sender, args) {
        //    debugger;
        //    var d = new Date();
        //    var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
        //    //var today = "6-20-2021";
        //    if (new Date(sender._selectedDate) > new Date(d)) {
        //        alert('Future dates not allowed');
        //        sender._selectedDate = new Date(d);
        //        sender._textbox.set_Value(sender._selectedDate.format(sender._format));
        //    }

        //}
        function IsNumberWithOneDecimal() {

        }
    </script>
    <style>
        .tabbed.round ul li.app3,
        .tabbed.round ul li.app3:before,
        .tabbed.round ul li.app3:after {
            background: #ed9841 !important;
        }

        #ContentPlaceHolder1_gvNonAgri1 tbody tr:first-child,
        #ContentPlaceHolder1_gvAgri1 tbody tr:first-child {
            display: none !important;
        }
    </style>
    <%--<script type="text/javascript">
        $('app1a').removeClassName('active');
        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
    </script>--%>
</asp:Content>
