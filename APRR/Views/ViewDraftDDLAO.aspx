<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewDraftDDLAO.aspx.cs" Inherits="APRR.Views.ViewDraftDDLAO" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-group {
            position: relative;
        }
        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }
        .outerCon{
    overflow:hidden;
}
 *::-webkit-scrollbar {
                max-width: 100vw;
                overflow-x: scroll;
                position: relative;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }


            *::-webkit-scrollbar-track {
                background: #ffffff;
            }

            *::-webkit-scrollbar-thumb {
                background-color: #808080;
                border-radius: 10px;
                border: 6px solid #ffffff;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }

        .outer-wrapper {
            overflow-x: auto;
        }
.outerCon iframe{
    width:inherit;
    height:inherit;
   overflow-x : hidden;
	overflow-y: scroll;
}

.outerCon iframe::-webkit-scrollbar {
 display: none;
}
.icon{
display: none;
}
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/
        .pnform{
            height:480px !important;
        }
        .viewbtn .form-control{
            margin-bottom:5px !important;
        }
        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/
        #ContentPlaceHolder1_txtremarks {
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
        }
        /*body {
            height: 100vh;
        }*/
        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 20px;
        }

        #ContentPlaceHolder1_grd1 thead th {
            padding: 15px !important;
        }

        .hl {
            color: #fff !important;
            font-weight: bold !important;
            background: #ff7600;
            border-color: #ff7600;
            background-color:#ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }
       .normaltable {
            background-color:#2c587e !important;
            color:white !important;
            text-align:center !important;
        }
        #ContentPlaceHolder1_grdstatus tbody tr:first-child,
        #ContentPlaceHolder1_grdstatus tbody tr:first-child:hover th {
            background: #2c587e !important;
            color: #fff;

        }
        /*#ContentPlaceHolder1_grdstatus tbody tr:nth-child(even),
        #ContentPlaceHolder1_grdstatus tbody tr:nth-child(even):hover th {
            background: #f9f9f9 !important;
        }*/
        
        #ContentPlaceHolder1_ddlforwardto {
            float: left;
            width: 70%;
        }
        .btn-primary {
            background: #245076 !important;
            border-color:  #245076 !important;
        }
        .btn-success {
            background: #309330 !important;
            border-color:  #309330 !important;
        }
        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }
        textarea{
            height:25em;
        }
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
     <asp:HiddenField ID="hfSignEnable" runat="server"/>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             
            
    <asp:Panel ID="pnlform" runat="server" >
        
        <div class="container-fluid" style="padding:0px">
                        <div class="registrationform">  
                            <div class="">
                               
                                <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;margin-bottom:5px">
                                       <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>
                                        
                                          <div class="row nomar">
                                        <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                   <label class="formlabel">Project Name:</label>
                                                 <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                                </asp:DropDownList></div>
                                            </div>
                                        <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                 <label class="formlabel">Requisition No.:</label>
                                            <asp:DropDownList ID="ddlappno" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlapp_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                            </div>
                                         </div>

                                              <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                 <label class="formlabel">PN ID's:</label>
                                            <asp:DropDownList ID="ddlpns" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlpns_SelectedIndexChanged">
                                                    </asp:DropDownList>
                                            </div>
                                         </div>
                                              </div>
                                     
                                    </div>
                                </div>
                                    </div>
                                <div class="row">
                                <div class="col-md-6 mb-pdr" style="padding-right:0px">
                                     <asp:Panel ID="pnlgrid" runat="server" Visible="false">
                                    <div class="forms1 btn-font outer-wrapper pnform" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 5px;overflow-x:auto">

                                     
                                        
                                      
                                           <div class="">

                                            <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found" Width="100%"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover"
                                            HorizontalAlign="Center" OnPreRender="gvPNLAO_PreRender" style="margin-bottom:0px" OnRowDataBound="gvPNLAO_RowDataBound" OnRowCommand="gvPNLAO_RowCommand">

                                            <Columns>
                                                 
                                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" >
                                                    <ItemTemplate>
                                                        <span>
                                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                     <asp:TemplateField HeaderText="Status" >
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstatus"  Width="200px" runat="server"  ></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                     

                                                <asp:TemplateField HeaderText="PN ID" >
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNId" runat="server" Width="120px"  Text='<%#Eval("PNID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                               
                                           
                                                   <asp:TemplateField HeaderText="View / Download PN">
                                                            <ItemTemplate>

                                                                <table>
                                                                    <tr>
                                                                        <td>
                                                                            
                                                                <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("COL_PN_Approval_FilePath") %>' />
                                                                <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download PN"></asp:HyperLink>
                                            
                                                                        </td>
                                                                        <td>
                                                                            <asp:HiddenField ID="hdnpathtelugu" runat="server" Value='<%#Eval("TeluguPNfinalpath") %>' />
                                                                            <asp:HyperLink ID="hypnlinktelugu" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Telugu"></asp:HyperLink>


                                                                        </td>
                                                                    </tr>
                                                                </table>
