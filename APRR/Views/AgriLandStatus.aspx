<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AgriLandStatus.aspx.cs" Inherits="APRR.Views.AgriLandStatus" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
   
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

        .dis {
            background: #e9ecef !important;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
            overflow-y: auto !important;
            overflow-x: hidden !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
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

        .formlabel {
            width: 42%;
            margin-top: 6px;
            font-size: 16px;
            font-weight: 700;
        }
        .dataTables_filter {
            margin-right: 55px;
        }
         .dataTables_filter label {
             display:flex;
             align-items:center;
        }
         /*#ContentPlaceHolder1_grdagrilandstatus thead tr:first-child{
             display:none;
         }
         #ContentPlaceHolder1_grdagrilandstatus tbody tr td:first-child{
             display:none;
         }*/
        /*#ContentPlaceHolder1_grdagrilandstatus tfoot {
            background: #003f6f;
            color: #fff;
        }*/
        /*#ContentPlaceHolder1_grdagrilandstatus tfoot tr td:first-child{
             display:none;
         }*/
       
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section>

        <div class="container">
            <br />
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                     <h6 class="text-center formmainheading" style="margin: 5px;">Status in Agriculture Land</h6>
                </div>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div class="row" style="margin: 0;">
                            <div class="col-xs-12 col-sm-4 col-md-3">
                            </div>
                            <br />
                            <div class="col-xs-12 col-sm-4 col-md-5 d-flex">
                                <label class="formlabel">Project Name <span style="color: red">*</span> :</label>

                                <asp:DropDownList ID="ddlprojectname" runat="server" CssClass="form-control" Style="font-size: 15px">
                                    <asp:ListItem Value="CRR00002" Text="Polavaram Irrigation Project"></asp:ListItem>  <%--CRR00002--%>
                                </asp:DropDownList>
                            </div>
                            <div class="col-xs-12 col-sm-4 col-md-1">
                                <asp:Button ID="btngetdetails" runat="server" OnClick="btngetdetails_Click" CssClass="btn btn-primary" Text="Get Details" />
                            </div>

                            <div class="col-md-4"></div>
                        </div>
                        <div class="row">
                            <div id="divlatobeprocessed" runat="server" visible="false" style="width: 100%; position: relative; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                
                                <div id="btnImage1" class="" style="position: relative; top: 38px">
                                    <asp:ImageButton ID="btnexcel" ImageUrl="~/assets/images/Excel_icon.png" runat="server" OnClick="btnexcel_Click" ToolTip="Click Here Download Excel" Width="45px" Height="45px" Style="position: absolute; bottom: 0; right: 0; z-index: 3;" />
                                </div>


                                <asp:GridView ID="grdagrilandstatus" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                                    AutoGenerateColumns="false" OnPreRender="grdagrilandstatus_PreRender" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" Font-Bold="True">
                                  
                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="60px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                <asp:TextBox ID="txtGrid" Visible="false" runat="server"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="LAO/Spl. Collector" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                                               
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Village" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblVillageName" runat="server" Text='<%# Eval("VillageName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                       

                                        <asp:TemplateField HeaderText="Total Extent in PN" HeaderStyle-Width="200px" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectID" runat="server" Text='<%# Eval("PProject_ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="No of Land Parcels" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReqID" runat="server" Text='<%# Eval("Req_ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="No of Land Parcels-Structures are Enumarated" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAOUserID" runat="server" Text='<%# Eval("LAO_UserID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="No of Surveyor/Designation" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblNameOFLAO" runat="server" Text='<%# Eval("NameOFLAO") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                        <br />
                         <br />
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btngetdetails" />
                        <asp:PostBackTrigger ControlID="btnexcel" />
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>
    </section>

</asp:Content>
