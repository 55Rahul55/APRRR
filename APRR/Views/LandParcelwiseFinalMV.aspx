<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="LandParcelwiseFinalMV.aspx.cs" Inherits="APRR.Views.LandParcelwiseFinalMV" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        @media(max-width:420px){
             .gradient-subheading{
        display:block !important;
    }
        }
        .card-style1 strong{
            font-size:16px !important;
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

        table.dataTable tfoot td {
            text-align: center !important;
        }
    </style>

    <script>

        function CalculateDeterminedMV(e) {
            debugger;
            var lblDeterminedMV = document.getElementById('ContentPlaceHolder1_lblDeterminedMV');
            var lblAverage = document.getElementById('ContentPlaceHolder1_lblAverage').innerHTML;
            var txtEnterMV = document.getElementById('<%= txtEnterMV.ClientID %>').value;
            var txtAmount = document.getElementById('<%= txtAmount.ClientID %>');
            var txtAmount1 = document.getElementById('<%= txtAmount.ClientID %>').value;
            //var rbtnlstYesNo = document.getElementById('<%= rbtnlstYesNo.ClientID %>');
            if (txtEnterMV != "")
            {
                if (txtEnterMV.charAt(0) == ".") {
                    Message('Error', 'Please Enter valid Market Value', 'error');
                    document.getElementById('<%= txtEnterMV.ClientID %>').value = "";
                    return false;
                }
            }
            if (txtAmount1 != "")
            {
                if (txtAmount1.charAt(0) == ".") {
                    Message('Error', 'Please Enter valid Amount', 'error');
                    document.getElementById('<%= txtAmount.ClientID %>').value = "";
                    return false;
                }
            }

            lblDeterminedMV.innerHTML = "";
            //txtAmount.value = "";
            var DeterMinedMV = 0;

            var rbl = document.getElementById("<%=rbtnlstYesNo.ClientID %>");
            var radio = rbl.getElementsByTagName("INPUT");

            var chkvalue = "";
            for (var i = 0; i < radio.length; i++) {

                if (radio[i].checked == true) {
                    chkvalue = radio[i].value;
                }
            }

            if (txtEnterMV == "") {
                Message('Error', 'Please Enter Market Value', 'error');
                document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                e.preventDefault();
                return false;
            }


            if (chkvalue == "Y" && lblAverage != "" && txtEnterMV != "" && txtAmount1 != "") {

                <%--if (txtAmount1 == "") {
                    //Message('Error', 'Please Enter Amount', 'error');
                    //document.getElementById('<%= txtAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }--%>
                txtAmount.readOnly = false;
                //txtAmount.value = "";
                if (parseFloat(lblAverage) > parseFloat(txtEnterMV)) {

                    if (parseFloat(lblAverage) > parseFloat(txtAmount1)) {
                        DeterMinedMV = lblAverage;
                    }
                    else {
                        DeterMinedMV = txtAmount1;
                    }
                }
                else if (parseFloat(txtEnterMV) > parseFloat(txtAmount1)) {
                    DeterMinedMV = txtEnterMV;
                }
                else {
                    DeterMinedMV = txtAmount1;
                }
            }
            else if (lblAverage != "" && txtEnterMV != "") {
                txtAmount.readOnly = true;
                txtAmount.value = 0;

                if (parseFloat(lblAverage) > parseFloat(txtEnterMV)) {
                    DeterMinedMV = lblAverage;
                }
                else {
                    DeterMinedMV = txtEnterMV;
                }
            }

            lblDeterminedMV.innerHTML = DeterMinedMV;
            document.getElementById('<%= hdnDeterminedMV.ClientID %>').value = DeterMinedMV;
            //alert("Hi");

        }

    </script>


    <script>

        function ValidateAGData(e) {
            
            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null) {
                //alert("Please Select Name of the Project")
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlReqNo = document.getElementById('<%= ddlReqNo.ClientID %>').value;
            if (ddlReqNo == "" || ddlReqNo == null) {
                //alert("Please Select Requisition No.")
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlReqNo.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlPN = document.getElementById('<%= ddlPN.ClientID %>').value;
            if (ddlPN == "" || ddlPN == null) {
                //alert("Please Select PN ID")
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPN.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDDID = document.getElementById('<%= ddlDDID.ClientID %>').value;
            if (ddlDDID == "" || ddlDDID == null) {
                //alert("Please Select DD No")
                Message('Error', 'Please Select DD No', 'error');
                document.getElementById('<%= ddlDDID.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            var txtEnterMV = document.getElementById('<%= txtEnterMV.ClientID %>').value;
            if (txtEnterMV == "" || txtEnterMV == null) {
                //alert("Please Select District")
                Message('Error', 'Please Enter Market Value Specified', 'error');
                document.getElementById('<%= txtEnterMV.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            //flSupportDoc txtSupportDocFilepath
            var flSupportDoc = document.getElementById('<%= flSupportDoc.ClientID %>');//.value;
            var txtSupportDocFilepath = document.getElementById('<%= txtSupportDocFilepath.ClientID %>').value;

            if ((flSupportDoc == "" || flSupportDoc == null || flSupportDoc.files.length == 0) && (txtSupportDocFilepath == "" || txtSupportDocFilepath == null)) {
                //alert("Please Upload the Support Document(.pdf only)")
                Message('Error', 'Please Upload the Support Document(.pdf only)', 'error');
                document.getElementById('<%= flSupportDoc.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            else if (flSupportDoc != null && flSupportDoc.files != null && flSupportDoc.files.length > 0 && typeof (flSupportDoc.files) != undefined) {

                if (flSupportDoc.files[0].type != "application/pdf") {
                    //alert("Upload the Support Document File .pdf file only");
                    Message('Error', 'Upload the Support Document File .pdf file only', 'error');
                    document.getElementById("<%=flSupportDoc.ClientID %>").focus();
                    return false;
                }


            }
            

            var rb = document.getElementById("<%=rbtnlstYesNo.ClientID%>");
            var radio = rb.getElementsByTagName("input");
            var isChecked = false;
            var checkvalue = "";
            for (var i = 0; i < radio.length; i++) {
                if (radio[i].checked) {
                    isChecked = true;
                    checkvalue = radio[i].value;
                    break;
                }
            }
            if (!isChecked) {
                //alert("Please select an option!");
                Message('Error', 'Please select compensation as agreed', 'error');
                e.preventDefault();
                return false;
            }
            else if (checkvalue == "Y") {
                var txtAmount = document.getElementById('<%= txtAmount.ClientID %>').value;
                if (txtAmount == "" || txtAmount == null) {
                    //alert("Please Select District")
                    Message('Error', 'Please Enter Consent Amount', 'error');
                    document.getElementById('<%= txtAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (txtAmount != "" && parseFloat(txtAmount) <= 0) {
                    Message('Error', 'Please Enter Consent Amount', 'error');
                    document.getElementById('<%= txtAmount.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
            }



            var txtDeterminedMV = document.getElementById('<%= hdnDeterminedMV.ClientID %>').value;
            if (txtDeterminedMV == "" || txtDeterminedMV == null) {
                //alert("Please Select District")
                Message('Error', 'Please Enter Determined Market Value', 'error');
                //document.getElementById('<%= hdnDeterminedMV.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            if (checkvalue == "Y") {
                var flproceedingsDoc = document.getElementById('<%= flproceedingsDoc.ClientID %>');//.value;
                var hdnproceedingsDocFilepath = document.getElementById('<%= hdnproceedingsDocFilepath.ClientID %>').value;

                if ((flproceedingsDoc == "" || flproceedingsDoc == null || flproceedingsDoc.files.length == 0) && (hdnproceedingsDocFilepath == "" || hdnproceedingsDocFilepath == null)) {
                    //alert("Please Upload the proceedings of State/District negotiation committee (.pdf file only)")
                    Message('Error', 'Please Upload the proceedings of State/District negotiation committee (.pdf file only)', 'error');
                    document.getElementById('<%= flproceedingsDoc.ClientID %>').focus();
                    e.preventDefault();
                    return false;
                }
                else if (flproceedingsDoc != null && flproceedingsDoc.files != null && flproceedingsDoc.files.length > 0 && typeof (flproceedingsDoc.files) != undefined) {

                    if (flproceedingsDoc.files[0].type != "application/pdf") {
                        //alert("Upload the proceedings of State/District negotiation committee (.pdf file only) File .pdf file only");
                        Message('Error', 'Upload the proceedings of State/District negotiation committee File .pdf file only', 'error');
                        document.getElementById("<%=flproceedingsDoc.ClientID %>").focus();
                        return false;
                    }


                }
            }

            var ddlMultiplicationFactor = document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').value;
            if (ddlMultiplicationFactor == "" || ddlMultiplicationFactor == null) {
                //alert("Please Select District")
                Message('Error', 'Please Select Multiplication Factor', 'error');
                document.getElementById('<%= ddlMultiplicationFactor.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

            ShowProgress();

        }
    </script>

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

        
        //$("#ContentPlaceHolder1_btnsubmit").bind("click", function () {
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

    <div class="loading" align="center">
    Saving. Please wait.<br />
    <br />
   
        <%--<img src="../Images/loading.gif"  />--%>
        <img src="../assets/images/loader.gif" />
</div>


    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Determination of Market Value - 
                    <asp:Label ID="lblLandParcel" runat="server"></asp:Label>
                    &nbsp;&nbsp;&nbsp;
                     (<asp:Label ID="lblAGNonAG" runat="server"></asp:Label>
                    Land)</h5>
                <%-- <asp:Label ID="lblAGorNonAG" runat="server" Visible="false"></asp:Label>--%>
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
                        <%-- <asp:DropDownList ID="ddlSurveyNo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0">Select</asp:ListItem>
                        </asp:DropDownList>--%>
                        <asp:TextBox ID="txtSurveyNo" ReadOnly="true" CssClass="form-control" runat="server"></asp:TextBox>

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
                    <h6 class="gradient-subheading">One half of the transactions which are having high values</h6>
                </div>


                <div class="mt-2" id="divgrid" runat="server">
                    <div class="row" style="margin: 0px;">

                        <div style="width: 100%; background: #fff; box-shadow: 0px 0px 3px #a39f9f; border-top: 5px solid #384b8f; padding: 5px;">
                            <asp:GridView ID="grdSale" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                ShowFooter="true" FooterStyle-BorderStyle="Solid" FooterStyle-BackColor="#006580" FooterStyle-Font-Bold="true"
                                FooterStyle-HorizontalAlign="Center" FooterStyle-ForeColor="White"
                                HorizontalAlign="Center" OnPreRender="grdSale_PreRender" OnRowDataBound="grdSale_RowDataBound">
                                <Columns>
                                    <%--DistrictID	DistName	Land_Parcel	Land_Parcel_SurveyNo	SurveyNo	LandType	ExtentAccres	RegDate	DocNo_Year	DOC_Type	
                                            Sale_Extent_Accres	Sale_Value	Sale_Value_Per_Acre	Status
                                    --%>
                                    <asp:TemplateField HeaderText="S.No" HeaderStyle-HorizontalAlign="Center"
                                        ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="R.S&nbsp;No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSurveyNo" runat="server" Text='<%# Eval("SurveyNo_WebLand") %>' />
                                            <asp:Label ID="lblStatus" Visible="false" runat="server" Text='<%# Eval("Status") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Type&nbsp;Of&nbsp;Land">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("LandType") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Extent (in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentAccres" runat="server" Text='<%# Eval("ExtentAccres") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>


                                    <asp:TemplateField HeaderText="Reg&nbsp;Date">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRegDate" runat="server" Text='<%# Eval("RegDate") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Doc.No / Year">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDocNo_Year" runat="server" Text='<%# Eval("DocNo_Year") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Doc.Type (sale/agreement)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblDOC_Type" runat="server" Text='<%# Eval("DOC_Type") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <strong style="text-align: center;">Total : </strong>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Left"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Sale&nbsp;Extent (in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Extent_Accres" runat="server" Text='<%# Eval("Sale_Extent_Accres") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Extent_Accres" runat="server"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Sale&nbsp;Value (in Rs.)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Value" runat="server" Text='<%# Eval("Sale_Value") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Value" runat="server"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Sale&nbsp;Value Per Acre (in Rs.)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSale_Value_Per_Acre" runat="server" Text='<%# Eval("Sale_Value_Per_Acre") %>' />
                                        </ItemTemplate>
                                        <FooterTemplate>
                                            <asp:Label ID="lblTotalSale_Value_Per_Acre" runat="server"></asp:Label>
                                        </FooterTemplate>
                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <%--   SalevalueperAcre--%>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                    <br />

                    <div class="text-center alert alert-info p-1" style="border-left: 5px solid #4f4fe9;">
                        <strong style="font-weight: bold; font-size: 20px;">Average Sale Price = (Sum of Sale Value per Acre/No of Transcations)<br />
                            Average (in Rs.) =
                            <asp:Label ID="lblAverage" runat="server" Font-Bold="true"></asp:Label>
                        </strong>
                    </div>

                    <div class="row">
                        <div class="col-md-9">
                            <label>
                                <%--Enter Market Value specified in the indian stamp act 1899 for the registration of sale deeds/sale agreements in the 
                                area where the land is situated (in Rs.) for 
                                 <asp:Label ID="lblSurveyNo" runat="server" Font-Bold="true"></asp:Label> --%>
                                
                                Enter Market Value specified in the indian stamp act 1899 for the registration of sale deeds/sale agreements in the 
                                area where the land is situated for 
                                Survey No:
                                <asp:Label ID="lblSurveyNo" runat="server" Font-Bold="true"></asp:Label>
                                (in Rs.) 
                                
                                <%--”and this value have to populate from IGRS web service. And also Provision for Upload Supporting Document.--%>

                                <span style="color: red">* </span>: 


                            </label>
                        </div>
                        <div class="col-md-3">
                            <%--onblur="return CalculateDeterminedMV(event);"--%>
                            <asp:TextBox ID="txtEnterMV" CssClass="form-control decimal" MaxLength="15" onchange="CalculateDeterminedMV(event);"
                                runat="server"></asp:TextBox>
                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender1" runat="server" Enabled="True"
                                TargetControlID="txtEnterMV" ValidChars="0123456789.">
                            </ajax:FilteredTextBoxExtender>

                            <%--<asp:DropDownList ID="ddlEnterMV" CssClass="form-control" onchange="CalculateDeterminedMV(event);"  runat="server">
                                <asp:ListItem Value="">Select</asp:ListItem>
                                <asp:ListItem Value="25000">25000</asp:ListItem>
                                <asp:ListItem Value="40000">40000</asp:ListItem>
                                <asp:ListItem Value="70000">70000</asp:ListItem>
                                <asp:ListItem Value="100000">100000</asp:ListItem>
                            </asp:DropDownList>--%>
                            <span>(.pdf file only)</span>
                            <asp:FileUpload ID="flSupportDoc" runat="server" CssClass="form-control"></asp:FileUpload>

                            <asp:HiddenField ID="txtSupportDocFilepath" runat="server" />

                            <asp:HyperLink ID="hlSupportDoc" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                            <br />
                            <br />
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-9">
                            <label>consented amount of compensation as agreed upon under sub-section (2) of section 2 in case of acquisition of lands for private companies or for public private partnership projects <span style="color: red">*</span>:</label>
                        </div>
                        <div class="col-sm-3">
                            <%--OnSelectedIndexChanged="rbtnlstYesNo_SelectedIndexChanged" AutoPostBack="true"--%>
                            <asp:RadioButtonList ID="rbtnlstYesNo" runat="server" CssClass="form-control" RepeatDirection="Horizontal" onchange="return CalculateDeterminedMV(event);">
                                <asp:ListItem Value="Y" style="margin-right: 20px;">&nbsp;Yes</asp:ListItem>
                                <asp:ListItem Value="N">&nbsp;No</asp:ListItem>
                            </asp:RadioButtonList>

                            <%--<asp:TextBox ID="txtAmount"  CssClass="form-control"  MaxLength="20" runat="server" 
                            onkeypress="CalculateDeterminedMV(event);"  onchange="CalculateDeterminedMV(event);"
                            keyup="CalculateDeterminedMV(event);" keydown="CalculateDeterminedMV(event);"
                            ></asp:TextBox>--%>

                            <asp:TextBox ID="txtAmount" CssClass="form-control decimal" MaxLength="20" runat="server"
                                onchange="CalculateDeterminedMV(event);"></asp:TextBox>

                            <%--AutoPostBack="true" OnTextChanged="txtAmount_TextChanged"--%>

                            <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender13" runat="server" Enabled="True"
                                TargetControlID="txtAmount" ValidChars="0123456789.">
                            </ajax:FilteredTextBoxExtender>


                            


                        </div>

                        </div>
                    <div class="row">
                        <div class="col-md-9">
                            <label>Upload the proceedings of State/District negotiation committee (.pdf file only)  :</label>
                        </div>
                        <div class="col-sm-3">
                            
                             <asp:FileUpload ID="flproceedingsDoc" runat="server" CssClass="form-control"></asp:FileUpload>
                           
                            <asp:HiddenField ID="hdnproceedingsDocFilepath" runat="server" />

                            <asp:HyperLink ID="hlproceedingsDoc" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                           

                        </div>

                    </div>
                    <div class="d-flex justify-content-center align-items-center">
                        <div class="text-center alert alert-danger p-2" style="border-left: 5px solid #e90202;">
                            <strong style="font-weight: bold; font-size: 22px;">Determined Market value is (in Rs.) :
                                <asp:Label ID="lblDeterminedMV" runat="server"></asp:Label>

                                <asp:HiddenField ID="hdnDeterminedMV" runat="server"></asp:HiddenField>
                            </strong>
                        </div>
                    </div>
                    <div class="alert alert-success p-1" style="border-left: 5px solid green;">
                        <strong>Note: Average Sale price is Greater than Basic Book value and Consented Amount, hence Average of Market value is taken as per U/s 26. </strong>
                    </div>

                    <div class="row">

                        <div class="col-sm-9">

                            <label>Choose Multiplication Factor As per 1st Schedule of RFCT Act 2013 read with Sec. 28(1) of GOMSNO.389, Revenue (LA) Dept,
                                <br />
                                dated 20.11.2014 <span style="color: red">* </span>:</label>


                        </div>
                        <div class="col-sm-3">
                            <asp:DropDownList ID="ddlMultiplicationFactor" runat="server" CssClass="form-control">
                                <%--<asp:ListItem Value="">Select</asp:ListItem>
                                <asp:ListItem Value="1">Urban - 1</asp:ListItem>
                                <asp:ListItem Value="2">rural - 1.25</asp:ListItem>
                                <asp:ListItem Value="3">Scheduled Area - 1.5</asp:ListItem>--%>
                            </asp:DropDownList>
                        </div>





                    </div>
                    <div class="row">

                        <div class="float-end">
                            <asp:Button ID="btnBack" runat="server" class="btn btn-danger" Text="Back" OnClick="btnBack_Click" />

                            <asp:Button runat="server" ID="btnsubmit" OnClientClick="return ValidateAGData(event);"
                                CssClass="btn btn-primary" Text="Proceed" OnClick="btnsubmit_Click" />

                            <%--OnClick="btnsubmit_Click"--%>
                        </div>
                    </div>
                </div>


            </div>
        </div>
    </section>

    <script>

        $('.decimal').keypress(function (event) {
            var $this = $(this);
            debugger;
            if ((event.which != 46 || $this.val().indexOf('.') != -1) &&
                ((event.which < 48 || event.which > 57) &&
                (event.which != 0 && event.which != 8))) {
                event.preventDefault();
            }

            var text = $(this).val();
            if ((event.which == 46) && (text.indexOf('.') == -1)) {
                setTimeout(function () {
                    if ($this.val().substring($this.val().indexOf('.')).length > 3) {
                        $this.val($this.val().substring(0, $this.val().indexOf('.') + 3));
                    }
                }, 1);
            }

            if ((text.indexOf('.') != -1) && (text.substring(text.indexOf('.')).length > 2) &&
                (event.which != 0 && event.which != 8) && ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });

    </script>



</asp:Content>
