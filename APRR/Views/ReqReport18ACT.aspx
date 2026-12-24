<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ReqReport18ACT.aspx.cs" Inherits="APRR.Views.ReqReport18ACT" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />

    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading">Requisition Report </h5>

                <div class="row">
                    <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-6">
                        <label>&nbsp;&nbsp;&nbsp;&nbsp;</label>
                        <br />

                    </div>


                </div>

                <div class="row">
                    <div class="col-sm-6">
                    <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server" CssClass="btn btn-primary hl">View / Download</asp:HyperLink>

                    <asp:HyperLink ID="hlFormA1" Target="_blank" runat="server" CssClass="btn btn-primary hl">View / Download Form A1</asp:HyperLink>

                    <asp:HyperLink ID="hlFormA2" Target="_blank" runat="server" CssClass="btn btn-primary hl">View / Download Form A2</asp:HyperLink>
                        </div>
                </div>


            </div>
        </div>

    </section>


</asp:Content>
