<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewsesSurveyDataWOMP.aspx.cs" Inherits="APRR.Views.ViewsesSurveyDataWOMP" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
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

        .aspNetDisabled {
            background: #829bb1 !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #829bb1 !important;
        }

        #ContentPlaceHolder1_txtremarks {
            height: 355px;
            box-shadow: 0px 0px 10px #918c8c;
        }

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

        .outerCon textarea {
            background: #cbffe7;
        }

            .outerCon textarea:focus {
                background: #cbffe7 !important;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>

        <br />
        <br />
        <br />
        <br />
     <asp:GridView ID="grdReqReport1" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grdReqReport_PreRender1" Font-Bold="True" OnRowCommand="grdReqReport_RowCommand"
                                     >

                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                          <asp:TemplateField HeaderText="RowID" Visible="false" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowId" runat="server" Text='<%# Eval("ROWID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Sachivalayam" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblSACHIVALAYAM_NAME" runat="server" Text='<%# Eval("SACHIVALAYAM_NAME") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="House Holds ID" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblHOSEHOLD_ID" runat="server" Text='<%# Eval("HOSEHOLD_ID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Name" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblName" runat="server" Text='<%# Eval("Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="DOB" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lbldob" runat="server" Text='<%# Eval("DATE_OF_BIRTH") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Gender" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblGENDER" runat="server" Text='<%# Eval("GENDER")%>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Relation" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRelation" runat="server" Text='<%# Eval("RELATION") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Aadhaar" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAADHAR" runat="server" Text='<%# Eval("AADHAR") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Ration Card">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRation_Card" runat="server" Text='<%# Eval("Ration_Card") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                     <%--   <asp:TemplateField HeaderText="Family Tagging" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("HOSEHOLD_ID") %>' 
                                                    CommandName="FamilyTag" CssClass="btn btn-primary" Text="Tag"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>--%>

                                        <asp:TemplateField HeaderText="PDF PAF Updation" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkpdfpaf" runat="server" CommandArgument='<%# Eval("HOSEHOLD_ID") %>' 
                                                    CommandName="pdfpafupdate" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                </asp:GridView>
    </div>
    </form>
</body>
</html>
