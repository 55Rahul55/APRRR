<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ReadJsonAPI.aspx.cs" Inherits="APRR.Views.ReadJsonAPI" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .nomar {
         margin-top:50px;
        }
         
 
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="Container">
         <div class="container-fluid">
                <div class="col-md-12">
            <div class="row nomar">
             <div class="col-md-3">
                 <div class="row">
                        <asp:DropDownList ID="ddlSameList" runat="server" CssClass="form-control" Style="font-size: 16px" Width="180"></asp:DropDownList>
                    </div>
                 </div>
                </div>
            </div>
        </div>
   
    </div>
    <p>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" />
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,wght@0,400;0,500;0,700;1,400;1,500;1,700&display=swap" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Amatic+SC:wght@400;700&display=swap" rel="stylesheet" />
    

    </p>
</asp:Content>

