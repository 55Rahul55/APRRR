<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profarma.aspx.cs" Inherits="APRR.Views.Profarma" %>

<!DOCTYPE html>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="rptscmr" runat="server"></asp:ScriptManager>

        <h4 class="mainheading" id="h1report" runat="server"></h4>
        <div class="row">
            <div>
                <div class="table-responsive">

                    <div id="divdt" runat="server" visible="false">

                        <div style="width: 100%; height: 600px; overflow: auto;" align="center">
                            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="600px"
                                DocumentMapWidth="40%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                BackColor="#dbdbdb">
                            </rsweb:ReportViewer>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
