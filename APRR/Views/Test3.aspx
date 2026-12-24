<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Test3.aspx.cs" Inherits="APRR.Views.Test3" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/css/Datepicker.css" rel="stylesheet" />


    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <br />
    <br />
    <br />
    <br />
    <br />
    <div class="row">
        <div class="col-sm-3">
            <div class="">
                <label><b>Is This Family a PDF or PAF </b><span style="color: red">*</span>:</label>
            </div>
        </div>
        <div class="col-sm-3">

            <asp:DropDownList ID="ddlpdforpaf" runat="server" AutoPostBack="true" CssClass="form-control"
                Style="font-size: 18px">
                <asp:ListItem Value="0">--Select--</asp:ListItem>
                <asp:ListItem Value="1">PAF</asp:ListItem>
                <asp:ListItem Value="2">PDF</asp:ListItem>
            </asp:DropDownList>
        </div>
    </div>

    <div class="row">
        <div class="col-sm-3">
            <div class="">
                <asp:TextBox ID="txtFromdate" Text="26/12/2022" Enabled="false" CssClass="form-control" runat="server"></asp:TextBox>
            </div>
        </div>
        <div class="col-sm-3">

            <asp:TextBox ID="txtTodate" CssClass="form-control" runat="server"></asp:TextBox>
        </div>
    </div>
    <div class="container" id="divgrid" visible="false" runat="server">
        <div class="row" style="margin: 0px;">
            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                <asp:GridView ID="grddisplay" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                    AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                    HorizontalAlign="Center">
                    <Columns>
                        <%-- ROWID	HOSEHOLD_ID	Name	DATE_OF_BIRTH	GENDER	RELATION	AADHAR--%>

                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center"
                            ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                            </ItemTemplate>

                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Row ID" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblID" runat="server" Text='<%# Eval("ROWID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="House Hold ID" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("HOSEHOLD_ID") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Name" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Name") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Date Of Birth" HeaderStyle-Width="270px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("DATE_OF_BIRTH") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Gender" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lbldistrictname" runat="server" Text='<%# Eval("GENDER") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="Relation" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("RELATION") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Aadhar" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("AADHAR") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Select family members" ItemStyle-HorizontalAlign="center" HeaderStyle-Width="300px">
                            <ItemTemplate>
                                <asp:CheckBox runat="server" ID="chselect" />
                            </ItemTemplate>
                        </asp:TemplateField>


                    </Columns>
                </asp:GridView>
                <br />

                <br />
                <br />

            </div>
        </div>
    </div>

    <div style="text-align: center">
        <asp:Button runat="server" ID="btngroup" Text="Group" Style="text-align: center; font-weight: bold" OnClick="btngroup_Click" />
        <asp:Button runat="server" ID="check" Text="Validate" Style="text-align: center; font-weight: bold" />
    </div>

    <div class="container" id="div1" visible="false" runat="server">
        <div class="row" style="margin: 0px;">
            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                <asp:GridView ID="secondgrid" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                    AutoPostBack="true" AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                    HorizontalAlign="Center">
                    <Columns>

                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center"
                            ItemStyle-HorizontalAlign="Center">
                            <ItemTemplate>
                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                            </ItemTemplate>

                        </asp:TemplateField>
                        <%--  // IDk	ProjectName	DistrictName	Name	PresentWorkDesignation	PhoneNo	Conform_PhoneNO	E_Mail	Conform_E_Mail	//////CreatedBy	CreatedDate	UpdatedBy	UpdatedDate	SyatemIP--%>
                        <asp:TemplateField HeaderText="Row ID" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblID" runat="server" Text='<%# Eval("RowID") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Family Member Name" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("FamilyMemberName") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Relation" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="left">
                            <ItemTemplate>
                                <asp:Label ID="lbldistrictname" runat="server" Text='<%# Eval("Relation") %>' />
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Left"></ItemStyle>
                        </asp:TemplateField>






                    </Columns>
                </asp:GridView>
                <br />

                <br />
                <br />

            </div>
        </div>
    </div>
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtFromdate]').datepicker({
            changeMonth: true,
            changeYear: true,

            format: "dd/mm/yyyy",
            autoclose: true
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
    </script>
    <script type="text/javascript">
        var date = new Date();
        var currentDate = date.getDate();
        $('[id*=txtTodate]').datepicker({
            changeMonth: true,
            changeYear: true,


            format: "dd/mm/yyyy",
            autoclose: true
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });

    </script>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#ContentPlaceHolder1_check").click(function () {

                var firstdate = $("#ContentPlaceHolder1_txtFromdate").val();
                var secondate = $("#ContentPlaceHolder1_txtFromdate").val();
                if (firstdate < secondate)
                    alert("Date Fired");
            });
        });
    </script>
</asp:Content>
