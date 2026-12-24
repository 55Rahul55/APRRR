<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="TreesStructsCorpsDetailsDeptwise.aspx.cs" Inherits="APRR.Views.TreesStructsCorpsDetailsDeptwise" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

   
        <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <%--  <script src="../assets/bootstrap.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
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


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />

    <asp:HiddenField ID="hfSignEnable" runat="server" />


    <section class="contact-box">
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
                            <div class="col-sm-3">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 100px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>


                            <div class="col-sm-3">

                                <asp:Button ID="btnGetDetails" runat="server" Text="Get Details" CssClass="btn btn-primary"
                                    Style="margin-top: 25px" OnClick="btnGetDetails_Click" OnClientClick="return ValidateGet(event);" />
                            </div>


                        </div>

                <div id="divdetails" runat="server">

                    <div class="row">

                      
                        <div class="outer-wrapper" id="divAGData">

                            <asp:GridView ID="gvTreeStructCorpDetails" runat="server"  AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                                Width="100%" >

                                <Columns>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <span>
                                                <asp:CheckBox ID="chkSelect" runat="server"></asp:CheckBox>
                                            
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
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Aadhaar No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                
                                     <asp:TemplateField HeaderText="Survey No" ItemStyle-Width="110">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent in Acres<br>under PN" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="110">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="110" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Category of Trees / Structures / Corps" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="110" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Type of Trees / Structures / Corps" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="110" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of Forward/Received from LAO" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblrecdatelao" runat="server" Width="120" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                  <asp:TemplateField HeaderText="Type of Area" ItemStyle-Width="120">
                                        <ItemTemplate>
                                        <asp:RadioButtonList ID="rdarea" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem>Tribal</asp:ListItem>
                                              <asp:ListItem>Non Tribal</asp:ListItem>
                                        </asp:RadioButtonList>
                                       </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Date of Field Survey Conducted" ItemStyle-Width="120">
                                        <ItemTemplate>
                                           <asp:TextBox ID="txtfeilddate" runat="server" CssClass="form-control clsdate"></asp:TextBox>                                        </ItemTemplate>
                                    </asp:TemplateField> 
                                       <asp:TemplateField HeaderText="Compensation Applicability" ItemStyle-Width="120">
                                        <ItemTemplate>
                                        <asp:RadioButtonList ID="rdcompen" runat="server" RepeatDirection="Horizontal">
                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                              <asp:ListItem Value="N">No</asp:ListItem>
                                        </asp:RadioButtonList>
                                       </ItemTemplate>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Description for Compensation Applicability" ItemStyle-Width="120">
                                        <ItemTemplate>
                                     <asp:TextBox ID="txtdesc" runat="server" TextMode="MultiLine" CssClass="form-control"></asp:TextBox>
                                       </ItemTemplate>
                                    </asp:TemplateField>
                                       <asp:TemplateField HeaderText="Estimated Compensation (in Rs.)" ItemStyle-Width="120">
                                        <ItemTemplate>
                                     <asp:TextBox ID="txtdesc" runat="server"  CssClass="form-control"></asp:TextBox>
                                       </ItemTemplate>
                                    </asp:TemplateField>
                                       <asp:TemplateField HeaderText="Remarks" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:TextBox ID="txtRemarks" runat="server" Width="120" ></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                </Columns>
                            </asp:GridView>
                            
                        </div>
                        
                    </div>

                    
                    <div class="row">
                        <div class="form-group">
                            <label>Upload Field Survey Report</label>
                            <asp:FileUpload ID="filesurveyrep" runat="server" />
                        </div>
                    </div>
                      <div class="row">
                        <div class="form-group">
                            <label>Upload Estimation Procedure</label>
                            <asp:FileUpload ID="fileestimation" runat="server" />
                        </div>
                    </div>
                       <div class="row">
                        <div class="form-group">
                            <label>Upload Final Report Signed Copy</label>
                            <asp:FileUpload ID="filesignedcopy" runat="server" />
                        </div>
                    </div>





                    <div class="row">
                        <div class="float-end mb-p">
                          

                            <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary" Text="Sign & Submit to LAO" 
                                 />

                               <asp:Button ID="btnreturn" runat="server" CssClass="btn btn-primary" Text="Return to LAO" 
                                 />
                        </div>
                    </div>
                </div>
              
            </div>
        </div>

    </section>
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
    </script>
</asp:Content>
