<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true"
    CodeBehind="LtrSIAExemption.aspx.cs" Inherits="APRR.Views.LtrSIAExemption" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .card-style1{padding:5px 5px !important}
        @media(max-width:420px) {
            .float-end{
                margin-bottom:35px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
        <%--;padding-top:0px !important--%>
        <div class="container">
            <div class="card-style1">
                


                
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        
                            <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                        <h5 class="formmainheading" style="text-align: center;margin-bottom:0px;margin:5px">Order of SIA Exemption</h5>
                            <div class="row nomar text_align_center">
                                <div class="col-sm-3  f1bg st">
                                    

                                        <label class="formlabel">Project Name <span style="color: red">*</span>:</label>
                                    
                                </div>
                                <div class="col-sm-3 f2bg">

                                    <asp:DropDownList ID="ddlproj" runat="server" CssClass="form-control" AutoPostBack="true" Style="font-size: 15px" OnSelectedIndexChanged="ddlproj_SelectedIndexChanged">
                                    </asp:DropDownList>

                                </div>
                                <div class="col-sm-3 f1bg st">
                                    

                                        <label class="formlabel">Requisition No. <span style="color: red">*</span>:</label>
                                    
                                </div>
                                <div class="col-sm-3 f2bg">

                                    <asp:DropDownList ID="ddlRequisitonNo" runat="server" CssClass="form-control" AutoPostBack="true" Style="font-size: 15px" OnSelectedIndexChanged="ddlRequisitonNo_SelectedIndexChanged">
                                    </asp:DropDownList>

                                </div>
                                <asp:Label ID="Label1" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>
                            </div>
                    </div>
                                </div>
                            <div class="" id="divgrid" visible="false" runat="server">
                                <div class="row" style="margin: 10px 0px;">
                                    <%----%>

                                    <div>
                                        <asp:GridView ID="grdReport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%" AutoPostBack="true"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                            HorizontalAlign="Center" OnPreRender="grdReport_PreRender" OnRowDataBound="grdReport_RowDataBound">
                                            <%-- Font-Bold="True"--%>

                                            <Columns>

                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="District  Name" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="250px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblProject_Name" runat="server" Text='<%# Eval("Project_Name") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Name Of Agency / Deparment" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDept" runat="server" Text='<%# Eval("Name Of Agency Deparment") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Department Name" HeaderStyle-Width="220px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <%--,ProjectID,Project_Name,[Name Of Agency Deparment],DepartmentName,Area_Agri_Land,EstimatedCostOfProject,Area_NonAgri_Land,Exemption_Flag,NonExemption_Flag   --%>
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


                                                <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                                    <ItemTemplate>
                                                        <asp:Label ID="EstimatedCostOfProject" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>

                                <br />
                                <div class="row">
                                    <div class="col-sm-3 text-center">
                                        <div class="backs">
                                            <label class="formlabel">Upload the order of SIA Exemption <span style="color: red">*</span> :</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />

                                    </div>
                                    <div class="col-sm-2 text-center">
                                        <div class="backs">
                                            <label class="formlabel">Remarks<span style="color: red">*</span> :</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-4">
                                        <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" MaxLength="500"
                                            AutoComplete="off" TextMode="MultiLine" Height="38" Rows="1" onkeyup="cnt()" style="padding:5px 10px !important"></asp:TextBox>
                                        <asp:Label ID="Label2" runat="server" Style="display: none; color: red" Text="500 Remaining Characters "></asp:Label>

                                    </div>
                                </div>
                               
                                    
                                    <div class="row">
                                        <div class="float-end">
                                            <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnsubmit_Click" OnClientClick="return validatedata();"></asp:Button>
                                            &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnClear" runat="server" CssClass="btn btn-danger" Text="Clear" OnClick="btnClear_Click"></asp:Button>

                                        </div>
                                    </div>
                               
                            </div>


                        
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnsubmit" />
                        <asp:PostBackTrigger ControlID="btnClear" />
                        <asp:PostBackTrigger ControlID="grdReport" />
                        <asp:PostBackTrigger ControlID="ddlproj" />
                        <asp:PostBackTrigger ControlID="ddlRequisitonNo" />
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <script type="text/javascript">
        function validatedata() {
            if (document.getElementById('<%= ddlproj.ClientID %>').value == "") {
                Message('Error', 'Please Enter Name of the Project', 'error');
                document.getElementById('<%= ddlproj.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= ddlRequisitonNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisiton Number', 'error');
                document.getElementById('<%= ddlproj.ClientID %>').focus();
                 return false;
             }
             if (document.getElementById('<%= FileExeemption.ClientID %>').value == "") {
                Message('Error', 'Please Upload the order of SIA Exemption ', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
            return false;
        }
        if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Remarks ', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
        }

            <%-- FileUpload Validation--%>
            var x = document.getElementById('<%=FileExeemption.ClientID %>').value;
            if (x == '') {
                Message('Error', 'Please Upload the order of SIA Exemption ', 'error');
                document.getElementById('<%=FileExeemption.ClientID %>').focus();
            return false;
        }
        var ar_name = x.split('.');

        if (ar_name != null) {
            if (ar_name.length == "2") {
                if (ar_name[ar_name.length - 1].toLowerCase() != "pdf") {
                    Message('Error', 'Please upload file only in pdf format', 'error');

                    document.getElementById('<%=FileExeemption.ClientID %>').value = "";
                    return false;
                }
            }
            else {
                Message('Error', 'Invalid File Name', 'error');
                document.getElementById('<%=FileExeemption.ClientID %>').value = "";
                    document.getElementById('<%=FileExeemption.ClientID %>').focus();
                return false;
            }
        }

    }

    </script>
    <script type="text/javascript">
        function cnt() {
            //  debugger;
            document.getElementById("ContentPlaceHolder1_Label2").style.display = "block";
            var a = document.getElementById("ContentPlaceHolder1_txtremarks").value;
            document.getElementById("ContentPlaceHolder1_Label2").innerHTML = 500 - a.length + " Remaining Characters";
        }

    </script>


</asp:Content>





