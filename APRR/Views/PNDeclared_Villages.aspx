<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PNDeclared_Villages.aspx.cs" Inherits="APRR.Views.PNDeclared_Villages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <script src="../assets/js/jquery.3.6.0.min.js"></script>
    
    <script src="../assets/canvas/jquery-3.6.0.min.js"></script>
    
    <script type="text/javascript">

        function checkAll(objRef) {
            debugger;
            var GridView = objRef.parentNode.parentNode.parentNode.parentNode;

            var inputList = GridView.getElementsByTagName("input");

            for (var i = 0; i < inputList.length; i++) {

                //Get the Cell To find out ColumnIndex

                var row = inputList[i].parentNode.parentNode.parentNode.parentNode;

                if (inputList[i].type == "checkbox" && objRef != inputList[i]) {

                    if (objRef.checked) {

                        //If the header checkbox is checked

                        //check all checkboxes

                        //and highlight all rows

                        //row.style.backgroundColor = "aqua";

                        inputList[i].checked = true;

                    }

                    else {

                        //If the header checkbox is checked

                        //uncheck all checkboxes

                        //and change rowcolor back to original

                        if (row.rowIndex % 2 == 0) {

                            //Alternating Row Color

                            //row.style.backgroundColor = "#C2D69B";

                        }

                        else {

                            //row.style.backgroundColor = "white";

                        }

                        inputList[i].checked = false;

                    }

                }

            }

        }

        function Check_Click(objRef) {
            debugger;
            //Get the Row based on checkbox

            var row = objRef.parentNode.parentNode.parentNode;

            if (objRef.checked) {

                //If checked change color to Aqua

                //row.style.backgroundColor = "aqua";

            }

            else {

                //If not checked change back to original color

                if (row.rowIndex % 2 == 0) {

                    //Alternating Row Color

                    //row.style.backgroundColor = "#C2D69B";

                }

                else {

                    //row.style.backgroundColor = "white";

                }

            }



            //Get the reference of GridView

            var GridView = row.parentNode;



            //Get all input elements in Gridview

            var inputList = GridView.getElementsByTagName("input");



            for (var i = 0; i < inputList.length; i++) {

                //The First element is the Header Checkbox

                var headerCheckBox = inputList[0];



                //Based on all or none checkboxes

                //are checked check/uncheck Header Checkbox

                var checked = true;

                if (inputList[i].type == "checkbox" && inputList[i] != headerCheckBox) {

                    if (!inputList[i].checked) {

                        checked = false;

                        break;

                    }

                }

            }

            headerCheckBox.checked = checked;



        }





    </script>
    <script>
        function validate()
        {
         

            var count = 0;
            var ddlproject;
            
            var objgridview = document.getElementById('<%= Grdpndeclaredvillages.ClientID %>');
            //var schedule= $("#ContentPlaceHolder1_Grdpndeclaredvillages_ddlschedule").val();
            /*Get all the controls preent in gridview*/
            for (var i = 0; i < objgridview.getElementsByTagName("input").length; i++) {
                /*Get the input control type*/
                var chknode = objgridview.getElementsByTagName("input")[i];
                
                /*Check weather checkbox is selected or not*/
                if (chknode != null && chknode.type == "checkbox" && chknode.checked) {
                    count = count + 1;
                }
                
            }
            /*Alert message if none of the checkboc is selected*/
            if (count == 0) {
                Message('Error', 'Please select atleast one record', 'error');
                return false;
            }
           
           
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">PN Declared Villages List </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-3" style="text-align: left">
                                <label>Type<span style="color: red">*</span>:</label>
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" RepeatDirection="Horizontal" AutoPostBack="true">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="col-sm-2">
                                <label>Project Name<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged" CssClass="form-control">
                                    <%-- <asp:ListItem Value="0">Select</asp:ListItem>
                                    <asp:ListItem Value="1">Test</asp:ListItem>--%>
                                </asp:DropDownList>
                            </div>
                            <%-- <div class="col-sm-2">
                                <label>PN Details<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlpndetails" runat="server" AutoPostBack="true" CssClass="form-control">
                                    <asp:ListItem Value="0">Select</asp:ListItem>
                                   
                                </asp:DropDownList>
                            </div>--%>
                        </div>

                        <div class="row">
                            <div class="" id="divpndeclared" runat="server" visible="false">
                                <div class="row" id="div1" runat="server">

                                    <div class="table-responsive">
                                        <asp:GridView ID="Grdpndeclaredvillages" runat="server" AutoGenerateColumns="false" ShowFooter="true" class="table table-bordered table-hover" EmptyDataText="No Records Found">
                                            <Columns>
                                                <asp:TemplateField ItemStyle-HorizontalAlign="center">

                                                    <HeaderTemplate>

                                                        <asp:CheckBox ID="checkAll" runat="server" onclick="checkAll(this);" />

                                                    </HeaderTemplate>

                                                    <ItemTemplate>

                                                        <asp:CheckBox ID="CheckBox1" runat="server" onclick="Check_Click(this)" />

                                                    </ItemTemplate>

                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="S.No" ItemStyle-Width="100px" ItemStyle-HorizontalAlign="Center" FooterStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" ItemStyle-HorizontalAlign="Center" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%--SNO	DistId	DistName	MandalID	MandalName	VillageID	VillageName	Project_ID	Project_Name	Requisition_No	PN_ID	LandType--%>
                                                <asp:TemplateField HeaderText="District ID" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldistrictid" runat="server" Text='<%# Eval("DistId") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="District" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lbldistrictname" runat="server" Text='<%# Eval("DistName") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Mandal Id" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server" Visible="false">
                                                    <ItemTemplate>
                                                        <%--<asp:Label ID="lblwppNo" runat="server" Text='<%# Eval("WPP_RegNo") %>' Visible="false"></asp:Label>--%>
                                                        <asp:Label ID="lblmandalid" runat="server" Text='<%# Eval("MandalID") %>'></asp:Label>
                                                    </ItemTemplate>

                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Mandal" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                                    <ItemTemplate>
                                                        <%--<asp:Label ID="lblwppNo" runat="server" Text='<%# Eval("WPP_RegNo") %>' Visible="false"></asp:Label>--%>
                                                        <asp:Label ID="lblmandalname" runat="server" Text='<%# Eval("MandalName") %>'></asp:Label>
                                                    </ItemTemplate>

                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Village Id" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server" Visible="false">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblvillageid" runat="server" Text='<%# Eval("VillageID") %>'></asp:Label>
                                                    </ItemTemplate>

                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Village" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblvillagename" runat="server" Text='<%# Eval("VillageName") %>'></asp:Label>
                                                    </ItemTemplate>

                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Schedule / Unschedule" ItemStyle-Width="250px" ItemStyle-HorizontalAlign="center" runat="server">
                                                    <ItemTemplate>
                                                        <asp:DropDownList ID="ddlschedule" runat="server">
                                                            <asp:ListItem Value="0">Select</asp:ListItem>
                                                            <asp:ListItem Value="1">Schedule</asp:ListItem>
                                                            <asp:ListItem Value="2">Unschedule</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </ItemTemplate>

                                                </asp:TemplateField>

                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>




                                <div style="text-align: center">
                                    <asp:Button ID="btnSave" CssClass="btn btn-primary " runat="server" Style="margin-bottom: 15px; margin-top: 12px" Text="Submit" OnClientClick="return validate();" OnClick="btnSave_Click" />
                                </div>
                            </div>

                        </div>

                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>
    </section>
</asp:Content>
