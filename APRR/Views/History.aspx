<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" EnableEventValidation="false" AutoEventWireup="true" CodeBehind="History.aspx.cs" Inherits="APRR.Views.History" %>




<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        .outerCon {
            overflow: hidden;
        }

            .outerCon iframe {
                width: inherit;
                height: inherit;
                overflow-x: hidden;
                overflow-y: scroll;
            }

                .outerCon iframe::-webkit-scrollbar {
                    display: none;
                }

        .icon {
            display: none;
        }
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/
        #ContentPlaceHolder1_txtremarks {
            height: 327px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom: 10px;
        }
        /*body {
            height: 100vh;
        }*/
        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
            margin-bottom: 0px !important;
        }

        #ContentPlaceHolder1_grd1 thead th {
            padding: 15px !important;
        }

        .hl {
            color: #fff !important;
            font-weight: bold !important;
            background: #ff7600;
            border-color: #ff7600;
            background-color: #ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
        }

        #ContentPlaceHolder1_grdstatus tbody tr:first-child,
        #ContentPlaceHolder1_grdstatus tbody tr:first-child:hover th {
            background: #2c587e !important;
            color: #fff;
        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/
        tbody tr:nth-child(even) {
            background: #f1f1f1 !important;
        }

        #ContentPlaceHolder1_ddlforwardto {
            float: left;
            width: 70%;
        }

        .btn-primary {
            background: #245076 !important;
            border-color: #245076 !important;
        }

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        @media(max-width:420px) {
            .registrationform {
                margin-bottom: 45px !important;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfSignEnable" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">

                <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                    <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">History Report</h5>
                </div>
                <br />
                <div class="row" style="margin-top: 0px">

                    <div class="col-sm-4">
                        <label>From Date<span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>

                    </div>
                    <div class="col-sm-4">
                        <label>To Date <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txttoDate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>

                    </div>

                    <div class="col-sm-4">
                        <%-- <div class="d-flex justify-content-end">--%>
                        <label>&nbsp;&nbsp;&nbsp;&nbsp;</label><br />
                        <asp:Button ID="btnGetDetails" runat="server" class="btn btn-primary" OnClientClick="return validatedata();" OnClick="btnGetDetails_Click" Text="Get Details" Style="margin: 0px;" />&nbsp;
                                    
                       <%-- </div>--%>
                    </div>
                </div>
                <div class="col-md-12">

                    <div id="btnImage1" class="" style="position: relative;">
                        <asp:ImageButton ID="btnexport" Visible="false" ImageUrl="../Images/ExcelICon2.png" runat="server" OnClick="btnexport_Click" Width="45px" Height="45px" Style="position: absolute; top: 60px; right: 17%; z-index: 2" />
                    </div>
                </div>
                <br />

            </div>
        </div>



        <asp:UpdatePanel ID="up1" runat="server" class="container">
            <ContentTemplate>



                <div class="">
                    <%--  <div class="row" style="margin: 0px;">--%>

                    <div runat="server" id="divGrid" class="grid_bottom" style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">


                        <asp:GridView ID="gridDetails" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                            AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                            HorizontalAlign="Center" OnPreRender="gridDetails_PreRender" Font-Bold="True" OnRowCommand="gridDetails_RowCommand">
                            <Columns>
                                <asp:TemplateField HeaderText="SNo" HeaderStyle-Width="250px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" ItemStyle-HorizontalAlign="Center" />
                                    </ItemTemplate>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Change Request ID" HeaderStyle-Width="250px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblreqID" runat="server" Text='<%# Eval("Change_Request_No") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Department" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lbldepartment" runat="server" Text='<%# Eval("Department") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Subject" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblservice" runat="server" Text='<%# Eval("Service") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Change Description" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lbldescription" runat="server" Text='<%# Eval("Change_Description") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Change Request By" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblreqBY" runat="server" Text='<%# Eval("Implemented_By") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Change Implementation" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblimplementation" runat="server" Text='<%# Eval("Change_Implementation") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Request Date" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblreqDate" runat="server" Text='<%# Eval("Request_Date") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Implemented Date" HeaderStyle-Width="220px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                    <ItemTemplate>
                                        <asp:Label ID="lblimplementeDate" runat="server" Text='<%# Eval("Implemented_Date") %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Documents" ItemStyle-HorizontalAlign="center">
                                    <ItemStyle Width="15%" />
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnk1" runat="server" Text="View" CommandName="btnview"
                                            CommandArgument='<%# Eval("Documents") %>' class="max-100" title="Click to View Full Image">
                                        </asp:LinkButton>
                                    </ItemTemplate>
                                </asp:TemplateField>



                            </Columns>
                        </asp:GridView>
                    </div>
                    <%--</div>--%>
                </div>



            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="gridDetails" />

            </Triggers>
        </asp:UpdatePanel>

    </section>


    <script>
        $(document).ready(function () {

            DatePicker();

        });
        function DatePicker() {
            var date = new Date();
            var currentdate = date.getDate();
            $("#ContentPlaceHolder1_txtFromDate").datepicker({
                showOtherMonths: true,
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy',
                /* minDate: 0*/
                //maxDate: 0
                yearRange: '1900:+0'
            });
            $("#ContentPlaceHolder1_txttoDate").datepicker({
                showOtherMonths: true,
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd/mm/yy',
                //minDate: 0
                maxDate: 0,
                yearRange: '1900:+0'
            });
        }
    </script>
    <script type="text/javascript">
        function validatedata() {
            debugger;
            if (document.getElementById('<%= txtFromDate.ClientID %>').value == "") {

                Message('Error', 'Please Select  From Date ', 'error');

                return false;
            }
            if (document.getElementById('<%= txttoDate.ClientID %>').value == "") {

                Message('Error', 'Please Select  To Date', 'error');

                return false;
            }
            return true;
        }
       
    </script>
     <script type="text/javascript">
         $("#ContentPlaceHolder1_txttoDate").change(function () {
             debugger;
             var today = new Date();
             var dd = String(today.getDate()).padStart(2, '0');
             var mm = String(today.getMonth() + 1).padStart(2, '0');
             var yyyy = today.getFullYear();


             var startdate = document.getElementById('<%= txtFromDate.ClientID %>').value;
             var enddate = document.getElementById('<%= txttoDate.ClientID %>').value;
             if (Date.parse(startdate) >= Date.parse(enddate)) {
                 Message('Error', 'Please Enter Vaild Date', 'error');
                 today = dd + '/' + mm + '/' + yyyy;
                 <%-- document.getElementById('<%= txttoDate.ClientID %>').value = today);--%>
                 <%--document.getElementById('<%= txttoDate.ClientID %>').value('today');--%>
                //document.getElementById('ContentPlaceHolder1_txttoDate').value('today');
                 $("#ContentPlaceHolder1_txttoDate").val(today);
                 enddate = today;
                return false;
            }
             return true;
});

    </script>

</asp:Content>
