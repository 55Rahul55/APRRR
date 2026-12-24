<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true"
    CodeBehind="DBTest.aspx.cs" Inherits="APRR.Views.DBTest" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .formlabel {
            color: #fff !important;
        }

        .bg-1 {
            background-color: #384b8f;
        }

        .mainbodysec {
            padding-bottom: 55px;
        }

        .d-grid {
            display: grid;
            /*grid-template-columns: 160px 300px 160px 300px;*/
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
        }
    </style>

    <style>
        .stretch-card {
            display: -webkit-box;
            display: -ms-flexbox;
            display: flex;
            -webkit-box-align: stretch;
            -ms-flex-align: stretch;
            align-items: stretch;
            -webkit-box-pack: stretch;
            -ms-flex-pack: stretch;
            justify-content: stretch;
        }

            .stretch-card > .card {
                width: 100%;
                min-width: 100%;
            }


        .grid-margin {
            margin-bottom: 1rem;
        }

        .card.card-img-holder {
            position: relative;
        }

        .stretch-card > .card {
            width: 100%;
            min-width: 100%;
        }

        .card {
            border: 0;
            background: #fff;
        }

        .bg-gradient-primary {
            background: -webkit-gradient(linear, left top, right top, from(#da8cff), to(#9a55ff)) !important;
            background: linear-gradient(to right, #da8cff, #9a55ff) !important;
        }

        .text-white {
            color: #ffffff !important;
        }

        .card {
            position: relative;
            display: -webkit-box;
            display: -ms-flexbox;
            display: flex;
            -webkit-box-orient: vertical;
            -webkit-box-direction: normal;
            -ms-flex-direction: column;
            flex-direction: column;
            min-width: 0;
            word-wrap: break-word;
            background-color: #fff;
            background-clip: border-box;
            /*border: 1px solid rgba(0, 0, 0, 0.125);*/
            border-radius: 0.3125rem;
            padding: 0px !important;
        }

            .card .card-body {
                padding: 0.8rem 0.8rem;
            }

        .card-body {
            -webkit-box-flex: 1;
            -ms-flex: 1 1 auto;
            flex: 1 1 auto;
            min-height: 1px;
            padding: 1.25rem;
        }

        .card.card-img-holder .card-img-absolute {
            position: absolute;
            top: 0;
            right: 0;
            height: 100%;
        }

        .font-weight-normal {
            font-family: "ubuntu-regular", sans-serif;
        }

        .font-weight-normal {
            font-weight: 400 !important;
        }

        .mb-3 {
            margin-bottom: 1rem !important;
        }

        .float-right {
            float: right !important;
        }

        .gvdigital1 {
            font-family: 'DSDIGI' !important;
            margin-top: 0px;
            letter-spacing: 2px;
            font-weight: 600;
            font-size: 30px;
            vertical-align: middle;
        }

        .card-text:last-child {
            margin-bottom: 0;
        }

        .bg-gradient-danger {
            background: -webkit-gradient(linear, left top, right top, from(#ffbf96), to(#fe7096)) !important;
            background: linear-gradient(to right, #ffbf96, #fe7096) !important;
        }

        .bg-gradient-info {
            background: -webkit-gradient(linear, left top, right top, from(#90caf9), color-stop(99%, #047edf)) !important;
            background: linear-gradient(to right, #90caf9, #047edf 99%) !important;
        }

        .bg-gradient-success {
            background: -webkit-gradient(linear, left top, right top, from(#84d9d2), to(#07cdae)) !important;
            background: linear-gradient(to right, #84d9d2, #07cdae) !important;
        }

        @font-face {
            font-family: 'DSDIGI';
            src: url('../assets/fonts/DSDIGI.eot');
            src: local('DSDIGI'), url('../assets/fonts/DSDIGI.woff') format('woff'), url('../assets/fonts/DSDIGI.ttf') format('truetype');
        }
        /* use this class to attach this font to any element i.e. <p class="fontsforweb_fontid_1091">Text with this font applied</p> */
        .fontsforweb_fontid_1091 {
            font-family: 'DSDIGI' !important;
        }


        .digital {
            font-family: 'DSDIGI' !important;
            margin-top: 0px;
            letter-spacing: 2px;
            font-weight: 600;
            font-size: 30px;
            vertical-align: middle;
            color: #E84600;
        }

        .grid-margin1 {
            margin-bottom: 10px;
        }

        .fs-12 {
            font-size: 20px !important;
        }

        .fs-10 {
            font-size: 11px !important;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid">
        <%-- dashboard 4 boxes starts --%>
        <div class="row pt-5">
            <div class="col-md-9">
                <div class="row">
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-primary card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-users mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblNoofProjects"></asp:Label>
                                </h2>
                                <h6 class="card-text">No of Projects Requested</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-danger card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3">
                                    <img src="../assets/images/stamp.png" style="width: 32px; position: absolute; right: 7px;" />
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblApproved"></asp:Label>
                                </h2>
                                <h6 class="card-text">Approved</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-info card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-file-text mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblPending"></asp:Label>
                                </h2>
                                <h6 class="card-text">Pending</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 stretch-card grid-margin">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-3"><i class="fa fa-check mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-5 gvdigital1">
                                    <asp:Label runat="server" ID="lblReqSubmitted"></asp:Label>
                                </h2>
                                <h6 class="card-text">Requisitions Submitted</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="row">
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0">
                                    <img src="../assets/images/stamp.png" style="width: 25px; position: absolute; right: 7px;" />
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12">0</h2>
                                <h6 class="card-text fs-10">Approved</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-bell mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12">0</h2>
                                <h6 class="card-text fs-10">PN</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-book mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12">0</h2>
                                <h6 class="card-text fs-10">DD</h6>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6 stretch-card grid-margin1">
                        <div class="card bg-gradient-success card-img-holder text-white">
                            <div class="card-body">
                                <img src="../assets/images/circle.svg" class="card-img-absolute" alt="circle-image" />
                                <h4 class="font-weight-normal mb-0"><i class="fa fa-inr mdi-24px float-right"></i>
                                </h4>
                                <h2 class="mb-1 gvdigital1 fs-12">0</h2>
                                <h6 class="card-text fs-10">Award</h6>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%-- dashboard 4 boxes ends --%>
        <%-- table starts --%>
        <div class="">
            <div class="row bg-1 p-1 m-0">
                <div class="d-grid">
                    <div class="d-flex align-items-center">
                        <div class="form-group">
                            <label class="formlabel">Name of the District <span style="color: red">*</span>:</label>
                        </div>
                    </div>
                    <div class="">
                        <div class="form-group">
                            <div>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" Style="font-size: 15px; margin-bottom: 0px;" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="d-flex align-items-center">
                        <div class="form-group">
                            <label class="formlabel">Name of the Project <span style="color: red">*</span>:</label>
                        </div>
                    </div>
                    <div class="">
                        <div class="form-group">
                            <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" Style="font-size: 15px; margin-bottom: 0px;">
                            </asp:DropDownList>


                        </div>
                    </div>
                </div>
            </div>
            <div class="container-fluid">
                <div class="row">
                    <%--<asp:HiddenField ID="hfuserid" runat="server"/>
             <asp:HiddenField ID="hfcreatedby" runat="server"/>
            <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>--%>
                    <%-- SNo	RegistrationID	Project_Name	Agent_Dept_Name	DepartmentName	CategoryName	EstimatedCostOfProject	Date	Status	Area_Agri_Land	Area_NonAgri_Land--%>
                    <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; padding: 10px">
                        <div class="table-responsive">
                            <asp:GridView ID="grdReqReport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                HorizontalAlign="Center" OnPreRender="grdReqReport_PreRender" Font-Bold="True" OnRowCommand="grdReqReport_RowCommand"
                                 OnRowDataBound="grdReqReport_RowDataBound">

                                <Columns>

                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAgentName" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Total Agriculture Land Area Required (In Acrs)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblagriland" runat="server" Text='<%# Eval("Area_Agri_Land")%>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Total Non-Agriculture Land Area Required (In Sq. Yrds)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                        <ItemTemplate>
                                            <asp:Label ID="lblnonagriland" runat="server" Text='<%# Eval("Area_NonAgri_Land") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Submitted Date" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center" Visible="false">
                                        <ItemTemplate>
                                            <%-- <asp:HyperLink ID="hyperdownload" runat="server" style="font-size:15px;" NavigateUrl='<%# Eval("EstimatedCostOfProject") %>' Text="Download">Download</asp:HyperLink>--%>
                                            <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Status">
                                        <ItemTemplate>
                                            <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status") %>' />

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("RegistrationID") %>'  CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>--%>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <%-- table ends --%>
    </div>
</asp:Content>