<%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                   <asp:TemplateField HeaderText="DD" >
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDDId" runat="server" Width="120px"  Text='<%#Eval("DDID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                     
                                           
                                                <asp:TemplateField HeaderText="View / Download DD" ItemStyle-HorizontalAlign="Center" >
                                                    <ItemTemplate>
                                                            <table>
                                                                    <tr>
                                                                        <td>
                                                                           <asp:HiddenField ID="hdnddpath" runat="server" Value='<%#Eval("DD_FilePath") %>'/>
                                                                        <asp:HyperLink ID="hyddlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="English"></asp:HyperLink>
                                                                        </td>
                                                                        <td>
                                                                            <asp:HiddenField ID="hdnddpathtelugu" runat="server" Value='<%#Eval("TeluguDDdraftpath") %>' />
                                                                            <asp:HyperLink ID="hyddlinktelugu" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Telugu"></asp:HyperLink>


                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                     
                                                        <%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                   <asp:TemplateField HeaderText="Remarks" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                           <asp:HiddenField ID="hdnflag" runat="server" Value='<%#Eval("LAO_DD_Draft_Flag") %>' />
                                                        <asp:LinkButton ID="lnkviewadd" runat="server" CssClass="btn btn-primary" CommandName="ViewPN" CommandArgument='<%# Eval("DDID") %>'></asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                              
                                                   <asp:Panel ID="pnlupload" runat="server" Visible="false">
                                                        
                                             <div class="row" style="margin-top:10px">
                                           <div class="col-md-10">
                                            <div class="form-group viewbtn">
                                                <label class="formlabel">Sub Division Record <span style="color:red">*</span>:</label>
                                                <asp:HyperLink ID="hysubdivision" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" >View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_subdivision" runat="server" CssClass="form-control"  width="300px" />
                                              
                                            </div>
                                              
                                        </div>
                                           <div class="col-md-10">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">15(2) Notice<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hynotice" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_notice" runat="server" CssClass="form-control"  width="300px" />
                                            </div>
                                           </div>
                                           <div class="col-md-10">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">15(2) Remarks<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyremarks" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_Remarks" runat="server" CssClass="form-control" width="300px" />
                                            </div>
                                           </div>
                                           <div class="col-md-10">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">15(2) Decision<span style="color:red">*</span>:</label>
                                                        <asp:HyperLink ID="hydecision" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_Decision" runat="server" CssClass="form-control" width="300px" />
                                            </div>
                                           </div>
                                                 <div id="divother" runat="server" >
                                                        <div class="col-md-10">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">If Others</label>
                                                       <asp:HyperLink ID="hyother" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                      <asp:TextBox ID="txtothersupload" runat="server" CssClass="form-control" width="300px" ></asp:TextBox>                                                
                                            </div>
                                           </div>
                                           <div class="col-md-10">
                                                  <div class="form-group">
                                                      <label class="formlabel" style="visibility: hidden;">If Others</label>
                                                      
                                                      <asp:FileUpload ID="file_Others" runat="server"  CssClass="form-control" width="300px" />
                                                </div>
                                            </div>
                                                 </div>
                                        
                                        </div>
                                                         </asp:Panel>
                                        </div>
                                      
                                    </div>
                                            </asp:Panel>
                                
                                         
                                  
                                </div>
                                <div class="col-md-6">
                                       <asp:HiddenField ID="hfuserid" runat="server" />
                                     <asp:HiddenField ID="hfddid" runat="server" />
                                    
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1 pnform" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                  
                                            <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                       
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                          
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                         
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden;height:300px"  seamless="seamless"></iframe>--%>
                                          <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px;max-height: 760px;overflow: auto; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;height:417px;" >
                                <br />
                       
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                              

                                        </div>
                                               
                                        
                            </div>
                                        <div class="row">
                               
                                   
                                      
                                           <div class="col-md-4"> 
                                                  
                                            
                                            </div>
                                          <div class="col-md-12">
                                              <div style="margin:auto;margin-top:15px">
                                                  
                                                     
                                                      
                                                   
                                                       <div>
                                                        <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" style="float:right;"
                                                 OnClick="lnkback_Click"></asp:LinkButton>  
                                                           <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none;margin-right:15px;float:right"></asp:Button>
                                              <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward DD to Collector" style="display:none;float:right;margin-right:15px"/>
                                                            
                                             </div>
                                                   
                                                      
                                                     <asp:HiddenField ID="hdnstatus" runat="server" />
                                                      <asp:HiddenField ID="hdnregid" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                                                  <asp:HiddenField ID="hdnsplflag" runat="server" />
                                                  </div>
                                          </div>
                                              
                                           
                                     
                                  
                             
                                  </div>
                                    </asp:Panel>
                                    
                        </div>
                     
                    </div>
                            </div>   
                           
                              
                           <!-- <div class="row">
                                <div class="col-md-4"></div>
                                <div class="col-md-8">
                                    <div style="margin: auto; float: right">
                                        <h5 style="margin-top: 10px; float: left; margin-right: 10px">
                                            <asp:Label ID="lblstatus" runat="server" ForeColor="Green" Visible="false">Approved</asp:Label>

                                        </h5>
                                    </div>
                                </div>
                            </div>-->
            </div>
              <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
               
    </asp:Panel>
                 
        </ContentTemplate>
        <Triggers>
            
            <asp:PostBackTrigger ControlID="ddlappno" />
             <asp:PostBackTrigger ControlID="ddlProjectName" />
             <asp:PostBackTrigger ControlID="btnaccept" />
         <asp:PostBackTrigger ControlID="lnkaddnotes" />
              <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="lnkviewpdf" />
         <asp:PostBackTrigger ControlID="ddlpns" />
             <asp:PostBackTrigger ControlID="gvPNLAO" />
        </Triggers>
    </asp:UpdatePanel>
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
                     <asp:HiddenField ID="hdntokentype" runat="server" />
                        <asp:HiddenField ID="hdnKeyID" runat="server" />
                        <asp:HiddenField ID="hdnbtntype" runat="server" />
  <label id="lblTokenID" style="display:none" ></label>
                        <asp:HiddenField ID="hdntokenID" runat="server" />
        <div class="form-group">
            <label for="tokenPassword">Password</label>
            <input type="password" class="form-control" id="tokenPassword" placeholder="Password">
        </div>
  

        <div class="form-group">
               
             <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callSign();" value="Sign" />
             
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
     <script src="CustomJS/ValidateToken.js"></script>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
            $(function () {
                $("#btnforward").click(function () {

             var file_subdivision = document.getElementById('<%= file_subdivision.ClientID %>');
             if (file_subdivision.value == "" || file_subdivision.value == null) {
                Message('Error', 'Please Upload Sub Division Rescored', 'error');
                document.getElementById('<%= file_subdivision.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_subdivision != null && file_subdivision.files != null && file_subdivision.files.length > 0 && typeof (file_subdivision.files) != undefined) {
                if (file_subdivision.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }

                    var file_notice = document.getElementById('<%= file_notice.ClientID %>');
                    if (file_notice.value == "" || file_notice.value == null) {
                        Message('Error', 'Please Upload 15(2) Notice', 'error');
                document.getElementById('<%= file_notice.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                    else if (file_notice != null && file_notice.files != null && file_notice.files.length > 0 && typeof (file_notice.files) != undefined) {
                        if (file_notice.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }

                    var file_Remarks = document.getElementById('<%= file_Remarks.ClientID %>');
                    if (file_Remarks.value == "" || file_Remarks.value == null) {
                        Message('Error', 'Please Upload 15(2) Remarks', 'error');
                document.getElementById('<%= file_Remarks.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                    else if (file_Remarks != null && file_Remarks.files != null && file_Remarks.files.length > 0 && typeof (file_Remarks.files) != undefined) {
                        if (file_Remarks.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }
                    var file_Decision = document.getElementById('<%= file_Decision.ClientID %>');
                    if (file_Decision.value == "" || file_Decision.value == null) {
                        Message('Error', 'Please Upload 15(2) Decision', 'error');
                document.getElementById('<%= file_Decision.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                    else if (file_Decision != null && file_Decision.files != null && file_Decision.files.length > 0 && typeof (file_Decision.files) != undefined) {
                        if (file_Decision.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                    }
                    if (document.getElementById('<%= txtothersupload.ClientID %>').value !== "") {
                        var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                        var other = document.getElementById('<%= txtothersupload.ClientID %>').value;
                        if (file_Others.value == "" || file_Others.value == null) {
                            Message('Error', 'Please Upload ' + other + '', 'error');
                            document.getElementById('<%= file_Others.ClientID %>').focus();
                            e.preventDefault();
                            return false;
                        }
                        else if (file_Others != null && file_Others.files != null && file_Others.files.length > 0 && typeof (file_Others.files) != undefined) {
                            if (file_Others.files[0].type != "application/pdf") {
                                Message('Error', 'Please Upload Document file .pdf file only', 'error');
                                e.preventDefault();
                                return false;
                            }
                        }
                    }
                    var file_Others = document.getElementById('<%= file_Others.ClientID %>');
                    if (file_Others.value !== "") {
                       if (document.getElementById('<%= txtothersupload.ClientID %>').value == "") {
                         Message('Error', 'Please Enter if Others', 'error');
                            document.getElementById('<%= txtothersupload.ClientID %>').focus();
                         return false;
                         }
                }
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
               <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want '+$(this).val(),
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                     
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                           $('#tokenPassword').val('');
                           callListCHProvider();
                           //callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnaccept]").click();
                       }
                     
                   }
               })
              
           });
                  $("#btnclarify").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
                 }
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want to Approve',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                           $('#tokenPassword').val('');
                           callListCHProvider();
                           //callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "R";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnreject]").click();
                       }
                     
                   }
               })
              
                  });
                $("#btnlao").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
                 }
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want Forward to LAO',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                     
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                           $('#tokenPassword').val('');
                           callListCHProvider();
                           //callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "L";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnfowardLAO]").click();
                       }
                     
                   }
               })
              
           });
            });

  
   
     
    </script>
    <script>
        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
                if (document.getElementById('<%= hdnsplflag.ClientID %>').value=="Y") {
                    $("#btnforward").val("Sign & Forward DD to Special Collector");
                }
                else {
                    $("#btnforward").val("Sign & Forward DD to Collector");
                }

            }
            else {

                $("#btnforward").css("display", "none");
            }
        }
    </script>
</asp:Content>
