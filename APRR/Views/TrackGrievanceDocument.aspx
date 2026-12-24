<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TrackGrievanceDocument.aspx.cs" Inherits="APRR.Views.TrackGrievanceDocument" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management (e-LARRM)</title>
    <style type="text/css">
        table, th, td {
            border: 0px solid black;
            border-collapse: collapse;
        }
        .table thead tr th {
        }

        th {
            background-color: white;
            font-weight: normal;
        }
       

        .table {
            margin-bottom: 0px;
        }

       
        .Increase {
            width: 50px;
        }
        /*second table*/
     

       
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
        </asp:ScriptManager>

        <div>
            <iframe id="iframe1" runat="server" aria-controls="nodownload" width="100%" height="700px"></iframe>
        </div>
                      
    </form>
</body>
</html>
