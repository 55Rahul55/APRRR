<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ProjectStatus.aspx.cs" Inherits="APRR.Views.ProjectStatus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <%-- 
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    --%>
    <%--<script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>--%>
    <script src="../assets/bootstrap.min.js"></script>
    
     <script>
        $(document).ready(function () {
            $(".select2").select2({
                placeholder: "Select",


            });
        });


    </script>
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
        /*#ContentPlaceHolder1_grdProjectStatus tbody 
        {
            background:#003f6f !important;
            color:white !important;
        }*/
        /*#ContentPlaceHolder1_grdProjectStatus tbody
        {
            background: #2c587e !important;
            color: #fff;
            font-size:12px !important;
            font-weight:100 !important;
        }*/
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
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" AutoPostBack="true" runat="server" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged" CssClass="form-control select2">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisitonNo" AutoPostBack="true" OnSelectedIndexChanged="ddlRequisitonNo_SelectedIndexChanged" runat="server" CssClass="form-control select2">
                                </asp:DropDownList>
                            </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />
                        <asp:PostBackTrigger ControlID="ddlRequisitonNo" />
                    </Triggers>
                </asp:UpdatePanel>


                <asp:Panel ID="MainPanel" runat="server" Visible="false">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                <%-- <h6 class="text-center formmainheading" style="margin: 5px;">......................</h6>--%>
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
                                            <%--Style="font-weight: 600"--%>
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
                    <asp:Panel ID="pnlallgrid" runat="server" Visible="false">
                         <h6 style="background: #245076; color: #fff; padding: 5px 15px; border-radius: 20px; display: inline-block;">Stakeholder Details</h6>
                        <div class="row">
                            <div style="width: 100%; background: #fff; box-shadow: 0px 1px 9px #a39f9f; padding: 10px">
                                <asp:GridView ID="grdProjectStatus" ShowHeaderWhenEmpty="true" EmptyDataRowStyle-HorizontalAlign="Center" EmptyDataText="No Records found" runat="server" Width="100%"
                                    AutoGenerateColumns="false" OnPreRender="grdProjectStatus_PreRender" class="table table-bordered  tbldatatable"
                                    HorizontalAlign="Center" Font-Bold="True">
                                    <%--class="table table-bordered table-hover tbldatatable"--%>
                                    <%--OnPreRender="grdReqStatus_PreRender"--%>

                                    <Columns>
                                        <%--PNID	PNStatus--%>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Project ID" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="left" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblreqno" runat="server" Text='<%# Eval("Project ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Requisition No" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lbl1" runat="server" Text='<%# Eval("Requisition No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--  Project ID	Project Name	Requisition No.	Officer Name	Designation	Phone No.
                        Email ID	User ID	Appointed by	Appointed Date--%>
                                        <asp:TemplateField HeaderText="Officer Name" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("Officer Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("Designation") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Phone No" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("Phone No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Email ID" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("Email ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="User ID" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("User ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="User ID" Visible="false" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("Appointed by") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="User ID" Visible="false" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("Appointed Date") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <br />
                        <div class="row">
                            <div class="grid_bottom" style="width: 100%; background: #fff; box-shadow: 0px 1px 9px #a39f9f; padding: 10px">
                                <asp:GridView ID="grdReqStatus" ShowHeaderWhenEmpty="true" EmptyDataText="No Records found" EmptyDataRowStyle-HorizontalAlign="Center" runat="server" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grdReqStatus_PreRender" Font-Bold="True">
                                    <%--OnPreRender="grdReqStatus_PreRender"--%>
                                    <Columns>
                                        <%--PNID	PNStatus--%>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--  <asp:TemplateField HeaderText="Name" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblreqno" runat="server" Text='<%# Eval("RegistrationID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Designation" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="User ID" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAgentName" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>

                                        <asp:TemplateField HeaderText="Status of PN" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("PNStatus") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <%--  <asp:TemplateField HeaderText="Status of DD" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Right">
                                     <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                            </ItemTemplate>
                                </asp:TemplateField>--%>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <br />
                       
                        <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                            <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Details of PN</h5>
                        </div>
                        <br />
                        <div class="row">
                            <div style="width: 100%; background: #fff; box-shadow: 0px 1px 9px #a39f9f; padding: 10px">
                                <asp:GridView ID="grdPNStatus" ShowHeaderWhenEmpty="true" runat="server" Width="100%" EmptyDataText="No Records found" EmptyDataRowStyle-HorizontalAlign="Center"
                                    AutoGenerateColumns="false" OnPreRender="grdPNStatus_PreRender" class="table table-bordered  tbldatatable"
                                    HorizontalAlign="Center" Font-Bold="True">
                                    <%--OnPreRender="grdPNStatus_PreRender"--%>
                                    <%--PNID	LAOPNReqstatus--%>

                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="PN ID" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPNID" runat="server" Text='<%# Eval("PNID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("LAOPNReqstatus") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--<asp:TemplateField HeaderText="Generated Date" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblGenerated" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Approved Date" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblApproved" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <br />
                        <div class="row" style="margin: 0px; display: block; float: left; width: 100%">
                            <h5 class="formmainheading" style="background: #245076; color: #fff; text-align: center; width: 16%; border-radius: 20px; float: left;">Details of DD</h5>
                        </div>
                        <br />
                        <div class="row mb-3">
                            <div style="width: 100%; background: #fff; box-shadow: 0px 1px 9px #a39f9f; padding: 10px">
                                <asp:GridView ID="grdDDStatus" ShowHeaderWhenEmpty="true" runat="server" Width="100%" EmptyDataText="No Records found" EmptyDataRowStyle-HorizontalAlign="Center"
                                    AutoGenerateColumns="false" OnPreRender="grdDDStatus_PreRender" class="table table-bordered  tbldatatable"
                                    HorizontalAlign="Center" Font-Bold="True">
                                    <%--OnPreRender="grdDDStatus_PreRender"--%>
                                    <%--DDID	DDStatus--%>
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--  <asp:TemplateField HeaderText="PN ID" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPNID" runat="server" Text='<%# Eval("RegistrationID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                        <asp:TemplateField HeaderText="DD ID" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("DDID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblGenerated" runat="server" Text='<%# Eval("DDStatus") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <%--  <asp:TemplateField HeaderText="Generated Date" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblGenerated" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Approved Date" HeaderStyle-Width="160px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblApproved" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </asp:Panel>
                </asp:Panel>

            </div>
        </div>

    </section>
    <%--<script type="text/javascript">
        $(document).ready(function () {

            $('.tbldatatables').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,

            });
        });


    </script>--%>
</asp:Content>

