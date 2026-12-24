<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="SampleHeader.aspx.cs" Inherits="APRR.Views.SampleHeader" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        table td
        {
            font-size:15px;
        }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />



    <div class="container-fluid">
        <div class="row" style="margin: 0px;">
            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                <asp:GridView ID="GridNew" runat="server" Width="100%" 
                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                    HorizontalAlign="Center" OnPreRender="GridNew_PreRender" OnRowCreated="GridNew_RowCreated">
                    <%--OnPreRender="GridNew_PreRender"--%>
                    <PagerSettings Position="TopAndBottom" />
                    <Columns>

                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name of  the Agency" >
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Agriculture" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Non-Agriculture" HeaderStyle-Width="200px">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("ProjectName") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>
                </asp:GridView>

                <br />

            </div>
        </div>
    </div>


    <br />
    <br />
    <br />
    <br />
    <br />
    <br />

    <script type="text/javascript" src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
</asp:Content>
