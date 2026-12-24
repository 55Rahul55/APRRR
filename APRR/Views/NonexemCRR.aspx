<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="NonexemCRR.aspx.cs" Inherits="APRR.Views.NonexemCRR" %>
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
          }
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
          #ContentPlaceHolder1_hlDocumentView,
          #ContentPlaceHolder1_hyletter {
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
            height: 335px;
            box-shadow: 0px 0px 10px #918c8c;
        }
       
         .outerCon textarea{background:#cbffe7;}
        .outerCon textarea:focus{background:#cbffe7 !important;}
        @media(max-width:480px){
            .d-flex{display:block !important;}
            .boxes a{width:100%;}
        }
        .pdf-h iframe{height:315px !important}
        .d-flex.boxes {
            column-gap: 20px;
            
        }
        .d-flex.boxes a {
            width: 100%;
        }
      </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">
       
    </asp:ScriptManager>
       <asp:HiddenField ID="hfSignEnable" runat="server"/>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
            <asp:Panel ID="pnlgrid" runat="server">
                
                    <div>
                        
                        <div class="row" style="margin-top: 10px;">

                            <div class="d-flex justify-content-between align-items-center boxes">
                                <asp:LinkButton ID="lnktotal" runat="server" OnClick="lnktotal_Click" style="margin-right:5px;">
                                    <div class="card text-white bg-gradient-info mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-user"></i> Total
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lbltotal" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnknotviewed" runat="server" OnClick="lnknotviewed_Click" style="margin-right:5px;">
                                    <div class="card text-white bg-gradient-primary mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-eye-slash"></i>Not Viewed
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblnotviewed" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkopened" runat="server" OnClick="lnkopened_Click" style="margin-right:5px;">
                                    <div class="card text-white bg-inform mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-eye"></i>Opened
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblopened" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click" style="margin-right:5px;">
                                    <div class="card text-white bg-gradient-danger mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-times-circle"></i>Forwarded to JD,R&R
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblforward" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkrejected" runat="server" OnClick="lnkrejected_Click" style="margin-right:5px;">
                                    <div class="card text-white bg-gradient-danger mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-times-circle"></i>Returned from JD,R&R
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblrejected" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="lnkapproved" runat="server" OnClick="lnkapproved_Click">
                                    <div class="card text-white bg-gradient-success mb-3 text-center p-2">
                                        <img src="../assets/images/circle.svg" class="card-img-absolute" />
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-check-circle"></i> Forwarded to Collector
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblapproved" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                            </div>
                        </div>

                    </div>
                    <div>
                        <div class="row" style="margin: 0px;">
                            <asp:HiddenField ID="hfuserid" runat="server" />
                            <asp:HiddenField ID="hfrole" runat="server" />
                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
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
                                                <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("Req_ID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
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
                                  <div class="col-md-6 md-mb-2">
                                <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                    <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>

                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg st">
                                            <label class="formlabel">Name of the Project:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lblprojectName" runat="server"></asp:Label></div>
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Name of the Agency/Department:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lblAgentname" runat="server" MaxLength="75"></asp:Label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg ">
                                            <label class="formlabel">Name of the Department:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lbldepttype" runat="server">
                                            </asp:Label>
                                        </div>
                                        <div class="col-md-3 f1bg st">
                                            <label class="formlabel">Department Category:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lbldeptcatg" runat="server">
                                            </asp:Label>
                                        </div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Name of the Authorized Person:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lblName" runat="server"></asp:Label></div>
                                        <div class="col-md-3 f1bg st">
                                            <label class="formlabel">Designation:</label></div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lblDesig" runat="server"></asp:Label></div>
                                    </div>


                                    <%--<h6 class="text-left formmainheading" style="margin: 0px;">Project Address & Contact Details</h6>--%>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg st">
                                            <label class="formlabel">D.No/Street/Land mark  :</label>
                                        </div>
                                        <div class="col-md-3 f2bg st">
                                            <asp:Label ID="lblstreet" runat="server"></asp:Label>
                                        </div>
                                        <div class="col-md-3 f1bg st">
                                            <label class="formlabel">Email-ID  :</label></div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblemail" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Village/Town  :</label>
                                        </div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblvillage" runat="server"></asp:Label>
                                        </div>
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Mobile Number  :</label>
                                        </div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblmobile" runat="server"></asp:Label>
                                        </div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Mandal  :</label></div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblmandal" runat="server"></asp:Label></div>
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">District  :</label></div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lbldistrict" runat="server"></asp:Label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">State  :</label></div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblstate" runat="server"></asp:Label></div>
                                        <div class="col-md-3 f1bg">
                                            <label class="formlabel">Pincode  :</label></div>
                                        <div class="col-md-3 f2bg">
                                            <asp:Label ID="lblpincode" runat="server"></asp:Label></div>
                                    </div>

                                    <div class="row" style="margin: 0px;">

                                        <div class="col-xs-12 col-sm-6">
                                        </div>

                                        <div class="col-xs-12 col-sm-6">
                                        </div>
                                        <br />
                                        <br />
                                         <div class="color-bg col-md-12" style="padding:0px;padding-top: 10px;">
                                            <div class="row">
                                            
                                           <div class="col-md-6"> <h6 class="text-center" style="margin:0px !important;line-height: 38px;text-align: right !important;">Proposal for SIA Agency : </h6></div>
                                        <div class="col-md-4 text-right"><asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server"  CssClass="btn btn-primary">View / Download</asp:HyperLink></div>
                                            </h6>
                                         
                                        </div>
                                        </div>
                                        <div class="row m-0 color-bg" style="padding: 5px 0px !important;">
                                           <div class="col-md-6"> 
                                               <h6 class="text-right" style="margin:0px !important;line-height: 38px;text-align: right !important;">SIA Agency Appointment Letter: </h6>
                                           </div>
                                            <div class="col-md-6"> 
                                                <asp:FileUpload ID="fileletter" runat="server" CssClass="form-control" style="margin: 0px;" Visible="false"/>
                                               </div>
                                            </div>
                                        <asp:Panel ID="pnluploadletter" runat="server" Visible="false" style="padding: 0px;padding-bottom: 10px;" CssClass="color-bg">
                                            
                                            <div class="row">
                                          
                                           <div class="col-md-4 text-center">
                                            <asp:HyperLink ID="hyletter" Target="_blank" runat="server"  CssClass="btn btn-primary">View / Download</asp:HyperLink>
                                           </div> 
                                           <div class="col-md-2"></div>                                           
                                        </div>
                                        
                                        </asp:Panel>
                                            
                                     <%--   <div class="col-xs-12 col-sm-12">
                                            <asp:GridView ID="grdstatus" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered tbldatatable anotherbg">
                                                <Columns>
                                                    <asp:BoundField DataField="Designation" HeaderText="Designation" />
                                                    <asp:BoundField DataField="Remarks" HeaderText="Remarks" />
                                                </Columns>
                                            </asp:GridView>
                                        </div>--%>
                                        <div class="col-xs-12 col-sm-6">
                                        </div>
                                        <%--   <div class="col-xs-12 col-sm-12">
                                                    <label class="formlabel">Remarks by Superintendent :</label>
                                                  <asp:Label ID="lblsupremarks" runat="server"></asp:Label>
                                                </div>
                                                  <div class="col-xs-12 col-sm-12">
                                                    <label class="formlabel">Remarks by Joint Director :</label>
                                                  <asp:Label ID="lbljoint" runat="server"></asp:Label>
                                                </div>--%>
                                      
                                        <asp:HiddenField ID="hdnregid" runat="server" />
                                        <asp:HiddenField ID="hdnfilepath" runat="server" />
                                          <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>                                        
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


                                        <div class="col-xs-12 col-sm-12 outerCon pdf-h" style="margin-top: 5px;">

                                            <%--<label class="formlabel">Remarks <span style="color: red">*</span> :</label>--%>
                                       <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" MaxLength="500"
                                                AutoComplete="off" TextMode="MultiLine"></asp:TextBox>
                                         <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                             
                            <%--    <div style="position: absolute;right: 0px;top: 7px;">
                                    <img src="../Images/esigntop.png" style="width: 70%;float: right;"/>
                                </div>--%>
                              
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden"  seamless="seamless"></iframe>--%>
                                         
                                              
                                            
                                        </div>
                                            
                                        <div class="row">
                                              
                                          
                                      
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                          
                                           <div class="col-md-12">
                                           <div style="float:right">
                                                
                                           </div>
                                          
                                          <asp:HiddenField ID="hfcreatedby" runat="server"/>
                                             <asp:HiddenField ID="hdnjdstatus" runat="server"/>
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                                             
                                           </div>
                         
                                </div>
                            </div>
                        </div>
                            </div>
                           
                               
                                       <div class="col-md-12">
                                           <div class="row">
                                               <div class="col-md-4"> 
                                                  
                                            
                                            </div>
                                               <div class="col-md-8" style="margin-top:10px">
                                              <div>
                                                  
                                                     
                                                      
                                                   
                                                       <div  style="margin-top:8px;float:right;">
                                                                 <h5 class="aprov" style="float:left;margin-right:10px;font-weight:400;margin-top:5px ;margin-bottom:12px;" >
                            <asp:Label ID="lblflowstatus" runat="server" ForeColor="white" Visible="false"></asp:Label></h5>
                                                        <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" style="float:right;"
                                                 OnClick="lnkback_Click"></asp:LinkButton>  
                                              <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to JD" style="display:none;float:right;margin-right:15px"/>
                                               <input id="btnapprove" type="button" class="btn btn-success" value="Approve & Forward to Collector" style="display:none;float:right;margin-right:15px"/>
                                              <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                            <asp:Button ID="btnapprovecrr" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnreturnjd_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                          
                                                  </div>   
                                                      
                                                     <asp:HiddenField ID="HiddenField2" runat="server" />
                                                      <asp:HiddenField ID="HiddenField3" runat="server"/>
                                          <asp:HiddenField ID="HiddenField4" runat="server"/>
                                              <asp:HiddenField ID="HiddenField5" runat="server"/>
                                                  </div>
                                          </div>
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
            <asp:PostBackTrigger ControlID="LinkButton1" />
            <asp:PostBackTrigger ControlID="btnaccept" />
            <%--<asp:PostBackTrigger ControlID="btnreject" />--%>
            <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="btnapprovecrr" />
             <asp:PostBackTrigger ControlID="lnkaddnotes" />
               <asp:PostBackTrigger ControlID="lnkviewpdf" />
        </Triggers>
    </asp:UpdatePanel>    
    <%--<div id="myModal" class="modal fade" role="dialog">
        <div class="modal-dialog modal-xl">

        
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal" onclick="closemodel()">&times;</button>
                    <h4 class="modal-title">Project Details</h4>
                </div>
                <div class="modal-body">
                    <iframe id="ipdf" runat="server"></iframe>
                </div>
                <div class="modal-footer">

                    <button type="button" class="btn btn-default" data-dismiss="modal" onclick="closemodel()">Close</button>
                </div>
            </div>

        </div>
    </div>--%>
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
    <script type="text/javascript">
     
        function hidebutton(status) {
            if (status == "show") {
                var status = document.getElementById('<%= hdnstatus.ClientID %>').value;
                if (status == "1" || status == "2") {
                    $("#btnforward").css("display", "block");
                    $("#btnapprove").css("display", "none");
                }
                if (status == "7")
                {
                    $("#btnforward").css("display", "none");
                    $("#btnapprove").css("display", "block");
                }
            }
            else {

                $("#btnforward").css("display", "none");
                $("#btnapprove").css("display", "none");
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
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want Forward to JD',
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

      $("#btnapprove").click(function () {
              
                     var filego = document.getElementById('<%= fileletter.ClientID %>');
            if (filego.value == "" || filego.value == null) {
                Message('Error', 'Please Upload SIA Agency Appointment Letter ', 'error');
                document.getElementById('<%= fileletter.ClientID %>').focus();
             
                return false;
                }
            else if (filego != null && filego.files != null && filego.files.length > 0 && typeof (filego.files) != undefined) {
                if (filego.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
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
                   text: 'Do you want to Approve & Forward to Collector',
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
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "NONCRR";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnapprovecrr]").click();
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
    function openModal() {

        $('#myModal').modal('show');
    }
    </script>
    <style>
        textarea {
            margin: 0px !important;
        }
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
