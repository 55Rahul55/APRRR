<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Form.aspx.cs" Inherits="APRR.Views.Form" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>

    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div>
            <asp:DropDownList ID="ddlServer" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlServer_SelectedIndexChanged">
                <asp:ListItem Text="Select Server" Value="0"></asp:ListItem>
                <asp:ListItem Text="57" Value="57"></asp:ListItem>
                <asp:ListItem Text="119" Value="119"></asp:ListItem>
                <asp:ListItem Text="118" Value="118"></asp:ListItem>
            </asp:DropDownList>

            &nbsp;&nbsp;
          &nbsp;&nbsp;

    <asp:FileUpload ID="fup" runat="server" />
            &nbsp;
        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
            &nbsp;&nbsp;
        <asp:Label ID="lbl" runat="server"></asp:Label>

            <asp:TextBox ID="txtName" runat="server" Visible="false" AutoPostBack="true" AutoComplete="off" OnTextChanged="txtName_TextChanged"></asp:TextBox>
        </div>




        <div runat="server" id="divHide" visible="false">


            <div>
                <asp:DropDownList ID="ddlDownload" runat="server">
                    <asp:ListItem Text="Select File" Value="0"></asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />
            </div>
        </div>

    </form>
</body>
</html>
