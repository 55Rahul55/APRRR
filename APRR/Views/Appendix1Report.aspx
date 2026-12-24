<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Appendix1Report.aspx.cs" Inherits="APRR.Views.Appendix1Report" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
      <asp:UpdatePanel ID="up1" runat="server" class="container">
                    <ContentTemplate>
    
        <div class="container-fluid" style="margin:auto;width:80%">
            <div class="card-style1">
                <h5 class="formmainheading">Appendix - I </h5>

              



                        <div class="row">
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                          <div class="col-md-4">
                              <asp:LinkButton ID="lnkdetails" runat="server" CssClass="btn btn-primary" Text="Get Details" OnClick="lnkdetails_Click" style="margin-top:24px"></asp:LinkButton>
                          </div>
                        </div>
                <%--<asp:LinkButton ID="lnkrep1" runat="server" Text="Test PDF" OnClick="lnkrep1_Click"></asp:LinkButton>--%>
                <asp:Panel ID="pnlform" runat="server" Visible="false">
                    <section class="contact-box">
        <div class="container">
            <br />
            <div class="row">
            <div class="d-flex justify-content-between align-items-center">
                <asp:HyperLink ID="hlRequisitions" runat="server" Target="_blank" >
                     <div class="bbox text-center mb-3">
                    <p class="text-primary fs-5 fw-bold"><i class="fa fa-user"></i> Requisitions (Form-1)</p>
                 
                </div>
                </asp:HyperLink>
               
                <asp:HyperLink ID="hlappendi" runat="server" Target="_blank" >
                <div class="bbox text-center mb-3">
                    <p class="text-warning fs-5 fw-bold"><i class="fa fa-eye-slash"></i> Appendix-I</p>
                   
                </div>
                    </asp:HyperLink>
               <asp:HyperLink ID="hlappendii" runat="server" Target="_blank" >
                <div class="bbox text-center mb-3">
                    <p class="text-success fs-5 fw-bold"><i class="fa fa-eye"></i> Appendix-II</p>
                   
                </div>
                       </asp:HyperLink>
                 <asp:HyperLink ID="hlappendiii" runat="server" Target="_blank" >
                <div class="bbox text-center mb-3">
                    <p class="text-success fs-5 fw-bold"><i class="fa fa-eye"></i> Appendix-III</p>
                   
                </div>
                    </asp:HyperLink>
           
            </div>
                </div>
            
        </div>
                               <asp:HiddenField ID="hfuserid" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>
          

    </section>
                </asp:Panel>
                        
                    
                 


            </div>
        </div>

   
                      
                           </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />
                         <asp:PostBackTrigger ControlID="lnkrep1" />
               <%--   <asp:PostBackTrigger ControlID="lnkRequisitions" />
                         <asp:PostBackTrigger ControlID="lnkappendone" />
                         <asp:PostBackTrigger ControlID="lnkappendtwo" />
                         <asp:PostBackTrigger ControlID="lnkappendthree" />--%>

                    </Triggers>
                </asp:UpdatePanel>
     </section>
</asp:Content>
