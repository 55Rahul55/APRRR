<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ProjectReport.aspx.cs" Inherits="APRR.Views.ProjectReport" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>

    <style>
        .alert-info table {
            margin: auto;
        }

        .alert-info label {
            margin-left: 5px;
        }

        .formmainheading {
            display: inline-block !important;
            width: auto !important;
        }

        @media(max-width:420px) {
            #ContentPlaceHolder1_btnAdd {
                margin: 5px 0px !important;
                width: 100% !important;
            }

            .mb-mr {
                margin: 0px !important;
            }

                .mb-mr input {
                    width: 100% !important;
                }
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }


        .dis {
            background: #e9ecef !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
        }

        .auto-style1 {
            text-decoration: underline;
        }

        .form-control:disabled {
            background-color: #e9ecef;
        }

        .form-control {
            height: 37px;
        }

        .gen {
            margin: auto;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        span.select2-selection {
            height: 36px !important;
        }

        #ContentPlaceHolder1_grdProjectStatus thead tr th:nth-child(2) {
            min-width: 85px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>


    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfDatePN" runat="server" />
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="col-md-6">
                    <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Status of the Project</h6>
                    <br />
                </div>
                <div class="">
                    <asp:HiddenField ID="HiddenField1" runat="server" />

                    <%--<div class="row blue-green-bg p-1 m-0">
                <div class="d-md-flex align-items-center justify-content-center newselectors" style="column-gap: 30px;">
                    <div class="d-md-flex align-items-center justify-content-between">
                         <label class="text-white fs-16"><strong>Name of the District </strong><span style="color: red">*</span>:</label>
                                <select id="ddlDistrict" style="width: 100%;" class="personalSelectClass form-control select2">
                                    
                                    <option value="0">--ALL--</option>
                                </select>
                    </div>
                    <div class="d-md-flex align-items-center justify-content-between">
                        <label class="text-white fs-16">Name of the Project <span style="color: red">*</span>:</label>
                        <select id="ddlProject" style="width: 100%;" class="personalSelectClass form-control select2">
                            <option value="0">--ALL--</option>
                        </select>

                    </div>
                </div>
            </div>--%>
                    <div class="row">
                        <div class="col-sm-3">
                            <label>Name of the Project <span style="color: red">* </span>:</label>
                            <%----%>
                            <select id="ddlProject" class="personalSelectClass form-control select2" onchange="ProjectRequisition(this)" style="width: 100%;">
                                <option value="0">Select</option>
                            </select>
                        </div>
                        <div class="col-sm-3">
                            <label>Requisition No.<span style="color: red">* </span>:</label>
                            <%----%>
                            <select id="ddlReq" class="personalSelectClass form-control select2" onchange="GetDetais(this)" style="width: 100%;">
                                <option value="0">Select</option>
                            </select>
                        </div>
                    </div>


                    <br />
                </div>
                <asp:Panel ID="MainPanel" runat="server" Style="display: none">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                <div class="row nomar">
                                    <div class="col-md-3 f1bg">
                                        <label class="formlabel st">Requiring Body Status :</label>
                                    </div>
                                    <div class="col-md-3 f2bg">
                                        <label class="formlabel st">
                                            <asp:Label ID="lblUserStatus" runat="server"></asp:Label></label>
                                    </div>
                                    <div class="col-md-3 f1bg">
                                        <label class="formlabel">Requisition Status :</label>
                                    </div>
                                    <div class="col-md-3 f2bg">
                                        <label class="formlabel st">
                                            <asp:Label ID="lblReqStatus" runat="server"></asp:Label></label>
                                    </div>
                                </div>

                                <div class="row nomar" runat="server" id="divPanel1">
                                    <div class="col-md-3 f1bg">
                                        <label class="formlabel st">Spl.Collector Appointed :</label>
                                    </div>
                                    <div class="col-md-3 f2bg">
                                        <label class="formlabel st">
                                            <asp:Label ID="lblAppointStatus" runat="server"></asp:Label></label>
                                    </div>

                                    <div class="col-md-3 f1bg">
                                        <label id="lblform" runat="server" class="formlabel">User ID :</label>
                                    </div>
                                    <div class="col-md-3 f2bg">
                                        <label class="formlabel st">
                                            <asp:Label ID="lblUserID" runat="server"></asp:Label></label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <br />
                    <asp:Panel ID="pnlallgrid" runat="server" Style="display: none">
                        <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Stakeholder Details</h6>
                        <div class="row">
                            <div class="col-xl-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="table-responsive" id="divTable">
                                            <table id="tabledata" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                                <thead>
                                                    <tr>
                                                        <th>S.No</th>
                                                        <th>Project ID</th>
                                                        <th>Project Name</th>
                                                        <th>Requisition No.</th>
                                                        <th>Officer Name</th>
                                                        <th>Designation</th>
                                                        <th>Phone No.</th>
                                                        <th>Email ID</th>
                                                        <th>User ID</th>
                                                        <th>Appointed by</th>
                                                        <th>Appointed Date</th>
                                                    </tr>
                                                </thead>
                                            </table>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <div class="row">
                            <div class="col-xl-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="table-responsive" id="divTable1">
                                            <table id="tabledata1" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                                <thead>
                                                    <tr>
                                                        <th>S.No</th>
                                                        <th>Project ID</th>
                                                        <th>Project Name</th>
                                                        <th>Requisition No.</th>
                                                        <th>Officer Name</th>
                                                        <th>Designation</th>
                                                        <th>Phone No.</th>
                                                        <th>Email ID</th>
                                                        <th>User ID</th>
                                                        <th>Appointed by</th>
                                                        <th>Appointed Date</th>
                                                    </tr>
                                                </thead>
                                            </table>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />

                        <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                            <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Details of PN</h5>
                        </div>
                        <br />
                        <div class="row">
                            <div class="col-xl-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="table-responsive" id="divTable3">
                                            <table id="tabledata3" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                                <thead>
                                                    <tr>
                                                        <th>S.No</th>
                                                        <th>Project ID</th>
                                                        <th>Project Name</th>
                                                        <th>Requisition No.</th>
                                                        <th>Officer Name</th>
                                                        <th>Designation</th>
                                                        <th>Phone No.</th>
                                                        <th>Email ID</th>
                                                        <th>User ID</th>
                                                        <th>Appointed by</th>
                                                        <th>Appointed Date</th>
                                                    </tr>
                                                </thead>
                                            </table>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <br />
                        <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                            <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Details of DD</h5>
                        </div>
                        <br />
                        <div class="row mb-3">
                            <div class="col-xl-12">
                                <div class="card">
                                    <div class="card-body">
                                        <div class="table-responsive" id="divTable4">
                                            <table id="tabledata4" class="table table-bordered table hover tbldtcls" style="width: 100%">
                                                <thead>
                                                    <tr>
                                                        <th>S.No</th>
                                                        <th>Project ID</th>
                                                        <th>Project Name</th>
                                                        <th>Requisition No.</th>
                                                        <th>Officer Name</th>
                                                        <th>Designation</th>
                                                        <th>Phone No.</th>
                                                        <th>Email ID</th>
                                                        <th>User ID</th>
                                                        <th>Appointed by</th>
                                                        <th>Appointed Date</th>
                                                    </tr>
                                                </thead>
                                            </table>

                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </asp:Panel>
                </asp:Panel>
            </div>
        </div>
    </section>
    <script type="text/javascript">
        $(function () {
            AllProjects();
            $("#divTable").hide();
        });
        function AllProjects() {
            $.ajax({
                type: "POST",
                url: "ProjectwiseshReport.aspx/GetProjects",
                dataType: "json",
                data: {},
                contentType: "application/json;charset=utf-8",
                success: function (res) {
                    $('#ddlProject').empty();
                    $('#ddlProject').append($("<option value='0'>Select</option>"));
                    $.each(res.d, function () {
                        $('#ddlProject').append($("<option></option>").val(this["Value"]).html(this["Text"]));
                    });
                },
                error: function (res) {
                    alert("Fail");
                    return false;
                }
            });
        }

        function ProjectRequisition(obj) {
            if ($(obj).val() !== "0") {
                var ProjectID = $(obj).val();
                var Post_Data = JSON.stringify({ "Pid": ProjectID });
                $.ajax({
                    type: "POST",
                    url: "ProjectReport.aspx/GetRequisitions",
                    dataType: "json",
                    data: Post_Data,
                    contentType: "application/json;charset=utf-8",
                    success: function (res) {
                        $('#ddlReq').empty();
                        $('#ddlReq').append($("<option value='0'>Select</option>"));
                        $.each(res.d, function () {
                            $('#ddlReq').append($("<option></option>").val(this["Value"]).html(this["Text"]));
                        })
                    },
                    error: function (res) {
                        alert("Fail");
                        return false;
                    }
                });
            }
            else {
                if ($('#ddlReq').val() == "0") {
                    $("#ContentPlaceHolder1_MainPanel").css("display", "none");
                }
                // $("#ContentPlaceHolder1_MainPanel").css("display", "none");
                $('#ddlReq').empty();
                $('#ddlReq').append($("<option value='0'>Select</option>"));
            }
        }

        function GetDetais() {
            var Pid = $("#ddlProject").val();
            var ReqNo = $("#ddlReq").val();
            //string Pid,string Reqno
            debugger;
            $.ajax({
                type: "POST",
                url: "ProjectReport.aspx/GetProjectwiseSHTable",
                data: "{'Pid':'" + Pid + "','Reqno':'" + ReqNo + "'}",
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    debugger;
                    var Result = response.d;

                    if (response.d != null) {
                        var UserStatus = Result[0]['UserStatus'];
                        if (UserStatus == "Y") {

                            $("#ContentPlaceHolder1_MainPanel").css("display", "block");
                            var Status = "Submitted";
                            $("#ContentPlaceHolder1_lblUserStatus").text(Status);
                        }
                        else {
                            $("#ContentPlaceHolder1_MainPanel").css("display", "block");
                            var Status = "Not Submitted";
                            $("#ContentPlaceHolder1_lblUserStatus").text(Status);
                        }

                    }

                    var table = $('#tabledata').DataTable({

                        bLengthChange: true,
                        lengthMenu: [[10, 15, 20, 25, -1], [10, 15, 20, 25, "ALL"]],
                        bFilter: true,
                        bSort: true,
                        data: Result[1],
                        bPaginate: true,
                        columns: [
                                   { 'data': 'SNO', 'className': 'text-center' },
                                   { 'data': 'ProjectID', 'className': 'text-left' },
                                   { 'data': 'ProjectName', 'className': 'text-left' },
                                   { 'data': 'RequisitionNo', 'className': 'text-left' },
                                   { 'data': 'OfficerName', 'className': 'text-left' },
                                   { 'data': 'Designation', 'className': 'text-left' },
                                   { 'data': 'PhoneNo', 'className': 'text-left' },
                                   { 'data': 'EmailID', 'className': 'text-left' },
                                   { 'data': 'UserID', 'className': 'text-left' },
                                   { 'data': 'Appointedby', 'className': 'text-left' },
                                   { 'data': 'AppointedDate', 'className': 'text-left' }

                        ],
                    });



                    table.on('order.dt search.dt', function () {
                        let i = 1;

                        table.cells(null, 0, { search: 'applied', order: 'applied' }).every(function (cell) {
                            this.data(i++);
                        });
                    }).draw();
                },
                error: function (response) {
                    var Res = response;
                }
            });
        }
    </script>
</asp:Content>


