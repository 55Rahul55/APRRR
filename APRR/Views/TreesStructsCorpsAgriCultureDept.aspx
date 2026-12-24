<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="TreesStructsCorpsAgriCultureDept.aspx.cs" Inherits="APRR.Views.TreesStructsCorpsAgriCultureDept" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>

    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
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

        #ContentPlaceHolder1_gvAGData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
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
        /*#ContentPlaceHolder1_gvTreeStructCorpDetails tbody tr:first-child,*/
        #ContentPlaceHolder1_gvTreeStructCorpDetails th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_gvTreeStructCorpDetails a {
            color: blue !important;
            font-size: 20px;
        }
    </style>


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
                        <h5 class="formmainheading">Estimation of Compensation </h5>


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
                            <div class="col-sm-4">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 100px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>

                                </div>
                                <asp:Button ID="btnGetDetails" runat="server" Text="Get Details" CssClass="btn btn-primary"
                                    Style="margin-top: 25px" OnClick="btnGetDetails_Click" OnClientClick="return ValidateGet(event);" />

                            </div>




                        </div>
                        <br />
                        <div id="divdetails" runat="server">

                            <div class="row">

                                <%--Unique_Rowid,NameOfPattadhar,AadharNo,Father_HusbandName,RSR_SubDivision,Extent,Structures,Type_of_Structure,Dateofreceived,Status,TreesCount,TableName--%>
                                <div class="outer-wrapper" id="divAGData">

                                    <asp:GridView ID="gvTreeStructCorpDetails" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Data Found" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                                        Width="100%" OnPreRender="gvTreeStructCorpDetails_PreRender" HorizontalAlign="Center">

                                        <Columns>
                                            <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                                <ItemTemplate>
                                                    <span>
                                                        <asp:CheckBox ID="chkSelect" runat="server"></asp:CheckBox>
                                                        <asp:Label ID="lblUnique_Rowid" runat="server" Visible="false" Text='<%# Eval("Unique_Rowid")%>'></asp:Label>

                                                        <asp:HiddenField ID="hdnidk" runat="server" Value='<%# Eval("IDK")%>' />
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
                                                    <asp:Label ID="lblTreesCount" runat="server" Width="110" Text='<%#Eval("TreesCount") %>'></asp:Label>



                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Received from LAO" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblDateofreceived" runat="server" Width="70" Text='<%#Eval("Dateofreceived") %>'></asp:Label>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Type of Area">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlarea" runat="server" CssClass="form-control" Width="100px">
                                                        <asp:ListItem Value="00">Select</asp:ListItem>
                                                        <asp:ListItem Value="T">Tribal</asp:ListItem>
                                                        <asp:ListItem Value="N">Non Tribal</asp:ListItem>
                                                    </asp:DropDownList>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Date of Field Survey Conducted" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtfeilddate" runat="server" CssClass="form-control clsdate" Width="150px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Compensation Applicability" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:DropDownList ID="ddlcompen" runat="server" CssClass="form-control" Width="150px">
                                                        <asp:ListItem Value="00">Select</asp:ListItem>
                                                        <asp:ListItem Value="Y">Yes</asp:ListItem>
                                                        <asp:ListItem Value="N">No</asp:ListItem>
                                                    </asp:DropDownList>

                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Description for Compensation Applicability" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtdesc" runat="server" TextMode="MultiLine" CssClass="form-control" Width="150px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Estimated Compensation (in Rs.)" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtestamt" runat="server" CssClass="form-control decimal" Width="150px"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Remarks" ItemStyle-Width="120">
                                                <ItemTemplate>
                                                    <asp:TextBox ID="txtRemarks" runat="server" Width="120" CssClass="form-control"></asp:TextBox>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                        </Columns>
                                    </asp:GridView>

                                </div>

                            </div>
                            <br />
                            <asp:Panel ID="pnlupload" runat="server" Visible="false">
                                <div class="row">
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Upload Field Survey Report</label>
                                            <asp:FileUpload ID="filesurveyrep" runat="server" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Upload Estimation Procedure</label>
                                            <asp:FileUpload ID="fileestimation" runat="server" CssClass="form-control" />
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <div class="form-group">
                                            <label>Upload Final Report Signed Copy</label>
                                            <asp:FileUpload ID="filesignedcopy" runat="server" CssClass="form-control" />
                                        </div>
                                    </div>

                                </div>








                                <br />

                                <div class="row">
                                    <div class="float-end mb-p">
                                        <input id="btnforward" type="button" class="btn btn-success" value="Sign & Submit to LAO" />
                                        <input id="btnclarify" type="button" class="btn btn-danger" value="Return to LAO" style="display: none; float: left; margin-right: 15px" />

                                        <asp:Button ID="btnaccept" runat="server" OnClientClick="return validateAll();" CssClass="btn btn-primary" Style="display: none;" Text="Sign & Forward to Senior Assistant / Special RI" OnClick="btnaccept_Click" />
                                        <input id="ContentPlaceHolder1_txtremarks" type="hidden" />
                                        <asp:Button ID="btnreject" runat="server" CssClass="btn btn-danger" Text="Clarification Required from Registration Body"
                                            OnClick="btnreject_Click" Style="display: none; float: left; margin-right: 15px"></asp:Button>

                                    </div>
                                </div>
                            </asp:Panel>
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

    <script>
        var date = new Date();
        var currentDate = date.getDate();
        $('.clsdate').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "today",
            //maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            maxDate: 0

        });
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        $('.decimal').keypress(function (event) {
            var $this = $(this);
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

            if ((text.indexOf('.') != -1) &&
    (text.substring(text.indexOf('.')).length > 2) &&
    (event.which != 0 && event.which != 8) &&
    ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });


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
                 return true;
             }

    </script>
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
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_ddlarea_" + idx).val() == "00") {
                                Message('Error', 'Please Select Type of Area', 'error');
                                return false;

                            }
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtfeilddate_" + idx).val() == "") {
                                Message('Error', 'Please Select Date of Field Survey Conducted', 'error');
                                return false;

                            }
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_ddlcompen_" + idx).val() == "00") {
                                Message('Error', 'Please Select Compensation Applicability', 'error');
                                return false;

                            }
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtdesc_" + idx).val() == "") {
                                Message('Error', 'Please Enter Description for Compensation Applicability', 'error');
                                return false;

                            }
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtestamt_" + idx).val() == "") {
                                Message('Error', 'Please Enter Estimated Compensation (in Rs.)', 'error');
                                return false;

                            }
                            if ($("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtRemarks_" + idx).val() == "") {
                                Message('Error', 'Please Enter Remarks', 'error');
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

                        var name = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblNameOfPattadhar_" + idx).text();
                        var aardhar = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblAadharNo_" + idx).text();
                        var RSR_SubDivision = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblRSR_SubDivision_" + idx).text();
                        var Extent = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblExtent_" + idx).text();
                        var Structures = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblStructures_" + idx).text();
                        var txtTreesCount = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_lblTreesCount_" + idx).text();
                        var ddlarea = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_ddlarea_" + idx).val();
                        var txtfeilddate = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtfeilddate_" + idx).val();
                        var ddlcompen = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_ddlcompen_" + idx).val();
                        var txtdesc = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtdesc_" + idx).val();
                        var txtestamt = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtestamt_" + idx).val();
                        var txtRemarks = $("#ContentPlaceHolder1_gvTreeStructCorpDetails_txtRemarks_" + idx).val();
                        data = data + name + " " + aardhar + " " +
                                  RSR_SubDivision + " " + Extent + " " + Structures + " " + txtTreesCount + " " + ddlarea + " " + txtfeilddate + " " + ddlcompen + " " + txtdesc + " " + txtestamt + " " + txtRemarks + " " + "%%%%%";
                    }


                }

            }
                var filesurveyrep = document.getElementById('<%= filesurveyrep.ClientID %>');
                if (filesurveyrep.value == "" || filesurveyrep.value == null) {
                    Message('Error', 'Please Upload Field Survey Report', 'error');
                    document.getElementById('<%= filesurveyrep.ClientID %>').focus();

                    return false;
                }
                else if (filesurveyrep != null && filesurveyrep.files != null && filesurveyrep.files.length > 0 && typeof (filesurveyrep.files) != undefined) {
                    if (filesurveyrep.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');

                        return false;
                    }
                }
                var fileestimation = document.getElementById('<%= fileestimation.ClientID %>');
                if (fileestimation.value == "" || fileestimation.value == null) {
                    Message('Error', 'Please Upload Estimation Procedure', 'error');
                    document.getElementById('<%= fileestimation.ClientID %>').focus();

                    return false;
                }
                else if (fileestimation != null && fileestimation.files != null && fileestimation.files.length > 0 && typeof (fileestimation.files) != undefined) {
                    if (fileestimation.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');

                        return false;
                    }
                }
                var filesignedcopy = document.getElementById('<%= filesignedcopy.ClientID %>');
                if (filesignedcopy.value == "" || filesignedcopy.value == null) {
                    Message('Error', 'Please Upload Final Report Signed Copy', 'error');
                    document.getElementById('<%= filesignedcopy.ClientID %>').focus();

                    return false;
                }
                else if (filesignedcopy != null && filesignedcopy.files != null && filesignedcopy.files.length > 0 && typeof (filesignedcopy.files) != undefined) {
                    if (filesignedcopy.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');

                        return false;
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

            $("#btnclarify").click(function () {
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
                        $("[id*=btnreject]").click();
                        //if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                        //    $('#tokenPassword').val('');
                        //    $('#ContentPlaceHolder1_txtremarks').val('');
                        //    $('#ContentPlaceHolder1_txtremarks').val(data);
                        //    callListCHProvider();

                        //    $("#divdata").css("display", "block");
                        //    $("#divdatapdf").css("display", "none");
                        //    //callListCertificate();
                        //    document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        //}
                        //if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {

                        //}

                    }
                })

            });
        });
    </script>
</asp:Content>

