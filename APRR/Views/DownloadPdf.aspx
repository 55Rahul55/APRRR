<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="DownloadPdf.aspx.cs" Inherits="APRR.Views.DownloadPdf" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
        }

        }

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

        .outer-wrapper {
            overflow-x: auto;
        }

        .backs {
            /*background: #0000001f !important;*/
            overflow: hidden;
            margin-bottom: 5px;
        }

            .backs label {
                font-weight: 400;
                padding: 5px;
                height: 50px;
            }




        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }
        }

        /*.table {
            background: #cfe2ff !important;
        }*/
        table.dataTable tbody td,
        table.dataTable tbody tr {
            background-color: white !important;
            font-weight: bold;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hdnStatus" runat="server" />
    <asp:HiddenField ID="hdnIDK" runat="server" />
    <asp:HiddenField ID="hdnProjectID" runat="server" />




    <section class="contact-box" style="background: #e5e5e5;">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center">Determination of Market Value</h5>

                <div class="row">
                    <div class="col-sm-3">
                        <label style="font-size: 16px">District<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>PN ID<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>

                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label style="font-size: 16px">Survey No<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>

                    </div>

                </div>
                <br />
                <div class="row">
                    <div class="d-flex justify-content-end">
                        <asp:Button runat="server" ID="btnPDF"
                            CssClass="btn btn-primary" OnClick="btnPDF_Click" Text="PDF" />

                    </div>
                </div>


                <div class="mt-2" id="divgrid" runat="server">
                    <div style="width: 100%; overflow: scroll; background: #fff; box-shadow: 0px 0px 3px #a39f9f; border-top: 5px solid #384b8f; padding: 5px;">
                        <asp:GridView ID="grdFinalVal" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                            AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover text-white tbldatatable"
                            HorizontalAlign="Center"  OnDataBound="OnDataBound">
                            <%-- OnPreRender="grdFinalVal_PreRender"--%>
                        <%--    OnRowCreated="grdFinalVal_RowCreated"--%>
                            <Columns>
                                <%--DistrictID	DistName	Land_Parcel	Land_Parcel_SurveyNo	SurveyNo	LandType	ExtentAccres	RegDate	DocNo_Year	DOC_Type	
                                            Sale_Extent_Accres	Sale_Value	Sale_Value_Per_Acre	Status
                                --%>
                                <asp:TemplateField HeaderText="S.No <br> (1)" HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                    </ItemTemplate>

                                </asp:TemplateField>



                                <asp:TemplateField HeaderText="RS&nbsp;No">
                                    <ItemTemplate>

                                        <asp:Label ID="lblRSNo" runat="server" Text='<%# Eval("RSNo") %>' />

                                    </ItemTemplate>

                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Name&nbsp;and&nbsp;Address of the Interested Persons <br> (3)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("Name_Address_IntrstedPersion") %>' />

                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Extent&nbsp;Under&nbsp;LA In Acres <br>  (4)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Bind("Extent_Under_LA_Accress") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Market&nbsp;Value per Acres (DeterMined as Provided Under Section 26) <br>(In Rs) <br> (5)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("Market_Value_Acre") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Total&nbsp;Market Value of the Property (Col 4x5)<br>(In Rs) <br> (6)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("Total_Market_Value") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Factor&nbsp;Value&nbsp;As per 1st Schedule of RFCT Act 2013 Read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept, Dated 20.11.2014<br>(In Rs) <br> (7)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("Factor_Value") %>' />

                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount&nbsp;Allowed for Trees, Houses or any other immovable things (Determined as Provided under Section 29)<br>(In Rs) <br> (8)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Amount_Allowed_Trees") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Amount&nbsp;Allowed for Crops<br>(In Rs) <br> (9)">

                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Amount_Allowed_Crops") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Compensation&nbsp;for the Property (7+8+9)<br>(In Rs) <br> (10)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Compensition_Property") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Solatium&nbsp;U/s&nbsp;30(1) of LA RR Act 2013 (100% on Col.No.10)<br>(In Rs) <br> (11)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Solatium") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="12%&nbsp;Additional&nbsp;Market value on Col.No.6 (From the Date of PN/SIA to the Date of Passing of Award) U/s 30(3) of LA RR Act 2013<br>(In Rs) <br> (12)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Additional_Market_Values_12_Percentage") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Total&nbsp;Compensation<br>(In Rs) <br> 13(10+11+12)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Total_Compensition") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                
                                <%--   SalevalueperAcre--%>
                                
                            </Columns>
                            <FooterStyle />
                        </asp:GridView>
                    </div>
                </div>
                <br />

                <%--<div class="mt-2" id="divgrid2" runat="server">
                    <div style="width: 100%; overflow: scroll; background: #fff; box-shadow: 0px 0px 3px #a39f9f; border-top: 5px solid #384b8f; padding: 5px;">
                        <asp:GridView ID="gvFinal2" runat="server" Width="125%" class="table table-bordered"
                            AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                            AlternatingRowStyle-CssClass="gvAltRow">

                            <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                            <Columns>
                                <asp:TemplateField>
                                    <HeaderTemplate>

                                        <thead>

                                            <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>

                                            </tr>
                                            
                                            <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">1</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">2</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">3</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">4</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">5</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">6</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">7</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">8</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">9</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">10</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">11</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">12</th>
                                                <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">13</th>

                                            </tr>
                                        </thead>
                                    </HeaderTemplate>
                                    <ItemTemplate>

                                        <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                            <%# Container.DataItemIndex+1 %>
                                        </td>

                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSNo")%>'></asp:Label>
                                        </td>
                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("Name_Address_IntrstedPersion")%>'></asp:Label>
                                        </td>
                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("Extent_Under_LA_Accress")%>'></asp:Label>
                                        </td>
                                        <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("Market_Value_Acre")%>'></asp:Label>
                                        </td>
                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("Total_Market_Value")%>'></asp:Label>
                                        </td>
                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("Factor_Value")%>'></asp:Label>
                                        </td>

                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("Amount_Allowed_Trees")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("Amount_Allowed_Crops")%>'></asp:Label>
                                        </td>
                                      
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label1" runat="server" Width="120px" Text='<%#Eval("Compensition_Property")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label2" runat="server" Width="120px" Text='<%#Eval("Solatium")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label3" runat="server" Width="120px" Text='<%#Eval("Additional_Market_Values_12_Percentage")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label4" runat="server" Width="120px" Text='<%#Eval("Total_Compensition")%>'></asp:Label>
                                        </td>



                                    </ItemTemplate>
                                    <ItemTemplate>

                                        <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                            <%# Container.DataItemIndex+1 %>
                                        </td>

                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("RSNo")%>'></asp:Label>
                                        </td>
                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("Name_Address_IntrstedPersion")%>'></asp:Label>
                                        </td>
                                        <td style="width: 10%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("Extent_Under_LA_Accress")%>'></asp:Label>
                                        </td>
                                        <td style="width: 20%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("Market_Value_Acre")%>'></asp:Label>
                                        </td>
                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("Total_Market_Value")%>'></asp:Label>
                                        </td>
                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblEast" runat="server" Width="120px" Text='<%#Eval("Factor_Value")%>'></asp:Label>
                                        </td>

                                        <td style="width: 12%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblNorth" runat="server" Width="120px" Text='<%#Eval("Amount_Allowed_Trees")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="lblSouth" runat="server" Width="120px" Text='<%#Eval("Amount_Allowed_Crops")%>'></asp:Label>
                                        </td>
                                        
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label1" runat="server" Width="120px" Text='<%#Eval("Compensition_Property")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label2" runat="server" Width="120px" Text='<%#Eval("Solatium")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label3" runat="server" Width="120px" Text='<%#Eval("Additional_Market_Values_12_Percentage")%>'></asp:Label>
                                        </td>
                                        <td style="width: 14%; font-size: 20px; font-family: Poppins;">
                                            <asp:Label ID="Label4" runat="server" Width="120px" Text='<%#Eval("Total_Compensition")%>'></asp:Label>
                                        </td>



                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>

                            <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                        </asp:GridView>
                        <br />
                    </div>
                </div>--%>
            </div>

        </div>

    </section>


</asp:Content>
