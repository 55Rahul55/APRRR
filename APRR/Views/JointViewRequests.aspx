<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="JointViewRequests.aspx.cs" Inherits="APRR.Views.JointViewRequests" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
  
      <style>
          .aspNetDisabled{
              background:#a4c1ed!important;
              cursor:default!important;
              pointer-events:none!important;
              border: 1px solid #a4c1ed!important;
          }
          #ContentPlaceHolder1_hlDocumentView {
             color: blue !important;
             margin-top:10px !important;
          }
          
          #ContentPlaceHolder1_pnlform {
            width: 100% !important;
          }
          .registrationform {
            margin-top: 0px !important;
            padding: 20px;
          }
          #ContentPlaceHolder1_grd1 thead th {
            padding: 15px !important;
          }
          #ContentPlaceHolder1_hlDocumentView {
            color: #fff !important;
            font-weight: bold !important;
           
          }
          
               .outerCon{
    overflow:hidden;
 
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
       #ContentPlaceHolder1_txtremarks {
            height: 325px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:0px;
        }
       
         .outerCon textarea{background:#cbffe7;}
        .outerCon textarea:focus{background:#cbffe7 !important;}
        @media(max-width:480px){
            .lnk{width:100% !important;}
        }

@media(max-width:986px){
            .dataTables_wrapper{margin-bottom:20px  !important;}
        }
        .card.card-img-holder {
    position: relative;
}
        .bg-gradient-primary {
    background: -webkit-gradient(linear, left top, right top, from(#da8cff), to(#9a55ff)) !important;
    background: linear-gradient(to right, #da8cff, #9a55ff) !important;
}
        .card {
  position: relative;
  display: -webkit-box;
  display: -ms-flexbox;
  display: flex;
  -webkit-box-orient: vertical;
  -webkit-box-direction: normal;
  -ms-flex-direction: column;
  flex-direction: column;
  min-width: 0;
  word-wrap: break-word;
  background-color: #fff;
  background-clip: border-box;
  /*border: 1px solid rgba(0, 0, 0, 0.125);*/
  border-radius: 0.3125rem; 
  padding: 0px !important;
}

.card .card-body {
    padding: 0.8rem 0.8rem;
}
.card-body {
    -webkit-box-flex: 1;
    -ms-flex: 1 1 auto;
    flex: 1 1 auto;
    min-height: 1px;
    padding: 1.25rem;
}
.card.card-img-holder .card-img-absolute {
    position: absolute;
    top: 0;
    right: 0;
    height: 100%;
}
      </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             <asp:HiddenField ID="hfSignEnable" runat="server"/>
             <asp:Panel ID="pnlgrid" runat="server">
                    <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
   
        <div class="">
            
            <div class="row" style="margin-top: 10px;">
                
            <div class="d-flex justify-content-between align-items-center">
                 <asp:LinkButton ID="lnktotal" runat="server"  OnClick="lnktotal_Click" Width="205px" CssClass="lnk"> 
                <div class="card text-white mb-3 text-center p-2  card_one bg-gradient-info">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-user"></i> Requests from Superintendent, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lbltotal" runat="server"></asp:Label>
                        </div>
                    </div>                    
                </div>
                     </asp:LinkButton>
                <asp:LinkButton ID="lnknotviewed" runat="server"  OnClick="lnknotviewed_Click"  Width="200px" CssClass="lnk"> 
                <div class="card text-white bg-gradient-primary mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-eye-slash"></i> Not Viewed
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblnotviewed" runat="server"></asp:Label>
                        </div>
                   </div>
                </div>
                    </asp:LinkButton>
                <asp:LinkButton ID="lnkopened" runat="server"  OnClick="lnkopened_Click"  Width="200px" CssClass="lnk"> 
                <div class="card text-white bg-inform mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-eye"></i> Opened
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblopened" runat="server"></asp:Label>
                            </div>
                        </div>
                </div>
                    </asp:LinkButton>
                
                <asp:LinkButton ID="lnkapproved" runat="server" OnClick="lnkapproved_Click"  Width="200px" CssClass="lnk"> 
                <div class="card text-white bg-gradient-success mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-check-circle"></i> Forwarded to Commissioner, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblapproved" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                    </asp:LinkButton>
                <asp:LinkButton ID="lnkrejected" runat="server"  OnClick="lnkrejected_Click"  Width="200px" CssClass="lnk">
                <div class="card text-white bg-gradient-danger mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-times-circle"></i> Returned to Superintendent, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblrejected" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                     </asp:LinkButton>
                   <asp:LinkButton ID="lnkcomm" runat="server"  OnClick="lnkcomm_Click"  Width="200px" CssClass="lnk">
                <div class="card text-white bg-dark mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-times-circle"></i> Returned from Commissioner, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblcomm" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                     </asp:LinkButton>
            </div>
                </div>
            
        </div>
          <div>
        <div class="row" style="margin: 0px;">
              <asp:HiddenField ID="hfuserid" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>
            <div style="width:100%;background: #fff;box-shadow: 0px 9px 19px #a39f9f; border-top:5px solid #384b8f; padding:10px" class="table-top">
               <asp:GridView ID="grd1" ShowHeaderWhenEmpty="true" runat="server"  Width="100%" AutoPostBack="true"
                                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                        HorizontalAlign="Center" OnPreRender="grd1_PreRender" Font-Bold="True" OnRowCommand="grd1_RowCommand" OnRowDataBound="grd1_RowDataBound">
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No." HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                  
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Project Name">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblbenid" runat="server" Text='<%# Eval("Project_Name") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Agency Name">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblbenname" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Department Type">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblfatherspousename" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Department Category" HeaderStyle-Width="200px">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblpattatype" runat="server" Text='<%# Eval("CategoryName") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Status">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status_Name") %>' />
                                                     <asp:HiddenField ID="hdnstatus" runat="server" Value='<%# Eval("StatusID") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                      
                                             <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("Registration_ID") %>'  CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                          
                                           
                                        </Columns>
                                    </asp:GridView>
                </div>
           </div>
              </div>

    
          </asp:Panel>
             <div>
              
    <asp:Panel ID="pnlform" runat="server" Visible="false">
        
        <div>
                        <div class="registrationform">                            
                            <div class="row">
                                  <div class="col-md-6">
                                <div class="forms1 tb-align" style="border: 2px solid #2c587e; border-radius: 5px;">
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                    <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>

                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel st">Name of the Project:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lblprojectName" runat="server"></asp:Label></label>

                                        </div>
                                        <div class="col-md-3 f1bg"><label class="formlabel">Name of the Agency/Department:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lblAgentname" runat="server"  MaxLength="75"></asp:Label></label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel">Name of the Department:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lbldepttype" runat="server"  >
                                            </asp:Label></label></div>
                                        <div class="col-md-3 f1bg"><label class="formlabel st">Department Category:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lbldeptcatg" runat="server" >
                                            </asp:Label></label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel">Name of the Authorized Person:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lblName" runat="server" ></asp:Label></label></div>
                                        <div class="col-md-3 f1bg"><label class="formlabel st">Designation:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lblDesig" runat="server" ></asp:Label></label></div>
                                    </div>

                                    
                                        <%--<h6 class="text-left formmainheading" style="margin: 0px;">Project Address & Contact Details</h6>--%>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">D.No/Street/Land mark  :</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <label class="formlabel st"> <asp:Label ID="lblstreet" runat="server"  ></asp:Label></label>
                                            </div>
                                            <div class="col-md-3 f1bg"><label class="formlabel st">Email-ID  :</label></div>
                                            <div class="col-md-3 f2bg">
                                                <label class="formlabel"><asp:Label ID="lblemail" runat="server"  ></asp:Label></label>
                                            </div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Village/Town  :</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                               <label class="formlabel"> <asp:Label ID="lblvillage" runat="server" ></asp:Label></label>
                                            </div>
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Mobile Number  :</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                               <label class="formlabel"> <asp:Label ID="lblmobile" runat="server"  ></asp:Label></label>
                                            </div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg"><label class="formlabel">Mandal  :</label></div>
                                            <div class="col-md-3 f2bg"><label class="formlabel"><asp:Label ID="lblmandal" runat="server" ></asp:Label></label></div>
                                            <div class="col-md-3 f1bg"><label class="formlabel">District  :</label></div>
                                            <div class="col-md-3 f2bg"><label class="formlabel"><asp:Label ID="lbldistrict" runat="server"  ></asp:Label></label></div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg"><label class="formlabel">State  :</label></div>
                                            <div class="col-md-3 f2bg"> <label class="formlabel"><asp:Label ID="lblstate" runat="server"  ></asp:Label></label></div>
                                            <div class="col-md-3 f1bg"> <label class="formlabel">Pincode  :</label></div>
                                            <div class="col-md-3 f2bg"><label class="formlabel"><asp:Label ID="lblpincode" runat="server"  ></asp:Label></label></div>
                                        </div>
                                
                                    <div class="row">
                                        <div class="col-md-12">

                                        </div>
                                    </div>
                                        <div class="row" style="margin: 0px;">                                       

                                        <div class="col-xs-12 col-sm-6">
                                         
                                        </div>

                                        <div class="col-xs-12 col-sm-6">
                                            
                                        </div>
                                            <br />
                                            <br />
                                        <div class="col-md-12 color-bg">
                                            <div class="row">
                                                <div class="col-md-1"></div>
                                                <div class="col-md-5 d-flex align-items-center">
                                            <h6 class="text-center" style="margin-bottom:0px;">Brief Note of the Project : </h6>
                                                    </div>
                                                <div class="col-md-4">
                                        <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server"  CssClass="btn btn-primary">View / Download</asp:HyperLink>
                                    </div>
                                           <%-- <label class="formlabel">View/Download  :</label>
                                            <input id="btnview" type="button" value="Click Here" onclick="openModal();" />--%>
                                          <%-- <asp:LinkButton ID="lnkview" runat="server" Text="Click Here"></asp:LinkButton>--%>
                                                <div class="col-md-1"></div>
                                        </div>
                                             </div>  

                                   
                                   <%--   <div class="col-xs-12 col-sm-12">
                                                    <label class="formlabel">Remarks by Superintendent :</label>
                                                  <asp:Label ID="lblremarks" runat="server"></asp:Label>
                                                </div>
                                        <asp:Panel ID="pnlcommremarks" runat="server" Visible="false">
                                                <div class="col-xs-12 col-sm-12">
                                                    <label class="formlabel">Remarks by Commissioner :</label>
                                                  <asp:Label ID="lblcommremarks" runat="server"></asp:Label>
                                                </div>
                                        </asp:Panel>--%>
                                       
                                    
                                        <asp:HiddenField ID="hdnregid" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                             <asp:HiddenField ID="hdnjdstatus" runat="server"/>
                                            
                                     
                                    </div>
                                </div>
                                      </div>
                              <div class="col-md-6">
                                      
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                       
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                                                        <%--  <a href="#" class="btn-bdr btn text-primary fw-bold m-r10">Add Notes <i class="fa fa-plus-circle"></i></a>
                                        <a href="#" class="btn-bdr btn text-success fw-bold">View Notes <i class="fa fa-book"></i></a>--%>


                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                            <%--<label class="formlabel">Remarks <span style="color: red">*</span> :</label>--%>
                                         <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" MaxLength="500" 
                                                 AutoComplete="off" TextMode="MultiLine" ></asp:TextBox>
                                            <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                             
                             <%--   <div style="position: absolute;right: 0px;top: 7px;">
                                    <img src="../Images/esigntop.png" style="width: 70%;float: right;"/>
                                </div>
                              --%>
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                               
                                       
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden;height:400px"  seamless="seamless"></iframe>--%>
                                         
                                              
                                            
                                        </div>
                                            
                                        <div class="row">
                                              
                                          
                                      
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                         
                          <asp:HiddenField ID="hdnflow" runat="server"/>
                                </div>
                            </div>
                        </div>
                            </div>

                               
                               <div class="row">
                                        <div class="col-md-4"></div>
                                        <div class="col-md-4">  </div>
                                          <div class="col-md-4"></div>
                                        
                                    </div>  
                             
                               
                                   
                                      
                                          
                                          <div class="col-md-12 text-right bottom-btns mb-btns" style="margin-top:10px;overflow:hidden">
                                              <div class="grid_btns" style="margin-top:10px;float:right"> 
                                                  <asp:Button ID="Button1" runat="server" CssClass="btn btn-danger" Text="Back"
                                                 OnClick="Button1_Click" style="float:right;"></asp:Button>
                                              <input id="btnforward" type="button" class="btn btn-success" value="Forward to Commissioner, R&R" style="display:initial !important;float:right;margin-right:15px" />
                                               <input id="btnclarify" type="button" class="btn btn-danger" value="Return to Superintendent, R&R" style="display:initial !important;float:right;margin-right:15px" />
                                            <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD, R&R"
                                                OnClick="btnaccept_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                              <asp:Button ID="btnreject" runat="server" CssClass="btn btn-danger" Text="Clarification Required from Registration Body"
                                                OnClick="btnreject_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                  </div>
                                          </div>
                                              
                                           
                                     
                                  
                             
                                  
                           
                                   
                           
                        </div>
                        <%-- </div>--%>
                    </div>

               
    </asp:Panel>
                  </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="grd1" />
            <asp:PostBackTrigger ControlID="lnktotal" />
             <asp:PostBackTrigger ControlID="lnkrejected" />
             <asp:PostBackTrigger ControlID="lnkapproved" />
             <asp:PostBackTrigger ControlID="lnknotviewed" />
             <asp:PostBackTrigger ControlID="lnkopened" />
            <asp:PostBackTrigger ControlID="btnaccept" />
             <asp:PostBackTrigger ControlID="btnreject" />
              <asp:PostBackTrigger ControlID="Button1" />
           <asp:PostBackTrigger ControlID="lnkaddnotes" />
               <asp:PostBackTrigger ControlID="lnkviewpdf" />
           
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
        
        <%--<div id="dataSigningContainer">
            <div class="form-group">
                <label for="dataToSign">Remarks of Officer</label>
                <textarea class="form-control" id="dataToSign" placeholder="Remarks of Officer"></textarea>
            </div>
            
        </div>--%>
        

        <div class="form-group">
               
             <input id="btnsignmodel" type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callSign();" value="Sign" />
                <%--<a onclick="closemodel()" class="btn btn-default">Close</a>--%>
     
           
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
      <script>
        var Connstatus = 'N';
        var Buttonclick = '';
    </script>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
     <script src="CustomJS/ValidateToken.js"></script>
   <script type="text/javascript">
       function hideforwardbutton(status) {
           if (status == "show") {
               $("#btnforward").css("display", "initial");
               $("#btnclarify").css("display", "initial");
           }
           else {

               $("#btnforward").css("display", "none");
               $("#btnclarify").css("display", "none");
           }
       }
       var object = { status: false, ele: null };
          $(function () {
           $("#btnforward").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Notes', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
                 <%-- if (document.getElementById('<%= hdntokentype.ClientID %>').value == "") {
                   Message('Error!', 'To make the digital sign, you are requested to Register the Digital Token in the Registration Form ', 'error');
            document.getElementById('<%= hdntokentype.ClientID %>').focus();
            return false;
            }--%>
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want to Forward to Commissioner, R&R',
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
                           //$("[id*=btnaccept]").click();
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnaccept]").click();
                       }
                     
                   }
               })
              
           });

           $("#btnclarify").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notes', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
                <%--  if (document.getElementById('<%= hdntokentype.ClientID %>').value == "") {
                   Message('Error!', 'To make the digital sign, you are requested to Register the Digital Token in the Registration Form ', 'error');
            document.getElementById('<%= hdntokentype.ClientID %>').focus();
            return false;
            }--%>
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want Return to Superintendent R&R',
                   icon: 'question',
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
                           // callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "R";
                           //$("[id*=btnreject]").click();
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnreject]").click();
                       }
                     
                   }
               })
              
           });
       });
       function validate() {
           if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
           }
           return true;
       }
       function closemodel() {
           $('#myModal').modal('hide');
       }
function openModal(){

    $('#myModal').modal('show');
}       
</script>
    <style>
        body {
            background: #fff !important;
        }
        .card-header {
            border-bottom: 1px dashed #fff;
        }
        .card {
            border: 0px solid transparent !important;
        }
    </style>
</asp:Content>
