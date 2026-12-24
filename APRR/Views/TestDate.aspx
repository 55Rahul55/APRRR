<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="TestDate.aspx.cs" Inherits="APRR.Views.TestDate" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="../assets/assets/Datepicker.css" rel="stylesheet" />

    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/css/Datepicker.js"></script>--%>
    <%--working--%>


    <%--<link href="../assets/assets/Bootstratp.css" rel="stylesheet" />
  
    <script src="../assets/assets/js/jquery-1.9.1.min.js"></script>
    <script src="../assets/assets/js/jquery-ui.js"></script>
     <script src="../assets/css/Datepicker.js"></script>--%>



    <link href="../Plugins/jquery-ui.css" rel="stylesheet" />
    <script src="../Plugins/Jquery.1.8.2.js"></script>
    <script src="../Plugins/jquery-ui-js.js"></script>

    <style>
        #ContentPlaceHolder1_gvTreeStructCorpDetails .form-control {
            margin-bottom: 0px !important;
        }

        .table.table-bordered tbody tr:first-child {
            background: #003f6f;
            color: #fff;
            text-align: center;
        }

            .table.table-bordered tbody tr:first-child th {
                font-size: 12px !important;
                font-weight: 100 !important;
            }

            .table.table-bordered tbody tr:first-child:hover th {
                color: #fff !important;
            }

        .btn-close {
            color: red;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <div class="container">
            <div id="divTrees" runat="server">
                <h5 class="formmainheading">Trees, Structures and Crops Details </h5>

                <div class="row">

                    <%--Unique_Rowid,NameOfPattadhar,AadharNo,Father_HusbandName,RSR_SubDivision,Extent,Structures,Type_of_Structure,Dateofreceived,Status,TreesCount,TableName--%>
                    
                    <div class="outer-wrapper" id="divAGData">

                        <asp:GridView ID="gvTreeStructCorpDetails" runat="server" ShowHeaderWhenEmpty="true" AutoGenerateColumns="false" CssClass="table table-bordered table-hover"
                            Width="100%" EmptyDataText="No Data Found">

                            <Columns>

                                <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="40">
                                    <ItemTemplate>
                                        <span>

                                            <%# Container.DataItemIndex+1 %>
                                                    
                                        </span>
                                    </ItemTemplate>


                                    <ItemStyle HorizontalAlign="Center" Width="40px"></ItemStyle>


                                </asp:TemplateField>

                                <asp:TemplateField HeaderText="Image View" ItemStyle-Width="150" ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>

                                       
                                        <asp:LinkButton ID="lnkbtnView" runat="server" CssClass="btn btn-primary" 
                                             OnClick="lnkbtnView_Click">View</asp:LinkButton>

                                     
                                    </ItemTemplate>

                                    <ItemStyle HorizontalAlign="Center" Width="150px"></ItemStyle>
                                </asp:TemplateField>


                                <asp:TemplateField HeaderText="Forward to concerned Department for Valuation">
                                    <ItemTemplate>
                                        <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-control">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="1">Electricity Department</asp:ListItem>
                                            <asp:ListItem Value="2">Forest Department</asp:ListItem>
                                            <asp:ListItem Value="3">Ground Water Department</asp:ListItem>
                                            <asp:ListItem Value="4">Horticulture Department</asp:ListItem>
                                            <asp:ListItem Value="5">R & B</asp:ListItem>
                                            <asp:ListItem Value="6">RWS & S</asp:ListItem>
                                        </asp:DropDownList>
                                    </ItemTemplate>
                                </asp:TemplateField>

                            </Columns>
                        </asp:GridView>

                    </div>

                </div>

            </div>
        </div>
    </section>


    <cc1:modalpopupextender  ID="mp1" runat="server" PopupControlID="Panel1" X="400" Y="200" TargetControlID="lnkbtnView" 
    CancelControlID="btnClose" BackgroundCssClass="modalBackground">
</cc1:modalpopupextender>
    <asp:Panel id="Panel1" runat="server" cssclass="modalPopup" align="center" style="display: none; border:2px solid black; background-color:darkorchid" >
    This is an ASP.Net AJAX ModalPopupExtender Example<br />
<asp:Image id="img1" runat="server"  ImageUrl='~/Image/abc.jpg'></asp:Image>
    <asp:Button id="btnClose" runat="server" text="Close" />
</asp:Panel>


     <asp:Button id="lnkbtnView" runat="server" text="Show" />

   

   
    <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                   
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <asp:Image ID="imgModal" runat="server" CssClass="img-fluid" />
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
    <script src="../assets/js/jquery.min.js"></script>
    <script type="text/javascript">
        function showModal() {
           
            $('#exampleModal').modal('show');
        }
    </script>
</asp:Content>

