<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboardview.aspx.cs" Inherits="APRR.Views.Dashboardview" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>
        <div>
            <%--<iframe id="iframe1" runat="server" aria-controls="nodownload" width="100%" height="700px"></iframe>--%>
           <%-- <iframe title="LA Report_login" width="100%" style="height: 100vh !important;"
                src="https://app.powerbi.com/reportEmbed?reportId=1a5bbc7f-e642-4efc-a94f-fcc24c1be348&autoAuth=true&ctid=c6ed262c-d38a-4ff6-b567-082337b3ea99"
                frameborder="0" allowfullscreen="true" target="blank"></iframe>--%>
           <%-- <iframe title="LA Report_login" width="100%" style="height: 100vh !important;"
                src="https://app.powerbi.com/reportEmbed?reportId=107e30f5-b972-4dc4-9a03-6ce22fed349e&autoAuth=true&ctid=c6ed262c-d38a-4ff6-b567-082337b3ea99"
                frameborder="0" allowfullscreen="true" target="blank"></iframe>--%>
            <iframe title="LA Report_login" width="100%" style="height: 100vh !important;"
                src="https://app.powerbi.com/view?r=eyJrIjoiODY3OWUwMDktZDY4OC00MTU0LTk3YzAtM2IyMzcxOWVjZTg2IiwidCI6ImM2ZWQyNjJjLWQzOGEtNGZmNi1iNTY3LTA4MjMzN2IzZWE5OSJ9"
                frameborder="0" allowfullscreen="true" target="blank"></iframe>


             

        </div>
    </form>
</body>
</html>
