<%@ Page Title="ESign" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="DigSign.aspx.cs" Inherits="APRR.Views.DigSign" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="CustomJS/jquery-3.4.1.js"></script>
    <script src="CustomJS/OwneSign.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="padding:5%">
         

        <button type="button" class="btn btn-info btn-lg" data-toggle="modal" data-target="#esignModal" style="display: none" id="btnErrorPopup"></button>
        <div id="esignModal" class="modal fade modal-error" role="dialog">
            <div class="modal-dialog">

                <!-- Modal content-->
                <div class="modal-content">
                    <div class="modal-header" id="errorHeader">
                        <h5 class="modal-title" id="errorTitle"><i class="fas fa-exclamation-triangle"></i>Error</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close" id="closeError" onclick='return getSetFocus();setGetFocus();'>
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-sm-1">
                            </div>
                            <div class="col-sm-10">
                                <span id="errorMessage"></span>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>
        <div class="form-group">
            <label for="ddlTokens">Tokens</label>
            <div class="input-group mb-3">
                <select class="form-control" id="ddlTokens">
                    <option selected>Select Device</option>
                </select>
                <div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="btnRefreshtoken" onclick="callListCHProvider();">Refresh</button>
                </div>
            </div>
        </div>
        <div class="form-group">
            <label for="ddlCert">Certificates  </label>
            <select class="form-control" id="ddlCert">
                <option selected>Select Certificate</option>
            </select>
        </div>
        <div class="form-group">
            <label for="tokenPassword">Password</label>
            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
        </div>
         <div id="dataSigningContainer">
            <div class="form-group">
                <label for="ddlDataType">Data Type</label>
                <select class="form-control" id="ddlDataType">
                    <option value="TextPKCS7">TextPKCS7</option>
                    
                </select>
            </div>
        </div>
        
        <div class="form-group">
            <input type="button" class="form-control btn btn-primary" onclick="callSign();" value="Sign" />
        </div>
         <div class="form-group" id="sdContainer" style="display: none;">
            <label for="signedData">Signed Data</label>
            <textarea class="form-control" id="signedData"></textarea>
        </div>
        <div id="divLoading">
        </div>
    </div>
</asp:Content>
