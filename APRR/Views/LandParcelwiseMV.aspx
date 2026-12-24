<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LandParcelwiseMV.aspx.cs" Inherits="APRR.Views.LandParcelwiseMV" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        @media(max-width:420px){
            .d-flex{
                display:block !important;
            }
            .gradient-subheading{
                display:block !important;
            }
        }
        .form-control {
            margin-bottom: 20px;
        }
        .formmainheading{
            font-size:16px !important;
        }
        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
            padding-top:10px;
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

        table.dataTable tbody td,
        table.dataTable tbody tr {
            font-weight: bold;
            border-color: #fff !important;
        }
    </style>

     <style type="text/css">
    .modal
    {
        position: fixed;
        top: 0;
        left: 0;
        background-color: black;
        z-index: 99;
        opacity: 0.8;
        filter: alpha(opacity=80);
        -moz-opacity: 0.8;
        min-height: 100%;
        width: 100%;
    }
    .loading
    {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #67CFF5;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: White;
        z-index: 999;
    }
</style>


    <script type="text/javascript">
    function ShowProgress() {
        setTimeout(function () {
            debugger;
            var modal = $('<div />');
            modal.addClass("modal");
            $('body').append(modal);
            var loading = $(".loading");
            loading.show();
            var top = Math.max($(window).height() / 2 - loading[0].offsetHeight / 2, 0);
            var left = Math.max($(window).width() / 2 - loading[0].offsetWidth / 2, 0);
            loading.css({ top: top, left: left });
        }, 200);
    }
    
    $(document).ready(function () {

        
        //$("#ContentPlaceHolder1_btnSubmit").bind("click", function () {
        //    debugger;
        //    ShowProgress();
        //})
    });
