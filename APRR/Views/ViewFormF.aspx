<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewFormF.aspx.cs" Inherits="APRR.Views.ViewFormF" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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

        @media(max-width:420px) {
            #ContentPlaceHolder1_btnAdd {
                margin: 5px 0px !important;
                width: 100% !important;
            }

            .mb-mr {
                margin: 0px !important;
            }

                .mb-mr input {
                    width: 100% !important;
                }
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }


        .dis {
            background: #e9ecef !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
        }

        .auto-style1 {
            text-decoration: underline;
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
    </style>
    <style>
        .form-group {
            position: relative;
        }

        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }

        .outerCon {
            overflow: hidden;
        }

        #ContentPlaceHolder1_pnlupload input {
            margin-bottom: 0px;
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
        #ContentPlaceHolder1_txtremarks {
            height: 453px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom: 10px;
        }
        /*body {
            height: 100vh;
        }*/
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

        textarea {
            height: 25em;
        }

        .outer-wrapper {
            height: 530px !important;
        }
    </style>
    <style>
        @media(max-width:420px){
            .mb-btn .btn{
                width:100% !important;margin-bottom:5px;
            }
        }
        .btn-font{
            padding:0px !important;
        }
          #ContentPlaceHolder1_gvPNLAO tbody tr  th {
            background: #2c587e !important;
            color: #fff;
            text-align:center;
        }
          .card-style1{
              padding-top:10px !important;
          }
            .card-style1 .form-control {
                margin-bottom: 10px !important;
            }
          .contact-box{
              padding-bottom:0px !important;
          }
        .out-wrapper,
        .outer-wrapper {
            margin: 0px 0px;
            padding: 0px;
        }
           .modal {
        position: fixed;
        z-index: 998;
        height: 100% !important;
        width: 100% !important;
        top: 0;
        display: block;
        background-color: Black !important;
        filter: grayscale(100%);
        opacity: 0.6;
    }
          .loading {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #245076;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: #fff;
        z-index: 999;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Form-F </h5>

                    <br />
                    <h5 style="text-align: center; font-size: 15px;">Notification by the District Collector</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">(See rule 7 (C))</h5>
                    <br />


                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <asp:HiddenField ID="hfSignEnable" runat="server" />
                        <asp:HiddenField ID="hdntokentype" runat="server" />

                        <div class="row">
                            <div class="col-md-4"></div>

                            <div class="col-md-4"></div>
                        </div>


                        <div class="row">
                        <%--  <div class="col-md-3" style="padding: 17px 23px">
                                <div class="alert alert-info p-2 mx-auto" style="margin-right: 20px;">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                               
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>--%>
                            <div class="col-sm-3">
                                <label>Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Form C ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlfromc" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                        </div>



                        <asp:Panel ID="pnlform" runat="server" Visible="false">
                            <div class="row">
                                <div class="table-responsive">
                                    <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                                        Width="100%" ShowHeaderWhenEmpty="true" OnPreRender="gvAGFinal_PreRender" OnRowDataBound="gvAGFinal_RowDataBound">

                                        <Columns>
                                            
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <span>
                                                        <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                        <%# Container.DataItemIndex+1 %>
                                                       
                                                    </span>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                               <asp:TemplateField HeaderText="Generated Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNDate" runat="server" Width="150" Text='<%#Eval("DDDate") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Form C ID">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNId" runat="server" Width="150" Text='<%#Eval("PNID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                     
                                           
                                                      <asp:TemplateField HeaderText="Form C">
                                                            <ItemTemplate>

                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                          
                                                                <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("Formc_path") %>' />
                                                                <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download"></asp:HyperLink>
                                            
                                                                        </td>
                                                                     
                                                                    </tr>
                                                                </table>

                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                   <asp:TemplateField HeaderText="Form F ID">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDDId" runat="server" Width="150" Text='<%#Eval("DDID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                  <asp:TemplateField HeaderText="Form F" ItemStyle-HorizontalAlign="Center" >
                                                    <ItemTemplate>
                                                            <table>
                                                                    <tr>
                                                                        <td>
                                                                   
                                                        <asp:HiddenField ID="hdnddpath" runat="server" Value='<%#Eval("DD_Path") %>'/>
                                                        <asp:HyperLink ID="hyddlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download"></asp:HyperLink>
                
                                                                        </td>
                                                      
                                                                    </tr>
                                                                </table>
                                                     
                                                       
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                    
                                        </Columns>
                                    </asp:GridView>
                                </div>

                            </div>
                            
                            <br />
                              <br />
                              <br />
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                       
                        <asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />
                        <asp:PostBackTrigger ControlID="ddlfromc" />
                        <asp:PostBackTrigger ControlID="gvAGFinal" />
                      
                    
                    </Triggers>
                </asp:UpdatePanel>

            </div>

        </div>
      
    </section>
</asp:Content>
