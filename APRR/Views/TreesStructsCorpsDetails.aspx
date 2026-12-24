<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="TreesStructsCorpsDetails.aspx.cs" Inherits="APRR.Views.TreesStructsCorpsDetails" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        .f1 {
            width: 78%;
            float: left;
            margin-right: 10px;
        }

        .f2 {
            width: 69%;
            float: left;
            margin-right: 10px;
        }

        .btn-primary {
            padding: 5px 10px;
        }

        input#ContentPlaceHolder1_flFilledMap {
            line-height: 29px !important;
            border-radius: 5px !important;
            width: 100% !important;
        }

        #ContentPlaceHolder1_flFilledMap:focus {
            border-color: #00000042 !important;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .card-style1 {
            min-height: 414px;
        }
        /*.formmainheading {
            background: #ff6a00;
            color: #fff;
            padding: 5px;
        }*/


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

        .outer-wrapper {
            overflow-x: auto;
        }


        tr#trAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trAG:hover td label {
                color: white !important;
            }

        tr#trNonAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trNonAG:hover td label {
                color: white !important;
            }

        #ContentPlaceHolder1_gvTreeStructCorpDetails th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }



        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }
        }

        @media(max-width:990px) {
            .mb-p {
                padding: 10px 0px;
            }
        }

        span.select2-selection {
            height: 36px !important;
        }

        /*#select2-ContentPlaceHolder1_ddlbenid-container {
            line-height: 34px;
        }*/
    </style>


    <style type="text/css">
        .modal {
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

        .loading {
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

        .table td .form-control {
            margin-bottom: 0px !important;
        }
    </style>

    <script>


        function ValidateGet(e) {
            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null) {
                //alert("Please Select Name of the Project")
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlappno = document.getElementById('<%= ddlappno.ClientID %>').value;
            if (ddlappno == "" || ddlappno == null) {
                //alert("Please Select Requisition No.")
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlappno.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlPNID = document.getElementById('<%= ddlPNID.ClientID %>').value;
            if (ddlPNID == "" || ddlPNID == null) {
                //alert("Please Select PN ID")
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPNID.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                //alert("Please Select District")
                Message('Error', 'Please Select District', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                //alert("Please Select Mandal")
                Message('Error', 'Please Select Mandal', 'error');
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "" || ddlVillage == null) {
                //alert("Please Select Village")
                Message('Error', 'Please Select Village', 'error');
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                e.preventDefault();
                return false;
            }

        }

        function ValidateData(e) {
            var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
            if (ddlProjectName == "" || ddlProjectName == null) {
                //alert("Please Select Name of the Project")
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlappno = document.getElementById('<%= ddlappno.ClientID %>').value;
            if (ddlappno == "" || ddlappno == null) {
                //alert("Please Select Requisition No.")
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlappno.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlPNID = document.getElementById('<%= ddlPNID.ClientID %>').value;
            if (ddlPNID == "" || ddlPNID == null) {
                //alert("Please Select PN ID")
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPNID.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            if (ddlDistrict == "" || ddlDistrict == null) {
                //alert("Please Select District")
                Message('Error', 'Please Select District', 'error');
                document.getElementById('<%= ddlDistrict.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
            if (ddlMandal == "" || ddlMandal == null) {
                //alert("Please Select Mandal")
                Message('Error', 'Please Select Mandal', 'error');
                document.getElementById('<%= ddlMandal.ClientID %>').focus();
                e.preventDefault();
                return false;
            }
            var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
            if (ddlVillage == "" || ddlVillage == null) {
                //alert("Please Select Village")
                Message('Error', 'Please Select Village', 'error');
                document.getElementById('<%= ddlVillage.ClientID %>').focus();
                e.preventDefault();
                return false;
            }



            debugger;


            var isValid = false;
            var gridView = document.getElementById('<%= gvTreeStructCorpDetails.ClientID %>');
            for (var i = 1; i < gridView.rows.length; i++) {
                var inputs = gridView.rows[i].getElementsByTagName('input');
                if (inputs != null) {
                    if (inputs[0].type == "checkbox") {
                        if (inputs[0].checked) {
                            isValid = true;

                        }
                    }
                }
            }

            if (isValid == false) {
                //alert("Please select atleast one checkbox");
                Message('Error', 'Please Select atleast one record', 'error');
                //document.getElementById('MainContent_gvProjectDetails_chkProjectDetails_' + 0).focus();
                e.preventDefault();
                return false;
            }

            var gvAGFinal = document.getElementById('<%= gvTreeStructCorpDetails.ClientID %>'); //
            if (gvAGFinal != null) {
                var gridrows = document.getElementById('<%=gvTreeStructCorpDetails.ClientID%>').rows.length;
                for (var index = 1; index < gridrows; index++) {
                    var idx = index - 1;
                    var chkSelect = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_chkSelect_' + idx);
                    if (chkSelect.checked == true) {
                        var txtTreesCount = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).value;
                        if (txtTreesCount == "" || txtTreesCount == null) {
                            Message('Error', 'Please Enter No. of Trees / Structures / Crops', 'error');
                            document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).focus();
                            e.preventDefault();
                            return false;
                        }
                    }


                }

            }




        }











    </script>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />

    <asp:HiddenField ID="hfSignEnable" runat="server" />
    <section class="contact-box">
        <asp:UpdatePanel ID="up1" runat="server" class="container">
            <ContentTemplate>
                <div class="container">
                    <div class="card-style1" style="padding-top: 30px;">
                        <h5 class="formmainheading">Trees, Structures and Corps Details </h5>

                        <div class="row">
                            <div class="col-md-4"></div>
                            <div class="col-md-4" style="text-align: center">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 100px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-4"></div>
                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlappno" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px"
                                    OnSelectedIndexChanged="ddlappno_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>





                            <div class="col-sm-3">
                                <label>PN ID <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlPNID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPNID_SelectedIndexChanged">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Mandal<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Status <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="N">Pending</asp:ListItem>
                                    <asp:ListItem Value="Y">Fowarded to DIOS</asp:ListItem>
                                </asp:DropDownList>
                            </div>



                            <div class="col-sm-3">

                                <asp:Button ID="btnGetDetails" runat="server" Text="Get Details" CssClass="btn btn-primary"
                                    Style="margin-top: 25px" OnClick="btnGetDetails_Click" OnClientClick="return ValidateGet(event);" />
                            </div>


                        </div>

                        <div >

                            <div class="row">

                                <%--Unique_Rowid,NameOfPattadhar,AadharNo,Father_HusbandName,RSR_SubDivision,Extent,Structures,Type_of_Structure,Dateofreceived,Status,TreesCount,TableName--%>
                                <div class="outer-wrapper" id="divAGData">

                                    <asp:GridView ID="gvTreeStructCorpDetails" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                        Width="100%" OnRowDataBound="gvTreeStructCorpDetails_RowDataBound" EmptyDataText="No Data Found">

                                        <Columns>
                                            <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                <ItemTemplate>
                                                    <span>
                                                        <asp:CheckBox ID="chkSelect" runat="server"></asp:CheckBox>
                                                        <asp:Label ID="lblUnique_Rowid" runat="server" Visible="false" Text='<%# Eval("Unique_Rowid")%>'></asp:Label>
                                                        <asp:Label ID="lblLS_Flag" runat="server" Visible="false" Text='<%# Eval("LS_Flag")%>'></asp:Label>


                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                                <ItemTemplate>
                                                    <span>

                                                        <%# Container.DataItemIndex+1 %>
                                                    </span>
                                                </ItemTemplate>

                                                <ItemStyle HorizontalAlign="Center" Width="40px"></ItemStyle>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Name of the<br> Farmer" ItemStyle-Width="150">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblNameOfPattadhar" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="80">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblAadharNo" runat="server" Width="80" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Survey No" ItemStyle-Width="50" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRSR_SubDivision" runat="server" Width="50" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>


                                            <asp:TemplateField HeaderText="Extent in Acres<br>under PN" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="90">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblExtent" runat="server" Width="90" Text='<%#Eval("Extent") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:TemplateField HeaderText="Category of Trees / Structures / Crops" ItemStyle-Width="140">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblStructures" runat="server" Width="110" Text='<%#Eval("Structures") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Type of Trees / Structures / Crops">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblType_of_Structure" runat="server" Width="110" Text='<%#Eval("Type_of_Structure") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="No. of Trees / Structures / Crops" ItemStyle-HorizontalAlign="Right">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtTreesCount" CssClass="form-control" runat="server" Width="110" Text='<%#Eval("TreesCount") %>'></asp:TextBox>

                                                    <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender3" runat="server" Enabled="True"
                                                        TargetControlID="txtTreesCount" ValidChars="0123456789">
                                                    </ajax:FilteredTextBoxExtender>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Received" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateofreceived" runat="server" Width="70" Text='<%#Eval("Dateofreceived") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Forwarded" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateofForward" runat="server" Width="70" Text='<%#Eval("DateofForward") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <%--<asp:TemplateField HeaderText="Status" ItemStyle-Width="100">
                                    <ItemTemplate>
                                        <asp:Label ID="lblStatus" runat="server" Width="100" Text='<%#Eval("Status") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="Remarks" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRemarks" CssClass="form-control" runat="server" Width="120"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <%--<asp:TemplateField HeaderText="Forward to concerned Department for Valuation" ItemStyle-Width="120">
                                    <ItemTemplate>
                                        <asp:DropDownList ID="ddlDept" runat="server" Width="120">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="1">Elecctricity Department</asp:ListItem>
                                            <asp:ListItem Value="2">Forest Department</asp:ListItem>
                                            <asp:ListItem Value="3">Ground Water Department</asp:ListItem>
                                            <asp:ListItem Value="4">Horticulture Department</asp:ListItem>
                                            <asp:ListItem Value="5">R & B</asp:ListItem>
                                            <asp:ListItem Value="6">RWS & S</asp:ListItem>
                                        </asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>--%>
                                        </Columns>
                                    </asp:GridView>

                                </div>

                            </div>








                            <br />

                            <div class="row" id="divdetails" runat="server">
                                <div class="float-end mb-p">
                                    <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to Deputy Inspector of Survey" />

                                    <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-primary" Style="display: none;" Text="Sign & Forward to Deputy Inspector of Survey" OnClick="btnaccept_Click" />
                                    <input id="ContentPlaceHolder1_txtremarks" type="hidden" />

                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ddlProjectName" />
                <asp:PostBackTrigger ControlID="ddlappno" />
                <asp:PostBackTrigger ControlID="btnGetDetails" />
                <asp:PostBackTrigger ControlID="ddlPNID" />
                <asp:PostBackTrigger ControlID="gvTreeStructCorpDetails" />
                <asp:PostBackTrigger ControlID="btnaccept" />
                <asp:PostBackTrigger ControlID="ddlMandal" />
            </Triggers>
        </asp:UpdatePanel>
    </section>
    <div class="modal fade" id="TokenLoomPopUp" tabindex="-1" role="dialog" aria-labelledby="memberModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5>Token Validation</h5>
                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal" aria-label="Close" id="popup3">
                        <span aria-hidden="true">X</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="form-group" style="display: none">
                        <label for="ddlTokens">Tokens</label>
                        <div class="input-group mb-3">
                            <select class="form-control" id="ddlTokens">
                                <option>Select Device</option>
                            </select>
                            <%--<div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="Button2" onclick="callListCHProvider();">Refresh</button>
                </div>--%>
                        </div>
                    </div>
                    <asp:HiddenField ID="hdntokentype" runat="server" />
                    <asp:HiddenField ID="hdnKeyID" runat="server" />
                    <asp:HiddenField ID="hdnbtntype" runat="server" />
                    <asp:HiddenField ID="hdnpdfsigndata" runat="server" />
                    <label id="lblTokenID" style="display: none"></label>
                    <asp:HiddenField ID="hdntokenID" runat="server" />

                    <div class="form-group">
                        <label for="tokenPassword">Password</label>
                        <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
                    </div>


                    <div id="divdata" class="form-group" style="display: none">

                        <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style="background: #007bff !important; color: #fff !important;"
                            onclick="callSign();" value="Sign" />

                    </div>

                    <div id="divdatapdf" class="form-group" style="display: none">

                        <input id="btnsignmodelpdf" type="button" class="form-control btn btn-primary" style="background: #007bff !important; color: #fff !important;"
                            onclick="callpdfSign();" value="Sign" />

                    </div>
                    <div class="form-group" id="sdContainer" style="display: none;">
                        <label for="signedData">Signed Data</label>
                        <textarea class="form-control" id="signedData"></textarea>
                        <asp:HiddenField ID="hdnUserData" runat="server" />
                        <button class="form-control btn-dark" onclick="copyFunction('#signedData');">Copy Signed Data</button>

                    </div>
                    <div class="form-group" id="sdPdfContainer" style="display: none;">
                        <label for="signedData">Signed Data</label>
                        <asp:HiddenField ID="hdnsignedData" runat="server" />
                    </div>

                </div>

            </div>
        </div>
    </div>
    <script src="CustomJS/ValidateToken.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(function () {
            $("#btnforward").click(function () {
                var ddlProjectName = document.getElementById('<%= ddlProjectName.ClientID %>').value;
                if (ddlProjectName == "" || ddlProjectName == null) {
                    //alert("Please Select Name of the Project")
                    Message('Error', 'Please Select Name of the Project', 'error');
                    document.getElementById('<%= ddlProjectName.ClientID %>').focus();

                return false;
            }
                var ddlappno = document.getElementById('<%= ddlappno.ClientID %>').value;
                if (ddlappno == "" || ddlappno == null) {
                    //alert("Please Select Requisition No.")
                    Message('Error', 'Please Select Requisition No.', 'error');
                    document.getElementById('<%= ddlappno.ClientID %>').focus();

                return false;
            }
                var ddlPNID = document.getElementById('<%= ddlPNID.ClientID %>').value;
                if (ddlPNID == "" || ddlPNID == null) {
                    //alert("Please Select PN ID")
                    Message('Error', 'Please Select PN ID', 'error');
                    document.getElementById('<%= ddlPNID.ClientID %>').focus();

                return false;
            }
                var ddlDistrict = document.getElementById('<%= ddlDistrict.ClientID %>').value;
                if (ddlDistrict == "" || ddlDistrict == null) {
                    //alert("Please Select District")
                    Message('Error', 'Please Select District', 'error');
                    document.getElementById('<%= ddlDistrict.ClientID %>').focus();

                return false;
            }
                var ddlMandal = document.getElementById('<%= ddlMandal.ClientID %>').value;
                if (ddlMandal == "" || ddlMandal == null) {
                    //alert("Please Select Mandal")
                    Message('Error', 'Please Select Mandal', 'error');
                    document.getElementById('<%= ddlMandal.ClientID %>').focus();

                return false;
            }
                var ddlVillage = document.getElementById('<%= ddlVillage.ClientID %>').value;
                if (ddlVillage == "" || ddlVillage == null) {
                    //alert("Please Select Village")
                    Message('Error', 'Please Select Village', 'error');
                    document.getElementById('<%= ddlVillage.ClientID %>').focus();

                return false;
            }



                debugger;

                var data = "";
                var isValid = false, isremarks = false;
                var gridView = document.getElementById('<%= gvTreeStructCorpDetails.ClientID %>');
            for (var i = 1; i < gridView.rows.length; i++) {
                var inputs = gridView.rows[i].getElementsByTagName('input');
                if (inputs != null) {
                    if (inputs[0].type == "checkbox") {
                        if (inputs[0].checked) {
                            isValid = true;

                        }
                    }
                }
            }

            if (isValid == false) {
                //alert("Please select atleast one checkbox");
                Message('Error', 'Please select atleast one checkbox', 'error');
                //document.getElementById('MainContent_gvProjectDetails_chkProjectDetails_' + 0).focus();

                return false;
            }
            var gvAGFinal = document.getElementById('<%= gvTreeStructCorpDetails.ClientID %>'); //
            if (gvAGFinal != null) {
                var gridrows = document.getElementById('<%=gvTreeStructCorpDetails.ClientID%>').rows.length;
                for (var index = 1; index < gridrows; index++) {
                    var idx = index - 1;
                    var chkSelect = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_chkSelect_' + idx);
                    if (chkSelect.checked == true) {
                        var txtTreesCount = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).value;
                        if (txtTreesCount == "" || txtTreesCount == null) {
                            Message('Error', 'Please Enter No. of Trees / Structures / Crops', 'error');
                            document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).focus();

                            return false;
                        }
                        var txtremarks = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtRemarks_' + idx).value;
                        if (txtremarks == "" || txtremarks == null) {
                            Message('Error', 'Please Enter Remarks', 'error');
                            document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtremarks_' + idx).focus();

                            return false;
                        }
                    }


                }

            }
                if (gvAGFinal != null) {
                    var gridrows = document.getElementById('<%=gvTreeStructCorpDetails.ClientID%>').rows.length;
                for (var index = 1; index < gridrows; index++) {
                    var idx = index - 1;
                    var chkSelect = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_chkSelect_' + idx);
                    if (chkSelect.checked == true) {
                        var txtremarks = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtRemarks_' + idx).value;
                        var name = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblNameOfPattadhar_" + idx).text();
                        var aardhar = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblAadharNo_" + idx).text();
                        var RSR_SubDivision = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblRSR_SubDivision_" + idx).text();
                        var Extent = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblExtent_" + idx).text();
                        var Structures = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblStructures_" + idx).text();
                        var txtTreesCount = document.getElementById('ContentPlaceHolder1_gvTreeStructCorpDetails_txtTreesCount_' + idx).value;
                        data = data + name + " " + aardhar + " " +
                                  RSR_SubDivision + " " + Extent + " " + Structures + " " + txtTreesCount + " " + txtremarks + " " + "%%%%%";
                    }


                }

            }



                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want ' + $(this).val(),
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {

                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                            $('#tokenPassword').val('');
                            $('#ContentPlaceHolder1_txtremarks').val('');
                            $('#ContentPlaceHolder1_txtremarks').val(data);
                            callListCHProvider();

                            $("#divdata").css("display", "block");
                            $("#divdatapdf").css("display", "none");
                            //callListCertificate();
                            document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        }
                        if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                            $("[id*=btnaccept]").click();
                        }

                    }
                })

            });
        });
    </script>
</asp:Content>
