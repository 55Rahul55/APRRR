<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormE1.aspx.cs" Inherits="APRR.Views.Report.FormE1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
        Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <asp:ScriptManager ID="scrid" runat="server"></asp:ScriptManager>

    <div class="container">
        <div class="card-style1">
            <div class="row">
                <h5 class="formmainheading">FORM - E1</h5>
                <div class="table-responsive">
                    <div id="divdt" runat="server" visible="false">
                        <div style="width: 100%;" align="center" class="tablediv">
                            
                            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%"
                                DocumentMapWidth="100%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                BackColor="#dbdbdb" ShowParameterPrompts="true">
                            </rsweb:ReportViewer>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    </form>
</body>
</html>
