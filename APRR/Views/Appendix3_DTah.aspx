<%@ Page Title="" Language="C#" MasterPageFile="~/Views/AppendixDTah.Master" AutoEventWireup="true" CodeBehind="Appendix3_DTah.aspx.cs" Inherits="APRR.Views.Appendix3_DTah" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 15px;
        }

        .formmainheading {
            background: #2c587e;
            color: #fff;
            padding: 5px;
        }

        .copyright {
            position: relative !important;
            bottom: 0;
        }

        .card-style1 .text1 {
            margin-top: 20px;
        }
    </style>
    <style>
        .ajax__calendar.ajax_calendar_container {
            z-index: 100 !important;
        }

        .ajax__calendar_body {
            height: 200px !important;
        }

        /*.main-content {
            overflow: visible !important;
        }*/

        .ajax__calendar_dayname {
            width: 5px !important;
        }


        .ajax__calendar_container {
            width: 15% !important;
        }
        /*all days*/
        .ajax__calendar {
            width: 130% !important;
        }

        .ajax__calendar_body {
            width: 100% !important;
        }

        .ajax__calendar_container TABLE {
            width: 100% !important;
        }

        .ajax__calendar_days {
            width: 100% !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center; font-size: 23px;">Appendix - III </h5>

                <asp:UpdatePanel ID="up1" runat="server" style="width: 85%; border: 1px solid #000; padding: 20px 30px; margin-top: 30px !important; margin: auto; box-shadow: -1px -1px 9px 2px #383838; margin-bottom: 20px">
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
                                         <asp:TextBox ID="txtProjId" runat="server" Visible="false"></asp:TextBox>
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
                                    <p style="font-size: 16px; color: #000; line-height: 35px">
                                        1) The Project for which the land is sought to be acquired has been 
                                    Administratively approved vide Department letter No:<asp:TextBox ID="txtDepartmentletterNo" runat="server"></asp:TextBox>,Dated
                                    <asp:TextBox ID="txtDate" runat="server"></asp:TextBox>
                                        <ajax:CalendarExtender ID="CalendarExtender1" runat="server" Format="dd/MM/yyyy"
                                            OnClientDateSelectionChanged="CheckDate" TargetControlID="txtDate">
                                        </ajax:CalendarExtender>
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <p style="font-size: 16px; color: #000; line-height: 35px; margin-top: 20px">
                                        2) The estimated cost of the project is of Rs.<asp:TextBox ID="txtEstimatedcostofProject" TextMode="Number" runat="server"></asp:TextBox>
                                        and necessary budget 
                                    was sanctioned and funds are available towards the cost of acquisition. The funds 
                                    will be deposited as and when required.
                                    </p>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-lg-12">
                                    <p style="font-size: 16px; color: #000; line-height: 35px; margin-top: 20px">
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

                            <%--<div class="row">
                            <div class="row">
                            <div class="col-sm-5">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                </div>
                            <div class="col-sm-4">
                            </div>
                                </div>
                            <div class="row">
                            <div class="col-sm-5">
                                <label>Department letter No <span style="color: red">*</span>:</label>
                                </div>
                            <div class="col-sm-4">
                                
                            </div>
                                </div>
                            <div class="row">
                            <div class="col-sm-5">
                                <label>Date <span style="color: red">*</span>:</label>
                                </div>
                            <div class="col-sm-4">
                                
                            </div>
                                </div>
                            <div class="row">
                            <div class="col-sm-5">
                                <label>Estimated cost of the Project in Rs.<span style="color: red">*</span>:</label>
                                </div>
                            <div class="col-sm-4">
                            </div>
                                </div>
                        </div>--%>
                            <div class="row">
                                <div class="float-end">
                                    <asp:Button ID="btnBack" runat="server" class="btn btn-primary" Text="Back" OnClick="btnBack_Click" />

                                    <%--&nbsp; &nbsp; &nbsp; &nbsp;
                                    <asp:Button ID="btnCo" runat="server" class="btn btn-primary" Text="Return to Computer Operator"  />

                                    &nbsp; &nbsp; &nbsp; &nbsp;
                                    <asp:Button ID="btnTah" runat="server" class="btn btn-primary" Text="Forward to Tahsildar"  />--%>

                                    <%--<input id="btnDisplay" type="button" class="btn btn-primary" value="Save" />
                                    <asp:Button runat="server" ID="btnSave" CssClass="btn btn-primary" Text="Save" Style="display: none" OnClick="btnSave_Click" />
                                    <input id="btnFinal" type="button" class="btn btn-primary" value="Submit" />--%>
                                    <%--<asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit" Style="display: none" OnClick="btnSubmit_Click" />--%>
                                </div>
                            </div>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                       <%-- <asp:PostBackTrigger ControlID="btnSave" />
                        <asp:PostBackTrigger ControlID="btnSubmit" />--%>
                        <%-- <asp:PostBackTrigger ControlID="btnSaveDisplay" />
                         <asp:PostBackTrigger ControlID="btnSubmitDisplay" />--%>
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script type="text/javascript">

        var object = { status: false, ele: null };

        $("#btnDisplay").click(function () {
            debugger;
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
                    $("[id*=btnSave]").click();
                }
            })
        });
        //})
        $("#btnFinal").click(function () {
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
        function CheckDate(sender, args) {
            debugger;
            var d = new Date();
            var today = (d.getMonth() + 1) + "-" + d.getDate() + "-" + d.getFullYear();
            //var today = "6-20-2021";
            if (new Date(sender._selectedDate) > new Date(d)) {
                alert('Future dates not allowed');
                sender._selectedDate = new Date(d);
                sender._textbox.set_Value(sender._selectedDate.format(sender._format));
            }

        }
        function IsNumberWithOneDecimal() {

        }
    </script>
    <style>
        .tabbed.round ul li.app3,
        .tabbed.round ul li.app3:before,
        .tabbed.round ul li.app3:after {
            background: #ed9841 !important;
        }
    </style>
    <%--<script type="text/javascript">
        $('app1a').removeClassName('active');
        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
    </script>--%>
</asp:Content>

