<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="SameApplication.aspx.cs" Inherits="APRR.Views.SameApplication" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
       <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
 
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
                      <label class="formlabel">Cattle Name<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlSameList" runat="server" CssClass="form-control" Style="font-size: 16px" Width="180">
                        </asp:DropDownList>
                    </div>
                 </div>
                </div>
            </div>
        </div>
   
    </div>
    
</asp:Content>
