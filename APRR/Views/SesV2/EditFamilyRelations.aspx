<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="EditFamilyRelations.aspx.cs" Inherits="APRR.Views.SesV2.EditFamilyRelations" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

     <script src="../CustomJS/jquery-3.4.1.js"></script>
    

    <link href="../../Plugins/Bootstrap-table/bootstrap-table.css" rel="stylesheet" />
    <link href="../../Plugins/Bootstrap-table/bootstrap-dialog.min.css" rel="stylesheet" />

    <style>
         .formmainheading1 {
            background: #ff6a00;
            color: #fff;
            padding: 5px;
            text-align: center;
        }
           #ContentPlaceHolder1_grdfamilyrelations th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }
    </style>



</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

        <div class="container-fluid">
            <div class="card-style1">
             
                  
                <div class="row" >
                    <div class="col-md-10"> <h5  class="formmainheading1" >Edit Family Member Relations</h5></div>
                    <div class="col-md-2">
                        <asp:Button ID="btnback" runat="server" Text="Back" CssClass="btn btn-info pull-right" Style="padding: 5px; width: 98%;margin-bottom:10px;" OnClick="btnback_Click" />
                    </div>
                </div>
                   
                   <div class="row">
                             <div class="col-md-12" id="divtreegrid">
                          
                            <%-- <div class="row" runat="server" id="d">--%>
                                 <%--FamilyHeadName	FamilymemberName	RelationDesc	--%>
                            <asp:GridView ID="grdfamilyrelations" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Data Found" CssClass="table table-bordered table-hover" 
                                AutoGenerateColumns="false" OnRowDataBound="grdfamilyrelations_RowDataBound">
                                <HeaderStyle />
                                <Columns>
                                    
                                    <asp:TemplateField HeaderText="Family Member" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                     
                                        <ItemTemplate>
                                         
                                            <asp:Label ID="lblfamilymember" runat="server" Visible="true" Text='<%# Eval("FamilyHeadName") %>' />

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Relation" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblrelation" runat="server" Text='<%# Eval("RelationID") %>' Visible="false"></asp:Label>
                                             <asp:DropDownList runat="server" ID="ddlrelations" CssClass="form-control"></asp:DropDownList>
                                            
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Related To" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Label ID="lblrelatedto"  Text='<%# Eval("FamilymemberID") %>'  runat="server" Visible="false"></asp:Label>
                                            <asp:DropDownList runat="server" ID="ddlrelatedto" CssClass="form-control"></asp:DropDownList>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>


                        </div>

                   </div>

                       </div>
                   </div>
  
</asp:Content>
