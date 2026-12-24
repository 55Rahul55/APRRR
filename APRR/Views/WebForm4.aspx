<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm4.aspx.cs" Inherits="APRR.Views.WebForm4" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />

    <script src="../assets/assets/js/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <link href="../assets/css/latest-style.css" rel="stylesheet" />
    <script type="text/javascript">
        $(function () {
            $("#buttonAdd").bind("click", function () {
                var div = $("<div />");
                div.html(GenerateTextbox(""));
                $("#TextBoxContainer").append(div);
            });
            $("#buttonGet").bind("click", function () {
                var values = "";
                $("input[name=CreateTextbox]").each(function () {
                    values += $(this).val() + "\n";
                });
                alert(values);
            });
            $("body").on("click", ".remove", function () {
                $(this).closest("div").remove();
            });
        });
        function GenerateTextbox(value) {
            //return '<input name = "CreateTextbox" type="text" value = "' + value + '" id = Textbox_"' + value + '" /> ' +
            //        '<input type="button" value="Remove" class="remove" />'
            return '<table id="tbl1"><tr><th>S.NO</th></tr><tr><th>S.NO</th></tr><tr><th>S.NO</th></tr><tr><th>S.NO</th></tr><tr><th>S.NO</th></tr>'
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <input id="buttonAdd" type="button" value="Click here to Add Textbox" />

            <div id="TextBoxContainer">
                <!--Textboxes will be added here -->
                <table id="tbl1">
                    <thead>
                        <tr>
                        </tr>
                         <tr>
                        </tr>
                         <tr>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>

                        </tr>
                    </tbody>

                </table>
            </div>

            <input id="buttonGet" type="button" value="Show Values" />
        </div>
    </form>
</body>
</html>
