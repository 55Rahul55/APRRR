<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
    CodeBehind="AdminPanel.aspx.cs" Inherits="APRR.Views.AdminPanel" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .rbl input[type="radio"] {
            margin-left: 10px;
            margin-right: 5px;
        }


        .graybg {
            background: whitesmoke;
            padding: 10px;
            border: 1px solid #ddd;
        }
    </style>

    <style type="text/css">
        .nav-justified {
            background: #074a86 !important;
        }

            .nav-justified li a {
                color: #fff !important;
            }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        .nav-justified .nav-item, .nav-justified > .nav-link {
            border-right: 1px solid #fff !important;
        }
    </style>

    <style type="text/css">
        .nav-justified, .btn-group-justified a.btn-primary {
            /*background: #074a86 !important;*/
        }

        .btn-group-justified a.btn-primary, .btn-group-justified input {
            border-radius: 0px !important;
            border-color: transparent !important;
        }

            /*.btn-group-justified input {
            background-color: #216599;
            margin-right: 5px;
            border-top-left-radius: 4px !important;
            border-top-right-radius: 4px !important;
        }*/
            .btn-group-justified input[type="submit"] {
                background-color: #216599;
                margin-right: 0px;
                border-radius: 15px 15px 0px 0px !important;
                min-width: 200px;
                border: 0px solid #fff !important;
                outline: none !important;
            }

        #ContentPlaceHolder1_divDD,
        #ContentPlaceHolder1_divPN,
        #ContentPlaceHolder1_divAward {
            /*border: 2px solid #064372 !important;*/
            box-shadow: 0px 2px 7px #a39f9f;
            padding: 10px;
            border-radius: 4px !important;
            margin-bottom: 15px;
        }

        .btn-group-justified a.btn-primary.active {
            background: #0f63ad !important;
        }


        .nav-justified li a {
            color: #fff !important;
        }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        /*[type=button]:not(:disabled), [type=reset]:not(:disabled),*/ [type=submit]:not(:disabled) /*, button:not(:disabled)*/ {
            border: 1px solid #fff !important;
        }

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappid" runat="server" />
       <asp:HiddenField ID="hfSignEnable" runat="server"/>
    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading">Brown Data </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>




                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <%--<asp:ListItem Value="1">Project 1</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>

                    <%--<div class="col-sm-4">
                        <label>Select <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPNDD" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <asp:ListItem Value="PN">Up to PN</asp:ListItem>
                            <asp:ListItem Value="DD">Up to DD</asp:ListItem>
                        </asp:DropDownList>
                    </div>--%>
                </div>

                <div id="divDetails" runat="server">




                    <div class="container-fluid">
                        <div class="row">

                            <asp:HiddenField ID="hfcreatedby" runat="server" />
                            <asp:HiddenField ID="hfname" runat="server" />
                            <asp:HiddenField ID="hfdesignation" runat="server" />

                            <div class="grid_scroll" style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                <asp:GridView ID="grdReqReport" ShowHeaderWhenEmpty="true" runat="server" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grdReqReport_PreRender" Font-Bold="True">

                                    <Columns>
                                          <asp:TemplateField  HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:CheckBox ID="chkAG" runat="server" AutoPostBack="true" OnCheckedChanged="chkAG_CheckedChanged"></asp:CheckBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Requisition No." HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblreqno" runat="server" Text='<%# Eval("RegistrationID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAgentName1" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Total Agriculture Land Area Required (In Acrs)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblagriland" runat="server" Text='<%# Eval("Area_Agri_Land")%>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Total Non-Agriculture Land Area Required (In Sq. Yrds)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblnonagriland" runat="server" Text='<%# Eval("Area_NonAgri_Land") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Submitted Date" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <%-- <asp:HyperLink ID="hyperdownload" runat="server" style="font-size:15px;" NavigateUrl='<%# Eval("EstimatedCostOfProject") %>' Text="Download">Download</asp:HyperLink>--%>
                                                <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Status">
                                            <ItemTemplate>
                                                <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status_Name") %>' />
                                                <asp:HiddenField ID="hdnCol_FilePath" runat="server" Value='<%# Eval("Col_FilePath") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>




                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </div>

                    <br />
                    <asp:Panel ID="pnltabview" runat="server" Visible="false">
                    <div class="">
                        <div class="btn-group btn-group-justified d-block text-center">

                            <asp:Button ID="btnPN" class="btn btn-primary" runat="server" Text="Preliminary Notification" OnClick="btnPN_Click" />

                            <asp:Button ID="btnDD" class="btn btn-primary" runat="server" Text="Declaration" OnClick="btnDD_Click" />
                            <asp:Button ID="btnAward" class="btn btn-primary" runat="server" Text="Award" OnClick="btnAward_Click" />

                        </div>
                    </div>

                    <div class="tab-pane" id="divPN" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;">


                        <h6 class="text-center formmainheading" style="margin: 5px;">SIA Excemption or Not Excemption</h6>

                        <asp:UpdatePanel ID="up1" runat="server">
                            <ContentTemplate>



                                <div class="row">
                                    <div class="col-sm-4">
                                        <label>Specify Whether the SIA is Exempted or Not Exempted <span style="color: red">*</span>:</label>
                                        <asp:RadioButtonList ID="rdsia" runat="server" CssClass="form-control" AutoPostBack="true" RepeatDirection="Horizontal" OnSelectedIndexChanged="rdsia_SelectedIndexChanged">
                                            <asp:ListItem Value="1" style="margin-right: 20px;">SIA Exempted</asp:ListItem>
                                            <asp:ListItem Value="2">SIA Not Exempted</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>
                                    <div class="col-sm-4" id="divSIA" runat="server">
                                        <label>Upload Document <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />
                                          <asp:HyperLink ID="hyfileexemp" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>

                                </div>
                                <div class="row" id="divSIANot" runat="server">

                                    <div class="col-sm-4">
                                        <label>Proposal for SIA Agency Document <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="flAgencyDoc" CssClass="form-control" runat="server" />
                                          <asp:HyperLink ID="hysiaproposal" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>SIA Agency Appointment Letter <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="flAppointmentLetter" CssClass="form-control" runat="server" />
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Gramasabha Resolution <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="flGramasabha" CssClass="form-control" runat="server" />
                                         <asp:HyperLink ID="hygramasabha" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Expert Committee Report <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="flExpertCommittee" CssClass="form-control" runat="server" />
                                           <asp:HyperLink ID="hyexpert" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>SIA Final Report <span style="color: red">*</span>:</label>
                                        <asp:FileUpload ID="flSIAFinal" CssClass="form-control" runat="server" />
                                         <asp:HyperLink ID="hysiafinalreport" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                                </div>







                                <div class="row">
                                    <div>

                                        <span style="float: right;">
                                            <asp:Button ID="btnSubmitPN" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit"  OnClick="btnSubmitPN_Click"/>

                                        </span>


                                    </div>

                                </div>
                            </ContentTemplate>
                            <Triggers>
                                <asp:PostBackTrigger ControlID="btnSubmitPN" />
                                <asp:PostBackTrigger ControlID="rdsia" />
                            </Triggers>
                        </asp:UpdatePanel>

                    </div>
                    <div class="tab-pane" id="divDD" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;">
                        <h4>DD</h4>





                        <div class="row" id="divDocs" runat="server">
                            <div class="col-sm-4">
                                <label>Select Document Type <span style="color: red">*</span>:</label>

                                <asp:DropDownList ID="ddlSelecrDocName" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-4">
                                <label>Doc.No <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtDocNo" CssClass="form-control" MaxLength="7" runat="server"></asp:TextBox>
                                <ajax:FilteredTextBoxExtender ID="FilteredTextBoxExtender14" runat="server" Enabled="True"
                                    TargetControlID="txtDocNo" ValidChars="0123456789/">
                                </ajax:FilteredTextBoxExtender>
                            </div>
                            <div class="col-sm-4">
                                <label>Doc.Date <span style="color: red">*</span>:</label>
                                <asp:TextBox ID="txtDocDate" CssClass="form-control dtp" onkeypress="return false;" autocomplete="off" runat="server"></asp:TextBox>

                            </div>
                            <div class="col-sm-4">
                                <label>&nbsp;&nbsp;&nbsp;&nbsp;</label><br />
                                <asp:FileUpload ID="flDoc" CssClass="form-control" runat="server"></asp:FileUpload>
                            </div>





                            <div class="col-sm-4">
                                <label>&nbsp;&nbsp;&nbsp;&nbsp;</label><br />
                                <asp:Button ID="btnUpload" runat="server" class="btn btn-primary" Text="Add" OnClick="btnUpload_Click" OnClientClick="return ValidateDoc(event);" />

                            </div>

                            <div class="mb-grid btn-font">
                                <asp:GridView ID="gvDocs" runat="server" AutoGenerateColumns="false" EmptyDataText="No Records Found" CssClass="table table-bordered table-hover"
                                    Width="100%" OnRowDataBound="gvDocs_RowDataBound">

                                    <Columns>
                                        <asp:TemplateField HeaderText="S.No." ItemStyle-Width="100" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <span>
                                                    <%# Container.DataItemIndex+1 %>
                                                </span>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="Document Name">

                                            <ItemTemplate>
                                                <asp:Label ID="lblDocName" runat="server" Text='<%#Eval("DocName") %>'></asp:Label>
                                                <asp:Label ID="lblDocID" Visible="false" runat="server" Text='<%#Eval("DocID") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Doc.No">

                                            <ItemTemplate>
                                                <asp:Label ID="lblDocNo" runat="server" Text='<%#Eval("DocNo") %>'></asp:Label>

                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Doc.Date">

                                            <ItemTemplate>
                                                <asp:Label ID="lblDocDate" runat="server" Text='<%#Eval("DocDate") %>'></asp:Label>

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        <asp:TemplateField ItemStyle-Width="250">

                                            <ItemTemplate>

                                                <asp:Label ID="lblDocPath" Visible="false" runat="server" Text='<%#Eval("DocPath") %>'></asp:Label>

                                                <asp:HyperLink ID="hlAppendix1DocView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField ItemStyle-Width="150">

                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkRemove" runat="server" OnClientClick="return confirm('Do you want to Delete this Document?');" OnClick="DeleteDocDetails" CssClass="btn btn-danger"
                                                    Text="Delete"></asp:LinkButton>
                                            </ItemTemplate>

                                        </asp:TemplateField>
                                    </Columns>
                                </asp:GridView>

                            </div>
                        </div>





                        <div class="row">
                            <div>

                                <span style="float: right;">
                                    <asp:Button ID="btnSubmitDD" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit" />

                                </span>


                            </div>

                        </div>


                    </div>
                    <div class="tab-pane" id="divAward" runat="server" role="tabpanel" style="border: 1px solid #b5b5b9; padding: 10px;">

                        <h4>Award</h4>

                        <%--<div class="row">
                <div class="col-md-4">
                    <div class="mb-3">
                        <label class="form-label">&nbsp;&nbsp;&nbsp;&nbsp;</label>
                        <asp:RadioButtonList ID="rbntlstTypeAM" runat="server" CssClass="rbl" RepeatDirection="Horizontal"
                            CellSpacing="15" OnSelectedIndexChanged="rbntlstTypeAM_SelectedIndexChanged" AutoPostBack="true">
                            <asp:ListItem Value="1" Selected="True">Full Layout Issue</asp:ListItem>
                            <asp:ListItem Value="2">Partial Layout Issue</asp:ListItem>
                        </asp:RadioButtonList>

                    </div>
                </div>

                <div class="col-md-4" id="divPartialAM" runat="server">
                    <div class="mb-3">
                        <label class="form-label">Extent Covered (Ac) : </label>
                        <asp:TextBox ID="txtExtentCoveredACAM" runat="server" CssClass="form-control" MaxLength="10" placeholder="Extent Covered (Ac)" autocomplete="off"></asp:TextBox>
                        <ajax:filteredtextboxextender ID="FilteredTextBoxExtender12" runat="server" Enabled="True"
                            TargetControlID="txtExtentCoveredACAM" ValidChars="0123456789.">
                        </ajax:filteredtextboxextender>
                    </div>
                </div>
                <div class="col-md-4" id="divPartialAM1" runat="server">
                    <div class="mb-3">
                        <label class="form-label">Extent Covered (cts) : </label>
                        <asp:TextBox ID="txtExtentCoveredCTSAM" runat="server" CssClass="form-control" MaxLength="2" placeholder="Extent Covered (cts)" autocomplete="off"></asp:TextBox>
                        <ajax:filteredtextboxextender ID="FilteredTextBoxExtender17" runat="server" Enabled="True"
                            TargetControlID="txtExtentCoveredCTSAM" ValidChars="0123456789">
                        </ajax:filteredtextboxextender>
                    </div>
                </div>

            </div>--%>




                        <div class="row">
                            <div>

                                <span style="float: right;">
                                    <asp:Button ID="btnSubmitAW" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit" />

                                </span>


                            </div>

                        </div>
                    </div>

                    </asp:Panel>





                </div>










            </div>
        </div>

    </section>
    <script type="text/javascript">


        var date = new Date();
        var currentDate = date.getDate();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });


    </script>


</asp:Content>
