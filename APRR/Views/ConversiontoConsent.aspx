<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ConversiontoConsent.aspx.cs" Inherits="APRR.Views.ConversiontoConsent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style type="text/css">
        /*.gvHeader table thead th:first-child {
            display: none;
        }

         .gvHeader table thead th:first-child {
            display: none;
        }*/

        .gvRow td:first-child {
            display: none;
        }
        .btn-data .col-md-7,.btn-data .col-sm-7 .btn-data .col-md-5 ,.btn-data .col-sm-5 {
            margin-bottom:10px !important;

        }
        .gvAltRow td:first-child {
            display: none;
        }
         .appentable>  tbody> tr:last-child {
           background-color: #074a86 !important; 
           color: white; 
           font-weight: bold
        }
    </style>
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }
      
        .total-border {
            border: 2px solid black;
            height: auto !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
            padding: 20px !important;
        }

        table {
            width: 100% !important;
            min-width: 100% !important;
        }
        #ContentPlaceHolder1_gvAgri1,
        #ContentPlaceHolder1_gvAgri1 * {
            width: 100% !important;
        }
        .table.pad-2 tr,
        .table.pad-2 td{
            padding: 2px !important;
        }

        @media print {
            .table.pad-2 tr,
            .table.pad-2 td{
                padding: 2px !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
     <asp:HiddenField ID="hfregid" runat="server" />
     <asp:HiddenField ID="hfappid" runat="server" />
    <asp:HiddenField ID="hdnidk" runat="server" />
     <asp:HiddenField ID="hfSignEnable" runat="server" />
       <asp:HiddenField ID="hdntokentype" runat="server" />
    
       <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">Consent Award </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>



                        <div class="row">
                             <div class="col-sm-3">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" >
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-3">
                        <label>Requisition No. <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                          <asp:HiddenField ID="hdnpnid" runat="server" />
                            <asp:HiddenField ID="hdndd" runat="server" />
                                 <div class="col-sm-3">
                                       <div id="divpn" runat="server" visible="false">
                        <label id="lblpn" runat="server">PN ID<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                            </div>
                  
                    <div class="col-sm-3">
                          <div id="divdd" runat="server" visible="false">
                        <label id="lbldd" runat="server">DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged" >
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <%--<asp:ListItem Value="20">20</asp:ListItem>
                            <asp:ListItem Value="21">21</asp:ListItem>
                            <asp:ListItem Value="22">22</asp:ListItem>--%>
                        </asp:DropDownList>
                    </div>
                     </div>
                        

                        </div>
                        <asp:Panel ID="pnlform" runat="server" Visible="false">

                      
                           <div class="row">
                               <div class="col-md-12">
 <h5 class="formmainheading">Agriculture</h5></div>

                    <div class="outer-wrapper">

                        
<div class="">
    <div class="table-responsive">
<asp:GridView ID="gvAgri1" runat="server" class="table table-bordered table-hover tbldatatable"
                                AutoGenerateColumns="false"  ShowHeaderWhenEmpty="true"
                               OnPreRender="gvAgri1_PreRender">

                             
                                <Columns>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <span>
                                              
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="70px"></ItemStyle>
                                    </asp:TemplateField>
                                      <asp:TemplateField HeaderText="Mandal">
                                    <ItemTemplate>
                                        <asp:Label ID="lblmandal" runat="server" Width="150" Text='<%#Eval("MandalName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Village">
                                    <ItemTemplate>
                                        <asp:Label ID="lblVillage" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                                                        <asp:TemplateField HeaderText="RSR Survey No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                        <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="170" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                       <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                 
                                    <asp:TemplateField HeaderText="Classification<br> of Land">
                                        <ItemTemplate>
                                           
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                       <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/Husband Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                        <asp:TemplateField HeaderText="North">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="East">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="West">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="South">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="No. of Trees">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="120" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No. of Structures">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                
                             
                                </Columns>
                                
                        
                            </asp:GridView>
        </div>
</div>

                   

                     

                        


                    </div>
                               </div>
                            
                            
    
                         <div class="row">
                             <div class="col-md-12">
                             <h5 class="formmainheading" style="margin-top:10px">Non-Agriculture</h5>
                                 </div>
                               <div class="out-wrapper">
                                   <div class="">
                                        <div class="table-responsive">
                                       <asp:GridView ID="gvNonAgri1" runat="server" ShowHeaderWhenEmpty="true" class="table table-bordered table-hover tbldatatable"
                        Width="100%" AutoGenerateColumns="false"  OnPreRender="gvNonAgri1_PreRender">
                        <Columns>
                               <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <span>
                                                <%--asp:Label ID="lblSNo" runat="server" Width="50" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Mandal">
                                    <ItemTemplate>
                                        <asp:Label ID="lblmandal" runat="server" Width="150" Text='<%#Eval("MandalName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Village">
                                    <ItemTemplate>
                                        <asp:Label ID="lblVillage" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               <asp:TemplateField HeaderText="RSR Survey No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Total Extent in Acres">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="170" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
      <asp:TemplateField HeaderText="Name of the Pattadar">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/Husband Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                               <asp:TemplateField HeaderText="North">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="East">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="West">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="South">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="No. of Trees">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="120" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No. of Structures">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                            
                        </Columns>
                       
                    </asp:GridView>
                                            </div>
                                   </div>
                                   
                               </div>
                             </div>

                            <div id="divnonagritotal" style="display:none">
                                <div class="row">
                                 <div class="col-md-12 text-center">
 <h6 >Total Area under requisition(in Acres) : &nbsp;&nbsp;<span style="color:#003f6f"><strong><asp:Label ID="lblnonagritotal" runat="server"></asp:Label></strong>  </span></h6>  </div>
                            </div>
                            </div>
                            
                            <div class="row btn-data">
                                 <div id="divdetagri" runat="server" style="display:none" class="col-sm-6">
                                <div >
                                      <div class="col-sm-12">
                                          <div class="row">
                                              <div class="col-sm-7">
                        <label>Detailed Project Report (AgriCulture) </label>
                                                  </div>
                                              <div class="col-sm-5">
                      <asp:HyperLink ID="hlagridpr" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> 
                   </div>
                                                   </div>
                                          </div>
                                </div>
                                     </div>
                                
                                 <div class="col-sm-6" id="divdetnonagri" runat="server" style="display:none">
                               <div >
                                    <div class="col-sm-12">
                                        <div class="row">
                                        <div class="col-sm-7">
                        <label>Detailed Project Report (Non AgriCulture) </label>
                                            </div>
                                        <div class="col-sm-5">
                    <asp:HyperLink ID="hlnonagridpr" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> 
                    </div>
                                        </div>
                                        </div>
                               </div>
                                   </div>  
                                
                                <div class="col-sm-6" id="divCombinedagri" runat="server" style="display: none">
                                    <div class="col-sm-12">
                                        <div class="row">
                                            <div class="col-sm-7">
                                            <label>Combined Sketch (AgriCulture) </label>
                                                
                                            </div>
                                            <div class="col-sm-5">
                                            <asp:HyperLink ID="hlagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                        </div>
                                            </div>
                                    </div>
                                </div>
                                
                                 <div class="col-sm-6" id="divCombinednonagri" runat="server" style="display:none">
                                 
                                <div class="col-sm-12">
                                    <div class="row">
                                        <div class="col-sm-7">
                        <label>Combined Sketch (Non AgriCulture) </label>
                                            </div>
                                        <div class="col-sm-5">
                     <asp:HyperLink ID="hlnonagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> 
                    </div>
                                        </div>
                                     </div>
                                     </div>
                                
                                 <div class="col-sm-6" id="divreqdoc" runat="server" style="display:none">
                                <div class="col-sm-12">
                                <div class="row">
                                    <div class="col-sm-7">
                        <label>Requisition Report </label>
                                        </div>
                                    <div class="col-sm-5">
                      <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server" CssClass="btn btn-primary hl" >View / Download</asp:HyperLink> 
                    </div>
                                    </div>
                                    </div>
                                     </div>
                                
                                 <div class="col-sm-6" id="divPNdoc" runat="server" style="display:none">
                                <div class="col-sm-12">
                                <div class="row">
                                    <div class="col-sm-7">
                        <label>PN Document </label>
                                        </div>
                                    <div class="col-sm-5">
                      <asp:HyperLink ID="hypn" Target="_blank" runat="server" CssClass="btn btn-primary hl" >View / Download</asp:HyperLink> 
                    </div>
                                    </div>
                                     </div>
                                     </div>
                                
                                 <div class="col-sm-6">
                                  <div id="divDDdoc" runat="server" style="display:none">
                                      <div class="col-md-12">
                                <div class="row">
                                    <div class="col-sm-7">
                        <label>DD Document </label>
                                        </div>
                                    <div class="col-sm-5">
                      <asp:HyperLink ID="hydd" Target="_blank" runat="server" CssClass="btn btn-primary hl" >View / Download</asp:HyperLink> 
                    </div>
                                    </div>
                             </div>        </div>
                                     </div>
                            </div>
                               <div class="row">
                            <div style="text-align:right;margin-top:10px" >
                                <input id="btnclarify" type="button" class="btn btn-success"  value="Proceed for Consent Award" style="margin-right:15px;"/>
                               <%--<asp:LinkButton ID="lnkGenerate" runat="server" class="btn btn-success" Text="Generate PN" OnClientClick="return Validateagrinonagri(this);" Visible="false" data-loading-text="<i class='fa fa-circle-o-notch fa-spin'></i> Processing Order"></asp:LinkButton>--%>
                                    <asp:Button ID="Button1" runat="server" class="btn btn-danger" Text="Clear"  OnClick="Button1_Click"   /> 
                                 <asp:Button ID="btnreject" runat="server" CssClass="btn btn-success" Text="Convert to Consent" OnClick="btnGenerate_Click" style="display:none"/>
                               <asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server"  Visible="false" >View / Download</asp:HyperLink>
                               
                           
                                <asp:HiddenField ID="hdnurl" runat="server" />

                            </div>
                        </div>
                
          </asp:Panel>
                    </ContentTemplate>

                    <Triggers>
                         <asp:PostBackTrigger ControlID="ddlReqNo" />
                          <asp:PostBackTrigger ControlID="ddlReqNo" />
                          <asp:PostBackTrigger ControlID="ddlPN" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                         <asp:PostBackTrigger ControlID="Button1" />
                        <asp:PostBackTrigger ControlID="btnreject" />

                    </Triggers>
                </asp:UpdatePanel>
            
             

                
            </div>
        </div>
           <div class="modal fade" id="TokenLoomPopUp" tabindex="-1" role="dialog" aria-labelledby="memberModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5>Token Validation</h5>
                        <button type="button" class="btn btn-danger" data-bs-dismiss="modal" aria-label="Close" id="popup3">
                            <span aria-hidden="true">X</span>
                        </button>
                    </div>
                    <div class="modal-body">
           <div class="form-group" style="display:none" >
            <label for="ddlTokens">Tokens</label>
            <div class="input-group mb-3">
                <select class="form-control" id="ddlTokens">
                   <option >Select Device</option>
                </select>
                <%--<div class="input-group-append">
                    <button class="btn btn-outline-secondary" type="button" runat="server" id="Button2" onclick="callListCHProvider();">Refresh</button>
                </div>--%>
            </div>
        </div>
                     <asp:HiddenField ID="HiddenField1" runat="server" />
                        <asp:HiddenField ID="hdnKeyID" runat="server" />
                        <asp:HiddenField ID="hdnbtntype" runat="server" />
                          <asp:HiddenField ID="hdnpdfsigndata" runat="server" />
  <label id="lblTokenID" style="display:none" ></label>
                        <asp:HiddenField ID="hdntokenID" runat="server" />
        <div class="form-group">
            <label for="tokenPassword">Password</label>
            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
        </div>
  

        <div id="divdata"  class="form-group" style="display:none">
               
             <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callSign();" value="Sign" />
             
        </div>
                        
        <div id="divdatapdf"  class="form-group" style="display:none">
               
             <input id="btnsignmodelpdf" type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callpdfSign();" value="Sign" />
             
        </div>
        <div class="form-group" id="sdContainer" style="display: none;">
            <label for="signedData">Signed Data</label>
            <textarea class="form-control" id="signedData"></textarea>
            <asp:HiddenField ID="hdnUserData" runat="server" />
            <button class="form-control btn-dark" onclick="copyFunction('#signedData');">Copy Signed Data</button>
        </div>
        <div class="form-group" id="sdPdfContainer" style="display: none;">
            <label for="signedData">Signed Data</label>
              <asp:HiddenField ID="hdnsignedData" runat="server" />
        </div>
      
                    </div>

                </div>
            </div>
        </div>
    </section>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
    $("#btnclarify").click(function () {
          
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want to '+$(this).val(),
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                     
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                           $('#tokenPassword').val('');
                           callListCHProvider();
                           $("#divdata").css("display", "none");
                           $("#divdatapdf").css("display", "block");
                           //callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "R";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnreject]").click();
                       }
                    
                     
                   }
               })
              
                  });
    </script>
</asp:Content>
