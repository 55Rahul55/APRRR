<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AwardEnquiryNoticeProfarma.aspx.cs" Inherits="APRR.Views.AwardEnquiryNoticeProfarma" %>

<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
    Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="serid" runat="server"></asp:ScriptManager>
        <asp:HiddenField ID="hfProjectID" runat="server" />
        <asp:HiddenField ID="hfReqNo" runat="server" />
        <asp:HiddenField ID="hfPNID" runat="server" />

         <div class="row">
            <div>
                <div class="table-responsive">

                    <div id="divdt" runat="server">

                        <div style="width: 100%; height: 600px; overflow: auto;" align="center">
                            <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%" Height="600px"
                                DocumentMapWidth="40%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                BackColor="#dbdbdb" ShowParameterPrompts="true">
                            </rsweb:ReportViewer>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
