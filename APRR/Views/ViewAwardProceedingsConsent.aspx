<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewAwardProceedingsConsent.aspx.cs" Inherits="APRR.Views.ViewAwardProceedingsConsent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style type="text/css">
          /**/ /* ===== Scrollbar CSS ===== */
        /* Firefox */
        * {
            scrollbar-width: thin;
            scrollbar-color: green;
            scrollbar-color: #d5ac68 #f1db9d;
            /*scrollbar-width: thin;*/
            -ms-overflow-style: none;
        }

            /* Chrome, Edge, and Safari */
            *::-webkit-scrollbar {
                max-width: 100vw;
                overflow-x: scroll;
                position: relative;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }


            *::-webkit-scrollbar-track {
                background: #ffffff;
            }

            *::-webkit-scrollbar-thumb {
                background-color: #808080;
                border-radius: 10px;
                border: 6px solid #ffffff;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }
    </style>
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
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 10px;">
                <div class="row">
                    <div class="clearfix">
                        <div class="col-md-16">
                            <div class="mb-2">
                                <h5 class="alert alert-info p-2 mx-auto" style="background: #245076; font-size: 16px; color: #fff; border-radius: 20px; margin-bottom: 0px">Award Proceedings
                                </h5>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-3" style="padding: 17px 23px">
                                <div class="alert alert-info p-2 mx-auto" style="margin-right: 20px;">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <label>Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Form C ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlfromc" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                             <div class="col-sm-3">
                                    <label>Survey No <span style="color: red;">*</span>:</label>
                                    <asp:DropDownList ID="ddlSurveyNo" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyNo_SelectedIndexChanged" CssClass="form-control">
                                    </asp:DropDownList>
                                </div>
                        </div>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlfromc" />
                    </Triggers>
                </asp:UpdatePanel>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                         <asp:Panel ID="panelAward" runat="server" Visible="false" >
                        <div class="row" style="margin: 0px;">

                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; padding: 10px">


                                <asp:GridView ID="GridView1" ShowHeaderWhenEmpty="true"  runat="server"  Width="100%"
                                    AutoGenerateColumns="false" OnPreRender="GridView1_PreRender" EmptyDataRowStyle-Font-Size="12px"
                                    OnRowCommand="GridView1_RowCommand" Font-Bold="false" EmptyDataRowStyle-Font-Bold="false"
                                    EmptyDataRowStyle-HorizontalAlign="Center" class="table table-bordered tbldatatableaward"
                                    HorizontalAlign="Center">
                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="25px" HeaderStyle-HorizontalAlign="Center"
                                            ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Father Name" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("FatherName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="District" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("DistrictName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Mandal" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("MandalName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Village" ItemStyle-HorizontalAlign="Left">
                                            <ItemTemplate>
                                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("VillageName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-HorizontalAlign="Center" HeaderText="Draft Award No">
                                            <ItemTemplate>
                                                <asp:Label ID="lblID" runat="server" Text='<%# Eval("Draft_Award_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Survey No." ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("Survey_No") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Extent(In Acres.)" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("Extent_in_Acres") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Award Proceedings Document" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkdownload" runat="server" CssClass="btn btn-primary gen" Text="Download" CommandName="DownloadAward"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                    </Columns>

                                </asp:GridView>
                            </div>
                        </div>
                         </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="GridView1" />
                    </Triggers>

                </asp:UpdatePanel>

            </div>
        </div>
    </section>

    <%-- <script src="/APRR/assets/bootstrap/jquery.min.js"></script>--%>
    <script type="text/javascript">
        
        
        $(document).ready(function () {

            $('.tbldatatableaward').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,



            });

        });


    </script>
</asp:Content>




