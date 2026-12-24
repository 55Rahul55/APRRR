<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DocumentView.aspx.cs" Inherits="APRR.Views.DocumentView" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <script src="../Plugins/jQuery/jQuery.min.js"></script>
    <style>
        button#download{
            display:none;
        }
    </style>
    <script>
        //jQuery('iframe').load(function () {
        //    jQuery('iframe').contents().find("#toolbarViewerRight").hide();
        //});

        //$(document).ready(function () {

        //    $("#icon").hide();
        //    $("#maskedImage").hide();
        //});

    </script>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    <iframe src="Document.aspx" aria-controls="nodownload" width="100%" height="700px"></iframe>
    </div>
    </form>
</body>
</html>
