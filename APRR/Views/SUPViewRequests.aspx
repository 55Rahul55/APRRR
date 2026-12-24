<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="SUPViewRequests.aspx.cs" Inherits="APRR.Views.SUPViewRequests" EnableEventValidation="false" %>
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
             margin-top:10px;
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
          #ContentPlaceHolder1_hlDocumentView {
            color: #fff !important;
            font-weight: bold !important;
            
          }
         
          .outerCon{
    overflow:hidden;
 
}
          .registrationform{min-height:465px;margin-bottom:0px}
.forms1 span{word-break:break-all}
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
            height: 420px;
            box-shadow: 0px 0px 10px #918c8c;
        }
       
         .outerCon textarea{background:#cbffe7;}
        .outerCon textarea:focus{background:#cbffe7 !important;}
          @media (max-width:480px) {
              .req-box a {
                  width: 100% !important;
              }
          }
      </style>
    <script>
        function ConfirmMessage(msg,btn) {
           
            //swal({
            //    title: "Are you sure?",
            //    text: msg,
            //    icon: "warning",
            //    buttons: [
            //      'No',
            //      'Yes'
            //    ],

            //}).then(function (isConfirm) {
            //    if (isConfirm) {
            //        return true;
            //    } else {
            //        return false;
            //    }
            //});
        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
              <asp:HiddenField ID="hfSignEnable" runat="server"/>
             <asp:Panel ID="pnlgrid" runat="server">
    
        <div>
            <div class="row req-box" style="margin-top: 10px;">
                   <asp:HiddenField ID="hfname" runat="server"/>
              
               <asp:HiddenField ID="hfdesignation" runat="server"/>
            <div class="d-flex justify-content-between align-items-center">
                 <asp:LinkButton ID="lnktotal" runat="server"  OnClick="lnktotal_Click" Width="205px"> 
                <div class="card text-white bg-gradient-info mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-user"></i> Total Requests
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lbltotal" runat="server"></asp:Label>
                        </div>
                    </div>                    
                </div>
                     </asp:LinkButton>
                <asp:LinkButton ID="lnknotviewed" runat="server"  OnClick="lnknotviewed_Click"  Width="200px"> 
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
                <asp:LinkButton ID="lnkopened" runat="server"  OnClick="lnkopened_Click"  Width="200px"> 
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
                
                <asp:LinkButton ID="lnkapproved" runat="server" OnClick="lnkapproved_Click"  Width="200px"> 
                <div class="card text-white bg-gradient-success mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-check-circle"></i> Forwarded to JD, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblapproved" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                    </asp:LinkButton>
                <asp:LinkButton ID="lnkrejected" runat="server"  OnClick="lnkrejected_Click"  Width="200px">
                <div class="card text-white bg-gradient-danger mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-times-circle"></i> Clarification Required
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblrejected" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                     </asp:LinkButton>
                   <asp:LinkButton ID="lnkretjd" runat="server"  OnClick="lnkretjd_Click"  Width="200px">
                <div class="card text-white bg-dark mb-3 text-center p-2">
                    <img src="../assets/images/circle.svg" class="card-img-absolute" />
                    <div class="card-header fw-bold">
                        <i class="fa fa-times-circle"></i> Returned from JD, R&R
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lbljd" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                     </asp:LinkButton>
            </div>
                </div>
            
        </div>
          <div class="">
        <div class="row" style="margin: 0px;">
              <asp:HiddenField ID="hfuserid" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>
            <div style="width:100%;background: #fff;box-shadow: 0px 9px 19px #a39f9f; border-top:5px solid #384b8f; padding:10px">
                <div class="grid_align">
               <asp:GridView ID="grd1" ShowHeaderWhenEmpty="true" runat="server"  Width="100%" AutoPostBack="true"
                                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable "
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
              </div>

    
          </asp:Panel>
             <div>
    <asp:Panel ID="pnlform" runat="server" Visible="false">
        
        <div class="">
                        <div class="registrationform">                            
                            <div class="row">
                                <div class="col-md-6">
                                <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                    <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>

                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel st">Name of the Project:</label></div>
                                        <div class="col-md-3 f2bg"><label class="formlabel st"><asp:Label ID="lblprojectName" runat="server"></asp:Label></label></div>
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
                                            <div class="col-md-3 f1bg st">
                                                <label class="formlabel">D.No/Street/Land mark  :</label>
                                            </div>
                                            <div class="col-md-3 f2bg st">
                                                 <label class="formlabel"><asp:Label ID="lblstreet" runat="server"  ></asp:Label></label>
                                            </div>
                                            <div class="col-md-3 f1bg st"><label class="formlabel">Email-ID  :</label></div>
                                            <div class="col-md-3 f2bg">
                                               <label class="formlabel"> <asp:Label ID="lblemail" runat="server"  ></asp:Label></label>
                                            </div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Village/Town  :</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <label class="formlabel"><asp:Label ID="lblvillage" runat="server" ></asp:Label></label>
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
                                            <div class="col-md-3 f2bg"><label class="formlabel"> <asp:Label ID="lblstate" runat="server"  ></asp:Label></label></div>
                                            <div class="col-md-3 f1bg"> <label class="formlabel">Pincode  :</label></div>
                                            <div class="col-md-3 f2bg"><label class="formlabel"><asp:Label ID="lblpincode" runat="server"  ></asp:Label></label></div>
                                        </div>
                                        <div class="row" style="margin: 0px;">                                       

                                        <div class="col-xs-12 col-sm-6">
                                         
                                        </div>

                                        <div class="col-xs-12 col-sm-6">
                                            
                                        </div>
                                            <br /><br />
                                            <div class="col-md-12 color-bg" style="margin-top:10px">
                                        <div class="row ">
                                            <div class="col-md-1"></div>
                                            <div class="col-md-5 d-flex align-items-center">
                                            <h6 class="text-center" style="margin-bottom:0px">Brief Note of the Project : </h6></div>
                                            <div class="col-md-4">
                                        <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server" CssClass="btn btn-primary">View / Download</asp:HyperLink>
                                   </div>
                                            <div class="col-md-1"></div>
                                           <%-- <label class="formlabel">View/Download  :</label>
                                            <input id="btnview" type="button" value="Click Here" onclick="openModal();" />--%>
                                          <%-- <asp:LinkButton ID="lnkview" runat="server" Text="Click Here"></asp:LinkButton>--%>
                                        </div>
                                                </div>
                                               <%--  <asp:Panel ID="pnljdremarks" runat="server" Visible="false">
                                                <div class="col-xs-12 col-sm-12">
                                                    <label class="formlabel">Remarks by JD :</label>
                                                  <asp:Label ID="lbljdremarks" runat="server"></asp:Label>
                                                </div>
                                        </asp:Panel>--%>
                                     
                                    
                                        <asp:HiddenField ID="hdnregid" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                      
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
                                           <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" MaxLength="550" 
                                                 AutoComplete="off" TextMode="MultiLine"  ></asp:TextBox>
                                              <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                             
                        
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                                <%--<iframe id="Iframe1" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden"  seamless="seamless"></iframe>--%>
                                         
                                              
                                            
                                        </div>
                                            
                                        <div class="row">
                                              
                                          
                                      
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                          
                                           <div class="col-md-12">
                                           <div style="float:right">
                                                
                                           </div>
                                            <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD, R&R"
                                                OnClick="btnaccept_Click" Style="display: none"></asp:Button>
                                         
                                        
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                                             
                                           </div>
                         
                                </div>
                            </div>

                        </div>
                            </div>
                             
                               <div class="row">
                                        <div class="col-md-4"></div>
                                        <div class="col-md-4">  </div>
                                          <div class="col-md-4"></div>
                                        
                                    </div>  
                             <div class="row">
                                
                                   <div class="col-md-12 text-right">
                                       <div class="grid_btns" style="margin-top:10px;float:right">
                                        
                                       <input id="btnforward" type="button" class="btn btn-success" value="Forward to JD, R&R" />
               <input id="btnclarify" type="button" class="btn btn-primary" value="Clarification Required from Registration Body" />
                                         
                                               <asp:Button ID="btnreject" runat="server" CssClass="btn btn-danger" Text="Clarification Required from Registration Body"
                                                OnClick="btnreject_Click" Style="display: none"></asp:Button>
                                               <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back"
                                                 OnClick="Button1_Click"></asp:LinkButton>
                                    <input type="hidden"  id="hdntokenstatus"/>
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
            <asp:PostBackTrigger ControlID="btnaccept" />
             <asp:PostBackTrigger ControlID="btnreject" />
              <asp:PostBackTrigger ControlID="lnkback" />
              <asp:PostBackTrigger ControlID="lnkaddnotes" />
               <asp:PostBackTrigger ControlID="lnkviewpdf" />
        </Triggers>
    </asp:UpdatePanel>
      <%--<div id="myModal" class="modal fade" role="dialog">
  <div class="modal-dialog modal-lg">

   
    <div class="modal-content">
      <div class="modal-header">
      
        <h4 class="modal-title text-center">Digital Token Status</h4>
            <button type="button" class="close" data-dismiss="modal" onclick="closemodel()">&times;</button>
      </div>
      <div class="modal-body text-center">
          <div class="row">
               <div class="col-md-4"></div>
                 <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                   <label class="formlabel">Tokens:</label>
                                                 <asp:DropDownList ID="ddlTokens" runat="server" CssClass="form-control" Style="font-size: 16px" >
                                                     <asp:ListItem Value="00">Select Device</asp:ListItem>
                                                </asp:DropDownList>

                                            </div>
                                            </div>
              <div class="col-md-4"></div>
          </div>
           
           <div class="row">
               <div class="col-md-4"></div>
                 <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                   <label class="formlabel">Certificates:</label>
                                                 <asp:DropDownList ID="ddlCert" runat="server" CssClass="form-control" Style="font-size: 16px" >
                                                     <asp:ListItem Value="00">Select Certificate</asp:ListItem>
                                                </asp:DropDownList>

                                            </div>
                                            </div>
               <div class="col-md-4"></div>
          </div>
          <div class="row">
              <div class="col-md-4"></div>
                 <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                    <label class="formlabel">Password:</label>
                                                <asp:TextBox ID="tokenPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>


                                            </div>
                                            </div>
              <div class="col-md-4"></div>
          </div>
          
          <div class="row">
               <div class="col-md-4"></div>
                 <div class="col-md-4 f1bg">
                                            <div class="form-group">
                                                   <label class="formlabel">Data Type:</label>
                                                 <asp:DropDownList ID="ddlDataType" runat="server" CssClass="form-control" Style="font-size: 16px" >
                                                     <asp:ListItem Value="TextPKCS7">TextPKCS7</asp:ListItem>
                                                </asp:DropDownList>

                                            </div>
                                            </div>
               <div class="col-md-4"></div>
          </div>
      
      </div>
      <div class="modal-footer">
          <label id="lblerror" style="color:red;"></label>
         <input id="btnforward" type="button" class="btn btn-success" value="Forward to JD, R&R"/>
          <a onclick="closemodel()" class="btn btn-default">Close</a>
         
      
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
             <%--<asp:Button ID="btnSign" CssClass="btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" runat="server" OnClientClick="return callSign();" OnClick="btnSign_Click" Text="Sign" />--%>

<%--            <input type="button" class="form-control btn btn-primary" style=" background:#007bff !important;
         color:#fff !important;" onclick="callSign();" value="Sign" />--%>
           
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
    <%--<script src="CustomJS/OwneSign.js"></script>--%>
        <%--<script src="../assets/js/OwneSign.js"></script>--%>
    <script type='text/javascript'>
        function openTokenModal() {
              if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notes', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
              }
            callListCHProvider();
            document.getElementById("ContentPlaceHolder1_hdnsignedData").value = '';
          
         
                    return false;
                }


            </script>
   <script type="text/javascript">
       var checkdevice=true;
       function hidebutton(status) {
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
       function conFunction(ev,msg) {
           var evnt = ev;
           if (object.status) { return true; }
           Swal.fire({
               title: 'Are you sure?',
               text: msg,
               icon: 'warning',
               showCancelButton: true,
               confirmButtonColor: '#3085d6',
               cancelButtonColor: '#d33',
               confirmButtonText: 'Yes'

           }).then((result) => {
               if (result.isConfirmed) {
                   object.status = true;
                   object.ele = evnt;
                   //evnt.click();
                   document.getElementById(ev).click();
                   
                   //Swal.fire('Submitted');
               }
           })

           return object.status;
       };
       $(function () {
           $("#btnforward").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notes', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
               if (document.getElementById('<%= hdntokentype.ClientID %>').value == "") {
                   Message('Error!', 'To make the digital sign, you are requested to Register the Digital Token in the Registration Form ', 'error');
            document.getElementById('<%= hdntokentype.ClientID %>').focus();
            return false;
            }
            
            
                   Swal.fire({
                       title: 'Are you sure?',
                       text: 'Do you want to Forward to JD, R&R',
                       icon: 'warning',
                       showCancelButton: true,
                       confirmButtonColor: '#3085d6',
                       cancelButtonColor: '#d33',
                       confirmButtonText: 'Yes'

                   }).then((result) => {
                       if (result.isConfirmed) {
                           object.status = true;
                           if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value=="Y") {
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
               
               //callSign();
         
              
           });

           $("#btnclarify").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notes', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
                if (document.getElementById('<%= hdntokentype.ClientID %>').value == "") {
                   Message('Error!', 'To make the digital sign, you are requested to Register the Digital Token in the Registration Form ', 'error');
            document.getElementById('<%= hdntokentype.ClientID %>').focus();
            return false;
            }
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want Clarification from Registration Body',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                           $('#tokenPassword').val('');
                           object.status = true;
                           callListCHProvider();
                           // callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "R";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnreject]").click();
                           
                       }
                     
                   }
               })
              
           });
       });
       function validate(res,e) {
           if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
           }
           if (res == "a") {
               var resp = conFunction(e, "Do you want to Forward to JD, R&R");
              // var res = ConfirmMessage("Do you want to Forward to JD, R&R", 'ContentPlaceHolder1_lnkaccept');
              //if (res) {
              //    return true;
              //}
              //else {
              //    return false;
              //}
              //Swal.fire({
              //    title: 'Are you sure?',
              //    text: 'Do you want to Forward to JD, R&R',
              //    icon: 'warning',
              //    showCancelButton: true,
              //    timerProgressBar: true,
              //    confirmButtonColor: '#3085d6',
              //    cancelButtonColor: '#d33',
              //    confirmButtonText: 'Yes'
              //}).then((result) => {
              //    if (result.isConfirmed) {
                      
              //        //window._doPostBack(btn);
              //     //   return true;

              //    }
              //    else {
              //        return false;
              //    }
              //});

           }
           if (res == "r") {
               var resp = conFunction(e, "Do you want Clarification from Registration Body");
               //var res = ConfirmMessage("Do you want Clarification from Registration Body",'ContentPlaceHolder1_lnkreject');
               //if (res) {
               //    return true;
               //}
               //else {
               //    return false;
               //}
               //Swal.fire({
               //    title: 'Are you sure?',
               //    text: 'Do you want Clarification from Registration Body',
               //    icon: 'warning',
               //    showCancelButton: true,
               //    timerProgressBar: true,
               //    confirmButtonColor: '#3085d6',
               //    cancelButtonColor: '#d33',
               //    confirmButtonText: 'Yes'
               //}).then((result) => {
               //    if (result.isConfirmed) {
               //        //window._doPostBack(btn);
               //        return true;

               //    }
               //    else {
               //        return false;
               //    }
               //});
           }
          
           return false;
       }
       function closemodel() {
           $('#TokenLoomPopUp').modal('hide');
       }
function openModal(){

    $('#myModal').modal('show');
}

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
