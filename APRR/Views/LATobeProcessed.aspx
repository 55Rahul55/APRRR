<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LATobeProcessed.aspx.cs" Inherits="APRR.Views.LATobeProcessed" %>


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
         #ContentPlaceHolder1_grdlatobeprocessed thead tr:first-child{
             display:none;
         }
         #ContentPlaceHolder1_grdlatobeprocessed tbody tr td:first-child{
             display:none;
         }
        #ContentPlaceHolder1_grdlatobeprocessed tfoot {
            background: #003f6f;
            color: #fff;
        }
        #ContentPlaceHolder1_grdlatobeprocessed tfoot tr td:first-child{
             display:none;
         }
       
    </style>
    
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section>

        <div class="container">
            <br />
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                     <h6 class="text-center formmainheading" style="margin: 5px;">LAO to be Processed LA Data</h6>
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


                                <asp:GridView ID="grdlatobeprocessed" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                                    AutoGenerateColumns="false" OnRowDataBound="grdlatobeprocessed_RowDataBound" OnPreRender="grdlatobeprocessed_PreRender" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" ShowFooter="true" Font-Bold="True">
                                    <Columns>
                                        <asp:TemplateField>
                                                        <HeaderTemplate>
                                                            <tr>
                                                                <th style="display: none"></th>
                                                                <th rowspan="2">S.No</th>
                                                                <th rowspan="2" style="width:110px;">District</th>
                                                                <th rowspan="2" style="width:110px;">Mandal</th>
                                                                <th rowspan="2" style="width:110px;">Village</th>
                                                                <th rowspan="2" style="width:75px;">Requisition ID</th>
                                                                <th rowspan="2" style="width:70px;">LAO User ID</th>
                                                                <th rowspan="2" style="width:110px;">Name of LAO</th>
                                                                <th colspan="5" style="text-align: center">Extent in Acers</th>
                                                                <%--<th rowspan="2">Total_Extent</th>--%>
                                                            </tr>
                                                            <tr>
                                                                <th style="display: none"></th>
                                                                <th style="width:40px;">Pre PN</th>
                                                                <th>PN</th>
                                                                <th>DD</th>
                                                                <th>Award</th>
                                                                <th>Total</th>
                                                            </tr>

                                                        </HeaderTemplate>

                                                        <ItemTemplate>
                                                            <td style="text-align: center">
                                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" ItemStyle-HorizontalAlign="Center" />
                                                            </td>
                                                            <td style="text-align: left">
                                                                 <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                                                            </td>
                                                            <td style="text-align: left">
                                                                <asp:Label ID="lblMandalName" runat="server" Text='<%# Eval("MandalName") %>' />
                                                            </td>
                                                            <td style="text-align: left">
                                                                <asp:Label ID="lblVillageName" runat="server" Text='<%# Eval("VillageName") %>' />
                                                            </td>
                                                            <td style="text-align: left">
                                                                <asp:Label ID="lblReqID" runat="server" Text='<%# Eval("Req_ID") %>' />
                                                            </td>
                                                            <td style="text-align: left">
                                                                 <asp:Label ID="lblLAOUserID" runat="server" Text='<%# Eval("LAO_UserID") %>' />
                                                            </td>
                                                            <td style="text-align: left">
                                                                <asp:Label ID="lblNameOFLAO" runat="server" Text='<%# Eval("NameOFLAO") %>' />
                                                            </td>
                                                            <td style="text-align: right">
                                                                <asp:Label ID="lblPrePN" runat="server" Text='<%# Eval("Pre_PN") %>' />
                                                            </td>
                                                            <td style="text-align: right">
                                                                <asp:Label ID="lblPN" runat="server" Text='<%# Eval("PN") %>' />
                                                            </td>
                                                             <td style="text-align: right">
                                                                 <asp:Label ID="lblDD" runat="server" Text='<%# Eval("DD") %>' />
                                                            </td>
                                                            <td style="text-align: right">
                                                                <asp:Label ID="lblAward" runat="server" Text='<%# Eval("Award") %>' />
                                                            </td>
                                                            <td style="text-align: right">
                                                                <asp:Label ID="lblTotalExtent" runat="server" Text='<%# Eval("Total_Extent") %>' />
                                                            </td>
                                                        </ItemTemplate>
                                                        <FooterTemplate >
                                                            <%--<th rowspan="1" style="display: none"></th--%>
                                                            <th></th>
                                                            <th rowspan="1" class="text-center">TOTAL</th>
                                                            <th></th>
                                                            <th></th>
                                                            <th></th>
                                                            <th></th>
                                                            <th></th>
                                                            
                                                            <th style="text-align: center">
                                                                <asp:Label ID="lblprepn1" Style="text-align: center" runat="server"></asp:Label>
                                                            </th>
                                                            <th style="text-align: center">
                                                                <asp:Label ID="lblpn1" Style="text-align: center" runat="server"></asp:Label>
                                                            </th>

                                                            <th style="text-align: center">
                                                                <asp:Label ID="lbldd1" Style="text-align: center" runat="server"></asp:Label>
                                                            </th>
                                                            <th style="text-align: center">
                                                                <asp:Label ID="lblaward1" runat="server"></asp:Label>
                                                            </th>
                                                            <th style="text-align: center">
                                                                <asp:Label ID="lbltotal" runat="server"></asp:Label>
                                                            </th>
                                                        </FooterTemplate>
                                                    </asp:TemplateField>
                                    </Columns>







                                   <%-- <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="60px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                <asp:TextBox ID="txtGrid" Visible="false" runat="server"></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="District" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                                               
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                                        <asp:TemplateField HeaderText="Mandal" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblMandalName" runat="server" Text='<%# Eval("MandalName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Village" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblVillageName" runat="server" Text='<%# Eval("VillageName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="VillageID" HeaderStyle-Width="200px" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblVillageID" runat="server" Text='<%# Eval("VillageID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Project_ID" HeaderStyle-Width="200px" Visible="false">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectID" runat="server" Text='<%# Eval("PProject_ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="RequisitionID" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblReqID" runat="server" Text='<%# Eval("Req_ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="LAO_UserID" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblLAOUserID" runat="server" Text='<%# Eval("LAO_UserID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="NameofLAO" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblNameOFLAO" runat="server" Text='<%# Eval("NameOFLAO") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                         <asp:TemplateField HeaderText="Pre_PN" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPrePN" runat="server" Text='<%# Eval("Pre_PN") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="PN" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblPN" runat="server" Text='<%# Eval("PN") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="DD" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDD" runat="server" Text='<%# Eval("DD") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Award" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAward" runat="server" Text='<%# Eval("Award") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Total_Extent" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblTotalExtent" runat="server" Text='<%# Eval("Total_Extent") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>



                                    </Columns>--%>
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
