<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataEntryAwardDashboard_2.aspx.cs" Inherits="APRR.Views.BrownDataEntryAwardDashboard_2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .outerCon {
            overflow: hidden;
        }

        .disablesubmit {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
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

        #ContentPlaceHolder1_txtremarks {
            height: 355px;
            box-shadow: 0px 0px 10px #918c8c;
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

        #ContentPlaceHolder1_grdBrownData thead tr th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_grdBrownData tbody tr th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_grdBrownData18Act thead tr th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_grdBrownData18Act tbody tr th {
            background: #2c587e !important;
            color: #fff;
        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/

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

        .outerCon textarea {
            background: #cbffe7;
        }

            .outerCon textarea:focus {
                background: #cbffe7 !important;
            }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <asp:UpdatePanel ID="up1" runat="server" class="container">
            <ContentTemplate>
                <asp:Panel ID="pnlgrid" runat="server">
                    <div class="">
                        <div class="row" style="margin: 0px;">
                            <asp:HiddenField ID="hfuserid" runat="server" />
                            <asp:HiddenField ID="hfname" runat="server" />
                            <asp:HiddenField ID="hfdesignation" runat="server" />
                            <asp:HiddenField ID="hfrole" runat="server" />
                            <div class="container">
                                <div class="card-style1" style="padding-top: 10px;">
                                    <h5 class="formmainheading">Brown Data - Completed Awards </h5>
                                    <asp:Button ID="btnNew" runat="server" CssClass="pull-right btn btn-primary" OnClick="btnNew_Click" Text="Add New Award"></asp:Button>
                                </div>
                            </div>
                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                <asp:GridView ID="grdBrownData" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grdBrownData_PreRender" Font-Bold="True" OnRowCommand="grdBrownData_RowCommand">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="60px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                      
                                        <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Award No." HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReg_Award_No" runat="server" Text='<%# Eval("Reg_Award_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                          <asp:TemplateField HeaderText="PN No." HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPN_No" runat="server" Text='<%# Eval("PN_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Declaration No." HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDD_No" runat="server" Text='<%# Eval("DD_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Requisition Taken in accordance with" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReqAccor" runat="server" Text='<%# Eval("Req_Accordance") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                               <asp:Label ID="lblStatus" runat="server"
    Text='<%# Eval("Is_Save_Submit").ToString() == "Y" ? "Submitted" : "Not Submitted" %>'>
</asp:Label>
                                                <asp:HiddenField ID="hdnstatus" runat="server" Value='<%# Eval("Is_Save_Submit") %>' />
                                                 <asp:HiddenField ID="hdngenaward" runat="server" Value='<%# Eval("Gen_Award_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="100px">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("RowID") %>' CssClass="btn btn-primary" CommandName="Submitview" Text="View"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="grdBrownData" />
            </Triggers>
        </asp:UpdatePanel>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            $('.tbldatatable18Act').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,
            });

        });


    </script>
</asp:Content>
