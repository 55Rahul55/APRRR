<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BrownDataEntryAward_V2.aspx.cs" Inherits="APRR.Views.BrownDataEntryAward_V2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="scriptmanager1" runat="server" EnablePartialRendering="true" />
        <asp:UpdatePanel runat="server" ID="up1">
            <ContentTemplate>
                <div class="row">
                    <div class="col-sm-3">
                        <label>District<span style="color: red">*</span>:</label>
                        <asp:DropDownList runat="server" ID="ddlDistrict" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Mandal<span style="color: red">*</span>:</label>
                        <asp:DropDownList runat="server" ID="ddlMandal" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Village<span style="color: red">*</span>:</label>
                        <asp:DropDownList runat="server" ID="ddlVillage" CssClass="form-control">
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Upload File</label>
                        <asp:FileUpload runat="server" ID="flUpload" />
                    </div>
                </div>
                <asp:Button runat="server" ID="btnSubmit" Text="Submit" CssClass="form-control" OnClick="btnSubmit_Click"/>
            </ContentTemplate>
            <Triggers>
               <%--  <asp:PostBackTrigger ControlID="ddlDistrict" />
                 <asp:PostBackTrigger ControlID="ddlMandal" />--%>
               
                <asp:PostBackTrigger ControlID="btnSubmit" />
            </Triggers>
        </asp:UpdatePanel>
        <div>
        </div>
    </form>
</body>
</html>
