<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ChangeRequest.aspx.cs" Inherits="APRR.Views.ChangeRequest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style type="text/css">
        .table tr td:first-child,
        .table tr td:nth-child(3) {
            background: #b3b3b3;
        }

        .table tr td label {
            font-size: 15px;
            color: black;
            font-weight: 600 !important;
            line-height: 15px !important;
        }

        label {
            font-size: 15px;
            color: black;
            font-weight: 500 !important;
            line-height: 15px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager runat="server" ID="sm1"></asp:ScriptManager>
    <asp:HiddenField ID="hfUserid" runat="server" />
    <section class="services-two" id="services">
        <div class="services-two__bg" style="background-image: url(../assets/images/shapes/services-two-shape-1.png);"></div>
        <div class="container">
            <div class="card" style="margin-top: 36px">
                <div class="row" style="margin: 6px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 18%; border-radius: 20px; float: left;">Change Request History</h5>
                    <br />
                    <div class="row" style="margin-top: 5px;">
                        <div class="col-sm-4">
                            <label>Department <span style="color: red;">*</span>:</label>
                            <asp:DropDownList ID="ddlDepartment" runat="server" AutoPostBack="true" CssClass="form-control">
                                <asp:ListItem Value="0">AP R&R</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-sm-4">
                            <label>Screen Name / Subject <span style="color: red;">*</span>:</label>
                            <asp:TextBox ID="txtScreenName" type="multiline" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Description <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Source <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtSource" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Requested Date  <span style="color: red; font-weight: bold">*</span>:</label>
                            <asp:TextBox ID="txtReqDate" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Implemented Date : </label>
                            <asp:TextBox ID="txtImpDate" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Changes Implemented : </label>
                            <asp:TextBox ID="txtChangesImp" runat="server" TextMode="SingleLine" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <div class="col-sm-4">
                            <label>Implemented By  : </label>
                            <asp:TextBox ID="txtImpBy" runat="server" CssClass="form-control dtpfrom" Autocomplete="off"></asp:TextBox>
                        </div>
                        <%-- new--%>
                        <div class="col-sm-4">
                            <label>Upload Related Document :<span style="color: red;">* </span></label>
                            <asp:FileUpload ID="fileupload" CssClass="form-control" runat="server" />
                        </div>
                    </div>
                    <br />
                    <div class="row">
                        <div class="col-sm-12" style="text-align: right">
                            <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Style="margin-right: 5px" OnClick="btnsubmit_Click" OnClientClick="return validation();" Text="Submit" />
                            <asp:Button ID="btnClear" runat="server" CssClass="btn btn-primary"  Text="Clear" />
                        </div>
                    </div>
                </div>
            </div>
            <br />
            <br />
            <br />
        </div>
    </section>
    <script>
        $(document).ready(function () {
            DatePicker();
        });
        $("#ContentPlaceHolder1_btnClear").click(function () {
            
            //window.location.href = "ChangeRequest.aspx";
            $("#ContentPlaceHolder1_txtScreenName").val("");
            $("#ContentPlaceHolder1_txtDescription").val("");
            $("#ContentPlaceHolder1_txtSource").val("");
            $("#ContentPlaceHolder1_txtReqDate").val("");
            $("#ContentPlaceHolder1_txtImpDate").val("");
            $("#ContentPlaceHolder1_txtChangesImp").val("");
            $("#ContentPlaceHolder1_txtImpBy").val("");
            
            $("#ContentPlaceHolder1_fileupload").val("");
        });
            //Swalcode
            //Swal.fire({
            //    title: 'Are you sure?',
            //    text: 'Do you want to clear Details ?',
            //    icon: 'warning',
            //    showCancelButton: true,
            //    confirmButtonColor: '#3085d6',
            //    cancelButtonColor: '#d33',
            //    confirmButtonText: 'Yes'

            //}).then((result) => {
            //    if (result.isConfirmed == true) {
            //        {
            //            window.location.href = "ChangeRequest.aspx";
            //        }
            //    }
            //    return false;
            //});
            //return false;
            //Swalcode
        //});
        function DatePicker() {
            var date = new Date();
            var currentdate = date.getDate();
            $("#ContentPlaceHolder1_txtReqDate").datepicker({
                showOtherMonths: true,
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy',
                yearRange: '1900:+0'
            });
            $("#ContentPlaceHolder1_txtImpDate").datepicker({
                showOtherMonths: true,
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy',
                maxDate: 0,
                yearRange: '1900:+0'
            });
        }
    </script>
    <script>
        function validation() {
            var Dept = $("#ContentPlaceHolder1_ddlDepartment").val();
            if (Dept == "" || Dept == null || Dept == undefined) {
                Message('Error', 'Please Select Department', 'error');
                $("#ContentPlaceHolder1_ddlDepartment").val("");
                return false;
            }
            var Screenname = $("#ContentPlaceHolder1_txtScreenName").val();
            if (Screenname == "" || Screenname == null || Screenname == undefined) {
                Message('Error', 'Please Enter Screen Name / Subject', 'error');
                $("#ContentPlaceHolder1_txtScreenName").val("");

                return false;
            }
            var Changedesc = $("#ContentPlaceHolder1_txtDescription").val();
            if (Changedesc == "" || Changedesc == null || Changedesc == undefined) {
                Message('Error', 'Please Enter Description', 'error');
                $("#ContentPlaceHolder1_txtDescription").val("");
                return false;
            }
            var Source = $("#ContentPlaceHolder1_txtSource").val();
            if (Source == "" || Source == null || Source == undefined) {
                Message('Error', 'Please Enter Source', 'error');
                $("#ContentPlaceHolder1_txtSource").val("");
                return false;
            }
            var fromdate = $("#ContentPlaceHolder1_txtReqDate").val();
            if (fromdate == "" || fromdate == null || fromdate == undefined) {
                Message('Error', 'Please Select Requested Date', 'error');
                $("#ContentPlaceHolder1_txtReqDate").val("");
                return false;
            }
            //var todate = $("#ContentPlaceHolder1_txtImpDate").val();
            //if (todate == "" || todate == null || todate == undefined) {
            //    Message('Error', 'Please Enter  Implemented Date', 'error');
            //    $("#ContentPlaceHolder1_txtImpDate").val("");

            //    return false;
            //}
            //var Changesimp = $("#ContentPlaceHolder1_txtChangesImp").val();
            //if (Changesimp == "" || Changesimp == null || Changesimp == undefined) {
            //    Message('Error', 'Please Enter Changes Implemented', 'error');
            //    $("#ContentPlaceHolder1_txtChangesImp").val("");

            //    return false;
            //}
            //var implementedby = $("#ContentPlaceHolder1_txtImpBy").val();
            //if (implementedby == "" || implementedby == null || implementedby == undefined) {
            //    Message('Error', 'Please Enter Implemented By', 'error');
            //    $("#ContentPlaceHolder1_txtImpBy").val("");

            //    return false;
            //}
            var filevalue = document.getElementById('<%= fileupload.ClientID %>');
            if (filevalue == "" || filevalue == null || filevalue == undefined || filevalue.files.length == 0) {

                Message('Error', 'Please Upload the Upload Related Document', 'error');
                $("#ContentPlaceHolder1_fileupload").val("");

                return false;
            }
            else if (filevalue != null && filevalue.files != null && filevalue.files.length > 0 && typeof (filevalue.files) != undefined) {

                if (filevalue.files[0].type != "application/pdf" && filevalue.files[0].type != "image/jpeg" && filevalue.files[0].type != "image/jpg") {

                    Message('Error', 'Please Upload the Upload Related Document (.pdf .jpeg .jpg files only)', 'error');
                    $("#ContentPlaceHolder1_fileupload").val("");
                    return false;
                }

            }
        }
    </script>

</asp:Content>