</script>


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


    <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>

    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading" style="text-align: center">Determination of Market Value - 
                    <asp:Label ID="lblLandParcel" runat="server"></asp:Label> &nbsp;
                     (<asp:Label ID="lblAGNonAG" runat="server"></asp:Label> Land)</h5>
                
                <asp:Label ID="lblAppID" runat="server"></asp:Label>
                

                <div class="row">
                    <%--<div class="col-sm-3">
                        <label style="font-size: 16px">District<span style="color: red"> * </span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>--%>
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
                    <%-- <div class="col-sm-4">
                        <label style="font-size: 16px">Mandal <span style="color: red">* </span>:</label>
                        <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-4">
                        <label style="font-size: 16px">Village <span style="color: red">* </span>:</label>
                        <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>--%>
                    <div class="col-sm-3">
                        <label style="font-size: 16px">Survey No<span style="color: red"> * </span>:</label>
                        <%--<asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>--%>

                       <asp:TextBox ID="txtSurveyNo" ReadOnly="true" CssClass="form-control"  runat="server"></asp:TextBox>

                    </div>
                    <div class="col-sm-3">
                        <label style="font-size: 16px">Extent (in Acres)<span style="color: red"> * </span>:</label>

                        <asp:TextBox ID="txtExtent" CssClass="form-control" ReadOnly="true" MaxLength="15" runat="server"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label style="font-size: 16px">Date of Last Publication of PN<span style="color: red"> * </span>:</label>

                        <asp:TextBox ID="txtPublicationDate" ReadOnly="true" CssClass="form-control" MaxLength="15" runat="server"></asp:TextBox>
                    </div>


                </div>
                <%-- <div class="text-left">
                    <h6 style="font-size: 18px;">Enter Sale Price for Similar Type of land Situated in the Nearest Village or nearest Vicinity Area</h6>
                </div>--%>

                <div class="text-center">
                    <h6 class="gradient-subheading">Total Sale Transactions / Agreements Which are Received from Sub Register</h6>
                </div>


                <div class="mt-2" id="divgrid" runat="server">
                    <div style="width: 100%; background: #fff; box-shadow: 0px 0px 3px #a39f9f; border-top: 5px solid #384b8f; padding: 5px;">
                        <asp:GridView ID="grdSale" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                            AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover text-white tbldatatable"
                            HorizontalAlign="Center" OnPreRender="grdSale_PreRender" OnRowDataBound="grdSale_RowDataBound">
                            <Columns>
                                <%--DistrictID	DistName	Land_Parcel	Land_Parcel_SurveyNo	SurveyNo	LandType	ExtentAccres	RegDate	DocNo_Year	DOC_Type	
                                            Sale_Extent_Accres	Sale_Value	Sale_Value_Per_Acre	Status SurveyNo_WebLand,RSR_SubDivisionExtent
                                --%>
                                <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center"
                                    ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                    </ItemTemplate>

                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="R.S&nbsp;No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSurveyNo" runat="server" Text='<%# Eval("SurveyNo_WebLand") %>' />
                                        <asp:Label ID="lblStatus" Visible="false" runat="server" Text='<%# Eval("Status") %>' />
                                        <asp:Label ID="lblIDK" Visible="false" runat="server" Text='<%# Eval("IDK") %>' />
                                        <asp:Label ID="lblProjectID" Visible="false" runat="server" Text='<%# Eval("ProjectID") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Type&nbsp;Of&nbsp;Land">
                                    <ItemTemplate>
                                        <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("LandType") %>' />

                                    </ItemTemplate>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Extent (in Acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Eval("RSR_SubDivisionExtent") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Reg&nbsp;Date">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("RegDate") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.No / Year">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("DocNo_Year") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Doc.Type (sale/agreement)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("DOC_Type") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Sale&nbsp;Extent (in Acres)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Sale_Extent_Accres") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Sale&nbsp;Value (in Rs.)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Sale_Value") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Sale&nbsp;Value Per Acre (in Rs.)">
                                    <ItemTemplate>
                                        <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Sale_Value_Per_Acre") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Accepted / Discarded">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAccept_Discount_Status" runat="server" Text='<%# Eval("Accept_Discount_Status") %>' />
                                    </ItemTemplate>
                                    <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                </asp:TemplateField>
                                <%--   SalevalueperAcre  Accept_Discount_Status--%>
                            </Columns>
                        </asp:GridView>
                    </div>
                </div>
                
                <br />
               <%-- <div class="text-left">
                    <h6>Where the Market value under Sub-section (1) or Sub-Section (2) cannot be determined for the Reason that</h6>
                </div>
                <br />

                <div class="row">
                    <div class="col-md-9">
                        <label style="margin-right: 15px; margin-left: 11px;">(a) Whether the land is Situated in such Area where the transactions in land are Restricted by or under any other law for the time being in force in that Area <span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-3">

                        <asp:RadioButtonList ID="rdBtnA" runat="server" CssClass="form-control" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    <br />
                    <br />
                    <div class="col-md-9">
                        <label style="margin-right: 15px; margin-left: 11px;">(b) The Registered sale deeds or agreements to sell as mentioned in clause (a) of Sub-section (1) for similar land are not available for the immediately preceding three years <span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-3">
                        <asp:RadioButtonList ID="rdBtnB" Style="text-align: center" runat="server" CssClass="form-control" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    <br />
                    <br />
                    <div class="col-md-9">
                        <label style="margin-right: 15px; margin-left: 11px;">(c) The Market value has not been specified under the Indian Stamp Act, 1899 (2 of 1899) by the Appropriate Authority<span style="color: red">*</span>:</label>
                    </div>
                    <div class="col-sm-3">
                        <asp:RadioButtonList ID="rdBtnC" runat="server" CssClass="form-control" RepeatDirection="Horizontal">
                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                            <asp:ListItem Value="N">No</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                    <br />
                    <br />
                </div>--%>
                <div class="row">
                    <div class="d-flex justify-content-end">

                        <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" Style="margin-right:15px"/>
                       
                        <asp:Button runat="server" ID="btnSubmit"
                            CssClass="btn btn-primary" Text="Proceed" OnClick="btnSubmit_Click" OnClientClick="return validateAll();" />
                        
                    </div>
                </div>


            </div>
        </div>
    </section>
    <script type="text/javascript">
        function validateAll() {
            //if ($('#ContentPlaceHolder1_rdBtnA').find('input:checked').length == 0) {
            //    Message('Error', 'Whether The land is Situated in such Area where the Transactions in land are Restricted by or under any other law for the time being in force in that Area ', 'error');
            //    $('#ContentPlaceHolder1_rdBtnA').focus();
            //    return false;
            //}
            //if ($('#ContentPlaceHolder1_rdBtnB').find('input:checked').length == 0) {
            //    Message('Error', 'The Registered Sale Deeds or Agreements to sell as mentioned in clause (a) of Sub-section (1) for similar land are not available for the immediately preceding three years', 'error');
            //    $('#ContentPlaceHolder1_rdBtnB').focus();
            //    return false;
            //}
            //if ($('#ContentPlaceHolder1_rdBtnC').find('input:checked').length == 0) {
            //    Message('Error', ' The Market value has not been specified under the Indian Stamp Act, 1899 (2 of 1899) by the Appropriate Authority', 'error');
            //    $('#ContentPlaceHolder1_rdBtnC').focus();
            //    return false;
            //}

            ShowProgress();
        }
    </script>



</asp:Content>
