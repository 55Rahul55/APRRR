<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ColReqRpt18ACT.aspx.cs" Inherits="APRR.Views.ColReqRpt18ACT" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
    <style>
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
.aspNetDisabled {
    pointer-events: none; 
    opacity: 0.65;
            /*background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;*/
        }
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/

          /*.aspNetDisabled {
            background: #829bb1 !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #829bb1 !important;
        }*/
        #ContentPlaceHolder1_txtremarks {
            height: 385px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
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
        /*tbody tr:nth-child(even) {
            background: #f1f1f1 !important;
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
        .outerCon textarea{background:#cbffe7;}
        .outerCon textarea:focus{background:#cbffe7 !important;}
        @media(max-width:420px) {
            .mb-btns {
                margin-bottom: 40px !important;
            }
            .registrationform {
                margin-bottom:0px !important;
            }
                .mb-btns input {
                    width: 100% !important;
                    margin-bottom:5px;
                    white-space:normal;
                }
            .mb-btns .aprov span {
             padding:8px 100px;
            }
                .mb-btns div:first-child{
                    display:block;
                    width:100%;
                    margin-top:0px;
                }
                .mb-btns a{
                    width:100% !important;
                    margin-bottom:5px;
                }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
            <asp:HiddenField ID="hfSignEnable" runat="server"/>
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             <asp:Panel ID="pnlgrid" runat="server">
    
        <div class="">
            
            
                 <div class="grid_scroll">
                 <asp:GridView ID="grdstatus" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="false" OnRowCommand="grdstatus_RowCommand"  >
                     <HeaderStyle />
                     <Columns>
                         <asp:TemplateField HeaderText="Total Requests" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnktotal" runat="server" CommandName="Total" Text='<%# Eval("Total_Requests") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                              <asp:TemplateField HeaderText="Not Viewed" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkNotViewed" runat="server" CommandName="NotViewed" Text='<%# Eval("Not_Viewed") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                          <asp:TemplateField HeaderText="Opened" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkopened" runat="server" CommandName="Opened" Text='<%# Eval("Opened") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                           <asp:TemplateField HeaderText="Forwarded from Secretary" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkForwardedfromSecretary" runat="server" CommandName="ForwardedfromSecretary" Text='<%# Eval("Forwarded_From_SEC") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                            <asp:TemplateField HeaderText="Forwarded to JC" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkForwardedTOJC" runat="server" CommandName="ForwardedtoJC" Text='<%# Eval("Forwarded_TO_JC") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                    
                           <asp:TemplateField HeaderText="Returned from JC" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkretfromJC" runat="server" CommandName="ReturnedfromJC" Text='<%# Eval("Returned_from_JC") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                           <asp:TemplateField HeaderText="Approved" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkApproved" runat="server" CommandName="Approved" Text='<%# Eval("Approved_at_Collector") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                           <asp:TemplateField HeaderText="Forwarded to LAO" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkLAO" runat="server" CommandName="LAO" Text='<%# Eval("Forwarded_TO_LAO") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                        </Columns>
                 </asp:GridView>
             </div>
                 
            
            <div class="row" style="margin: 0px; display:none" >
                
            <div class="d-flex justify-content-between align-items-center" >
                 <asp:LinkButton ID="lnktotal" runat="server"  OnClick="lnktotal_Click" Width="205px"> 
                <div class="card text-white bg-primary mb-3 text-center p-2">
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
        <%--        <asp:LinkButton ID="lnknotviewed" runat="server"  OnClick="lnknotviewed_Click"  Width="200px"> 
                <div class="card text-white bg-warning mb-3 text-center p-2">
                    <div class="card-header fw-bold">
                        <i class="fa fa-eye-slash"></i> Not Viewed
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblnotviewed" runat="server"></asp:Label>
                        </div>
                   </div>
                </div>
                    </asp:LinkButton>--%>
                <asp:LinkButton ID="lnkopened" runat="server"  OnClick="lnkopened_Click"  Width="200px"> 
                <div class="card text-white bg-info mb-3 text-center p-2">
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
                <div class="card text-white bg-success mb-3 text-center p-2">
                    <div class="card-header fw-bold">
                        <i class="fa fa-check-circle"></i> Forwarded to JC
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblapproved" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                    </asp:LinkButton>
                <asp:LinkButton ID="LinkButton1" runat="server" OnClick="lnkapproved_Click"  Width="200px"> 
                <div class="card text-white bg-success mb-3 text-center p-2">
                    <div class="card-header fw-bold">
                        <i class="fa fa-check-circle"></i> Forwarded to Spl.Collector
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="Label1" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                    </asp:LinkButton>
                <asp:LinkButton ID="LinkButton2" runat="server" OnClick="lnkapproved_Click"  Width="200px"> 
                <div class="card text-white bg-success mb-3 text-center p-2">
                    <div class="card-header fw-bold">
                        <i class="fa fa-check-circle"></i> Forwarded to DRO
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="Label2" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
                    </asp:LinkButton>
            </div>
                </div>
            
        </div>
          <div class="container-fluid">
        <div class="row">
              <asp:HiddenField ID="hfuserid" runat="server"/>
             <asp:HiddenField ID="hfcreatedby" runat="server"/>
            <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>
            <div class="grid_scroll" style="width:100%;background: #fff;box-shadow: 0px 9px 19px #a39f9f; border-top:5px solid #384b8f; padding:10px">
               <asp:GridView ID="grdReqReport" ShowHeaderWhenEmpty="true" runat="server"  Width="100%" 
                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                        HorizontalAlign="Center" OnPreRender="grdReqReport_PreRender" Font-Bold="True"  OnRowCommand="grdReqReport_RowCommand" OnRowDataBound="grdReqReport_RowDataBound"  >
                       
                        <Columns>

                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                                <asp:TemplateField HeaderText="Requisition No." HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblreqno" runat="server" Text='<%# Eval("RegistrationID") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>
                                        
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                                <ItemTemplate>
                                    <asp:Label ID="lblAgentName1" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px"  ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Total Agriculture Land Area Required (In Acrs)" HeaderStyle-Width="250px"  ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <asp:Label ID="lblagriland" runat="server" Text='<%# Eval("Area_Agri_Land")%>'/>
                                </ItemTemplate>
                            </asp:TemplateField>
                          <asp:TemplateField HeaderText="Total Non-Agriculture Land Area Required (In Sq. Yrds)" HeaderStyle-Width="250px"  ItemStyle-HorizontalAlign="Right">
                                <ItemTemplate>
                                    <asp:Label ID="lblnonagriland" runat="server" Text='<%# Eval("Area_NonAgri_Land") %>'/>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Submitted Date" HeaderStyle-Width="200px" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <%-- <asp:HyperLink ID="hyperdownload" runat="server" style="font-size:15px;" NavigateUrl='<%# Eval("EstimatedCostOfProject") %>' Text="Download">Download</asp:HyperLink>--%>
                                    <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                                <asp:TemplateField HeaderText="Status">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status_Name") %>' />
                                                      
                                                </ItemTemplate>
                                            </asp:TemplateField>
                               <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("RegistrationID") %>'  CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                         <%--   <asp:TemplateField HeaderText="Requisition Report" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:HiddenField ID="hdnregid" runat="server" Value='<%# Eval("RegistrationID") %>' />
                                   
                                    <asp:HyperLink ID="hlDocumentView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                </ItemTemplate>
                            </asp:TemplateField>--%>


                        </Columns>
                    </asp:GridView>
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
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;height:100%">
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                    <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>

                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg st"><label class="formlabel">Name of the Project:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lblprojectName" runat="server"></asp:Label></div>
                                        <div class="col-md-3 f1bg"><label class="formlabel">Name of the Agency/Department:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lblAgentname" runat="server"  MaxLength="75"></asp:Label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel">Name of the Department:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lbldepttype" runat="server"  >
                                            </asp:Label></div>
                                             <div class="col-md-3 f1bg"><label class="formlabel">Estimated Cost Of Project:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lblcost" runat="server" ></asp:Label></div>
                                      <%--  <div class="col-md-3 f1bg st"><label class="formlabel">Department Category:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lbldeptcatg" runat="server" >
                                            </asp:Label></div>--%>
                                    </div>
                                    <div class="row nomar">
                                   
                                      <%--  <div class="col-md-3 f1bg st"><label class="formlabel">Submitted Date:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lbldate" runat="server" ></asp:Label></div>--%>
                                    </div>
                                    <br />
                                             <h6 class="text-center formmainheading" style="margin: 5px;">Supporting Documents</h6>
                                    <div class="color-bg" style="padding-left:15px;padding-right:15px">
                                    <div class="row mb-2">
                                        <div class="col-md-4"></div>
                                        <div class="col-md-4"><h6>Agriculture 1(A)</h6> </div>
                                          <div class="col-md-4"><h6>Non Agriculture 1(B) </h6> </div>
                                        
                                    </div>
                                          <div class="row mb-2">
                                         <div class="col-md-4" style="padding-right:0px;"><h6 style="text-align: left !important;">Detailed Project Report</h6></div>
                                        <div class="col-md-4">
                                               <asp:HyperLink ID="hlagridpr" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> 
                                        </div>
                                          <div class="col-md-4"><asp:HyperLink ID="hlnonagridpr" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> </div>
                                    </div>
                                    <div class="row mb-2" >
                                         <div class="col-md-4"><h6 style="text-align: left !important;">Combined Sketch</h6></div>
                                        <div class="col-md-4">
                                             <asp:HyperLink ID="hlagricombined" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                        </div>
                                          <div class="col-md-4">
                                               <asp:HyperLink ID="hlnonagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                           </div>
                                    </div>
                                        <div class="row mb-2" >
                                          <div class="col-md-4"><h6 style="text-align: left !important;">Requisition Report</h6></div>                                          
                                          <div class="col-md-4"> <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server"  CssClass="btn btn-primary hl">View / Download</asp:HyperLink></div>
                                          <div class="col-md-2"></div>

                                    </div>
                                           <div class="row mb-2" >
                                          <div class="col-md-4"><h6 style="text-align: left !important;">Form A1</h6></div>                                          
                                        <div class="col-md-4"> <asp:HyperLink ID="hyforma1" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink></div>
                                          <div class="col-md-2"></div>

                                    </div>
                                          <div class="row mb-2" >
                                          <div class="col-md-4"><h6 style="text-align: left !important;">Form A2</h6></div>                                          
                                       <div class="col-md-4">  <asp:HyperLink ID="hyforma2" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink></div>
                                          <div class="col-md-2"></div>

                                    </div>
                                      
                                     
                                         <%--     <div class="row" style="margin-top:10px">
                                                  <div class="col-md-4"></div>
                                            <div class="col-md-4">
                                                <asp:HyperLink ID="hySIAExempted" Target="_blank" runat="server" CssClass="btn btn-primary hl" NavigateUrl="~/Views/LtrSIAExemption.aspx" Visible="false">SIA Exempted</asp:HyperLink>
                                            </div>
                                                <div class="col-md-4">
                                                <asp:HyperLink ID="hySIANonExempted" Target="_blank" runat="server" CssClass="btn btn-primary hl" NavigateUrl="~/Views/LtrSIANonExemption.aspx" Visible="false">SIA Non Exempted</asp:HyperLink>
                                            </div>  
                                        </div>--%>
                                     </div>
                                        <br />
                                        <asp:Panel ID="pnlaftapproval" runat="server" Visible="false" >
                                               <h6 class="text-center formmainheading" style="margin: 5px;">SIA Excemption or Not Excemption</h6>
                                               <div class="row nomar">
                                        <div class="col-md-4 f1bg st"><label class="formlabel">Specify Whether the SIA is Exempted or Not Exempted  :</label></div>
                                                
                                        <div class="col-md-8 f2bg st">  
                                             <asp:RadioButtonList ID="rdsia" runat="server" >
                                                       <asp:ListItem Value="1">SIA Exempted</asp:ListItem>
                                                        <asp:ListItem Value="2">SIA Not Exempted</asp:ListItem>
                                                   </asp:RadioButtonList>

                                        </div>
                                              </div>
                                        
                                               <div class="row nomar">
                                    <div class="col-sm-4 f1bg st">
                                       <asp:Label ID="lblsia" runat="server" style="font-weight:600"  CssClass="formlabel">Upload Document <span style="color: red">*</span> :</asp:Label>
                                            
                                       
                                    </div>
                                    <div class="col-sm-8  f2bg p-1">
                                        <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hyfileexemp" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                             
                                </div>
                                               <div class="row nomar">
                                    <div class="col-sm-4 f1bg st">
                                        <asp:Label ID="lblremarkscol" runat="server" style="font-weight:600" CssClass="formlabel">Remarks <span style="color: red">*</span> :</asp:Label>
                                            
                                           
                                       
                                    </div>
                                    <div class="col-sm-8 f2bg p-1">
                                       <asp:TextBox ID="txtexcemremarks" runat="server" CssClass="form-control" MaxLength="500"
                                            AutoComplete="off" TextMode="MultiLine" Height="100" Rows="3" style="padding:5px 10px !important; margin: 0px !important;"></asp:TextBox>

                                    </div>
                              
                                </div>
                                            <div class="row nomar">


                                                <div class="col-sm-4 f1bg st">
                                                </div>
                                                <div class="col-sm-8 f2bg p-1 float-end">
                                                    <asp:LinkButton ID="lnkexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit"  OnClientClick="return validatesiadata();"></asp:LinkButton>
                                                    <asp:Button ID="btnexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnexempsubmit_Click" style="display:none" />
                                                    <%--<asp:Button ID="btnexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnexempsubmit_Click" OnClientClick="return validatesiadata();"></asp:Button>--%>
                                                     <br />
                                                </div>
                                             
                                            </div>
                                            <asp:Panel ID="pnluploadcol" runat="server" Visible="false">
                                                <div class="row nomar">
                                    <div class="col-sm-4 f1bg st">
                                       
                                            <label  class="formlabel"> Upload Expert Committe Report <span style="color: red">*</span> :</label>
                                       
                                    </div>
                                    <div class="col-sm-8  f2bg p-1">
                                        <asp:FileUpload ID="fileexpert" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hyexpert" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                             
                                </div>
                                                <div class="row nomar">
                                    <div class="col-sm-4 f1bg st">
                                       
                                            <label  class="formlabel"> Gramasabha Resolution Report <span style="color: red">*</span> :</label>
                                       
                                    </div>
                                    <div class="col-sm-8  f2bg p-1">
                                        <asp:FileUpload ID="filegramasabha" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hygramasabha" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                             
                                </div>
                                                <div class="row nomar">
                                    <div class="col-sm-4 f1bg st">
                                       
                                            <label  class="formlabel"> SIA Final Report <span style="color: red">*</span> :</label>
                                       
                                    </div>
                                    <div class="col-sm-8  f2bg p-1">
                                        <asp:FileUpload ID="filesiafinalreport" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hysiafinalreport" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                             
                                </div>
                                                <div class="row nomar">


                                                <div class="col-sm-4 f1bg st">
                                                </div>
                                                <div class="col-sm-8 f2bg p-1 float-end">
                                                    <div id="testspace" runat="server">
                                                    <asp:LinkButton ID="lnknonexmsubmit" runat="server" CssClass="btn btn-success" Text="Submit"  OnClientClick="return validateNonsiadata();" ></asp:LinkButton>
                                                        <%--<inupt type="submit" class="btn btn-success" disabled text="Testings" value="testings" />--%>
                                                        </div>
                                                    <asp:Button ID="btnnonexesubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnnonexesubmit_Click" style="display:none" />
                                                    <%--<asp:Button ID="btnexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnexempsubmit_Click" OnClientClick="return validatesiadata();"></asp:Button>--%>
                                                     <br />
                                                </div>
                                             
                                            </div>
                                            </asp:Panel>
                                            
                                          <br />
                                             <h6 class="text-center formmainheading" style="margin: 5px;">Appointment of Spl. Collector</h6>
                                            <div class="row nomar">
                                        <div class="col-md-6 f1bg st"><label class="formlabel">Whether any Spl.Collector is notified for the Project  :</label></div>
                                        <div class="col-md-6 f2bg p-1"><asp:RadioButtonList ID="rdsplcoll" runat="server" CssClass="form-control m-0" >
                                           
                                             <asp:ListItem Value="Y">Yes</asp:ListItem>
                                             <asp:ListItem Value="N" Selected="True">No</asp:ListItem>
                                                                      </asp:RadioButtonList> </div>
                                              </div>
                                            <div id="divsplcoll" runat="server" style="display:none" >
                                              <div class="row nomar">
 <div class="col-md-6 f1bg st"><label class="formlabel">If Yes Details of Notification or GO Number<span style="color: red">*</span>:</label></div>
                                                   <div class="col-md-6 f2bg p-1"> <asp:TextBox ID="txtgonumber" runat="server" CssClass="form-control m-0" MaxLength="20"></asp:TextBox> </div>
                                              </div>
                                               <div class="row nomar">
 <div class="col-md-6 f1bg st"><label class="formlabel"> Notification or GO Date<span style="color: red">*</span>:</label></div>
                                                   <div class="col-md-6 f2bg p-1"> <asp:TextBox ID="txtgodate" runat="server" CssClass="form-control dtp m-0"></asp:TextBox> </div>
                                              </div>
                                              <div class="row nomar">
 <div class="col-md-6 f1bg st"><label class="formlabel">Upload Notification or GO <span style="color: red">*</span>:</label></div>
                                                   <div class="col-md-6 f2bg p-1"> <asp:FileUpload ID="filego" CssClass="form-control m-0" runat="server"/>
                                                       <asp:HyperLink ID="hysplcolgo" runat="server" CssClass="btn btn-primary m-0" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                                   </div>
                                              </div>
                                             <div class="row nomar">
 <div class="col-md-12 f1bg st"><label class="formlabel"><b> Enter the Details of Spl.Collector:</b></label></div>
                                                  
                                              </div>
                                             <div class="row nomar">
                                                  <div class="col-md-6 f1bg st"> <label  class="formlabel">Name of the Collector <span style="color: red">*</span>:</label></div>
                                                  <div class="col-md-6 f2bg p-1"> <asp:TextBox ID="txtsplcollname" runat="server" CssClass="form-control m-0" MaxLength="75" onkeypress="javascript:return OnlyAlphabets(event)" ></asp:TextBox> </div>
                                             </div>
                                               <div class="row nomar">
                                                  <div class="col-md-6 f1bg st"> <label  class="formlabel">Phone Number <span style="color: red">*</span>:</label></div>
                                                  <div class="col-md-6 f2bg p-1"> <asp:TextBox ID="txtphonenumber" runat="server" CssClass="form-control m-0" MaxLength="10" onkeypress="javascript:return isNumber(event);"></asp:TextBox> </div>
                                             </div>
                                               <div class="row nomar">
                                                  <div class="col-md-6 f1bg st"> <label  class="formlabel">Email-ID <span style="color: red">*</span>:</label></div>
                                                  <div class="col-md-6 f2bg p-1"> <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control m-0" MaxLength="75"></asp:TextBox> </div>
                                             </div>
                                                  <div class="row nomar">
                                                       <div class="col-md-6 f1bg st"></div>
                                                   <div class="col-md-6 f2bg p-1 float-end">
                                                       <asp:Button ID="btnsplcoll" runat="server" CssClass="btn btn-success" OnClientClick="return validatespl()" OnClick="btnsplcoll_Click"  Text="Submit"/>
                                                </div>
                                                      </div>
                                                 </div>
                                        </asp:Panel>
                                     
                                     
                                    </div>
                                        <%--<h6 class="text-left formmainheading" style="margin: 0px;">Project Address & Contact Details</h6>--%>
                             
                                        <div class="row" style="margin: 0px;">                                       

                                        <div class="col-xs-12 col-sm-6">
                                         
                                        </div>

                                        <div class="col-xs-12 col-sm-6">
                                            
                                        </div>
                                
                                          
                                         
                                        
                                    </div>
                                </div>
                                <div class="col-md-6">
                                      
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                       
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                                                        <%--  <a href="#" class="btn-bdr btn text-primary fw-bold m-r10">Add Notes <i class="fa fa-plus-circle"></i></a>
                                        <a href="#" class="btn-bdr btn text-success fw-bold">View Notes <i class="fa fa-book"></i></a>--%>


                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                            <%--<label class="formlabel">Remarks <span style="color: red">*</span> :</label>--%>
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                             <asp:Panel ID="pnlsign" runat="server">
                                                <div style="min-height: 300px;max-height: 760px;overflow: auto; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                       
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                                <%--<iframe id="ipdf" runat="server"  scrolling="no"   width="100%"  class="" style="overflow:hidden;height: 100vh;"  seamless="seamless"></iframe>--%>
                                          
                                        </div>
                                            
                                        <div class="row">
                                               
                                            <asp:HiddenField ID="hdnregid" runat="server" />
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                           
                                            
                                         
                                </div>
                            </div>
                        </div>
                                </div>
                                <br />
                       <asp:Panel ID="pnlappointment" runat="server" Visible="false">  
                   <div class="row">
                         <div class="row nomar">
                             <div class="col-md-6"></div>
 <div class="col-md-3 f1bg st" style="float:right"><label class="formlabel"> Name of the LAO <span style="color: red">*</span>:</label></div>
                                                   <div class="col-md-3 f2bg p-1"><asp:DropDownList ID="ddlusers" runat="server" CssClass="form-control"></asp:DropDownList> </div>
                                              </div>
                
                   </div>
                </asp:Panel>
            <div class="row"> 
                <div class="col-md-12 text-right mb-btns">
                    <div style="margin-top:8px;float:right;">
                        <h5 class="aprov" style="float:left;margin-right:10px;font-weight:400;margin-top:5px ;margin-bottom:12px;" >
                            <asp:Label ID="lblstatus" runat="server" ForeColor="white" Visible="false">Approved</asp:Label>

                        </h5> 
                        <input id="btnlao" type="button" class="btn btn-success" value="Forward to LAO" style="display:none;float:left;margin-right:15px"/>
                         
                        
                       <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to JC" style="display:none;margin-right:15px;float:left"/>
                                       
                                          <input id="btnclarify" type="button" class="btn btn-success" value="Approve" style="display:none;float:left;margin-right:15px"/>
                                                   <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" style="float:right;"
                                                 OnClick="lnkback_Click"></asp:LinkButton>
                        <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" style="display:none;float:left;margin-right:15px"></asp:Button>
                                             <asp:Button ID="btnreject" runat="server" CssClass="btn btn-danger" Text="Clarification Required from Registration Body"
                                                OnClick="btnreject_Click" style="display:none;float:left;margin-right:15px"></asp:Button>
                                              <asp:Button ID="btnfowardLAO" runat="server" CssClass="btn btn-success" Text="Clarification Required from Registration Body"
                                                OnClick="btnfowardLAO_Click" style="display:none;float:left;margin-right:15px"></asp:Button>
                                        <asp:HiddenField ID="HiddenField1" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                    </div>

                </div> 
               </div>
            </div>
           </div>

               
    </asp:Panel>
                  </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="grdReqReport" />
            <asp:PostBackTrigger ControlID="grdstatus" />
         
             <%--<asp:PostBackTrigger ControlID="lnknotviewed" />--%>
           <asp:PostBackTrigger ControlID="btnreject" />
            <asp:PostBackTrigger ControlID="btnaccept" />
         <asp:PostBackTrigger ControlID="lnkaddnotes" />
              <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="lnkviewpdf" />
            <asp:PostBackTrigger ControlID="btnfowardLAO" />
         
              <asp:PostBackTrigger ControlID="btnexempsubmit" />
            <asp:PostBackTrigger ControlID="btnnonexesubmit" />
             <asp:PostBackTrigger ControlID="btnsplcoll" />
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
     <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
      <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
       <script src="CustomJS/ValidateToken.js"></script>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
      <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
     <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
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
        function isNumber(evt) {
            var iKeyCode = (evt.which) ? evt.which : evt.keyCode
            if (iKeyCode != 46 && iKeyCode > 31 && (iKeyCode < 48 || iKeyCode > 57))
                return false;

            return true;
        }
        $('.decimal').keypress(function (event) {
            var $this = $(this);
            if ((event.which != 46 || $this.val().indexOf('.') != -1) &&
    ((event.which < 48 || event.which > 57) &&
    (event.which != 0 && event.which != 8))) {
                event.preventDefault();
            }

            var text = $(this).val();
            if ((event.which == 46) && (text.indexOf('.') == -1)) {
                setTimeout(function () {
                    if ($this.val().substring($this.val().indexOf('.')).length > 3) {
                        $this.val($this.val().substring(0, $this.val().indexOf('.') + 3));
                    }
                }, 1);
            }

            if ((text.indexOf('.') != -1) &&
    (text.substring(text.indexOf('.')).length > 2) &&
    (event.which != 0 && event.which != 8) &&
    ($(this)[0].selectionStart >= text.length - 2)) {
                event.preventDefault();
            }
        });
        var date = new Date();
        var currentDate = date.getDate();
        $('.dtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
    </script>
    <script>
        function OnlyNumber(e) {
            var regex = new RegExp("^[0-9]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        function OnlyAlphabets(e) {
            var regex = new RegExp("^[ a-zA-Z]+$");
            var str = String.fromCharCode(!e.charCode ? e.which : e.charCode);
            if (regex.test(str)) {
                return true;
            }
            e.preventDefault();
            return false;
        }
        
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
            $(function () {
           $("#btnforward").click(function () {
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
                   text: 'Do you want Forward to JC',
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
                           $("#divdata").css("display", "block");
                           $("#divdatapdf").css("display", "none");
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
                $("#btnlao").click(function () {
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
                     if (document.getElementById('<%= ddlusers.ClientID %>').value == "0") {
                         Message('Error', 'Please Select Name of the LAO', 'error');
            document.getElementById('<%= ddlusers.ClientID %>').focus();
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
                           $("#divdata").css("display", "block");
                           $("#divdatapdf").css("display", "none");
                           //callListCertificate();
                           document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "L";
                       }
                       if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                           $("[id*=btnfowardLAO]").click();
                       }
                     
                   
                     
                   }
               })
              
                });
                $("#ContentPlaceHolder1_ddlexemp").change(function () {
                    if ($(this).val() == "00") {
                        $("#divsia").css("display", "none");
                    }
                    else if ($(this).val() == "1") {
                     
                        $("#divsia").css("display", "block");
                  }
                  else if ($(this).val() == "1") {
                      $("#divsia").css("display", "block");
                  }
                })
            });

        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
               
            }
            else {
               
                $("#btnforward").css("display", "none");
            }
        }
        function hidereturnbutton(status) {
            if (status == "show") {
                $("#btnclarify").css("display", "block");

            }
            else {

                $("#btnclarify").css("display", "none");
                if(document.getElementById('<%= hdnstatus.ClientID %>').value==='16'){
                    $("#btnlao").css("display", "block");
                    $("#btnlao").prop("disabled", true);
                }
              
              
            }
        }
        function hidelaobutton(status) {
          
            $("#btnlao").css("display", "block");
            if (status == "show") {
              
                $("#btnlao").prop("disabled", false);
            

            }
            else {
             
                $("#btnlao").prop("disabled", true);
            }
        }
        function hidelaobuttonforwardclick(status) {
            $("#btnlao").css("display", "block");
            Message('Error', 'Request Forward failed due to Non Completion of SIA Process', 'error');
        }
        function validatesiadata() {
             var v=$("#<%=rdsia.ClientID %> input:checked").length;
            if (v == 0) {
                Message('Error', 'Please Select Whether the SIA is Exempted or Not Exempted', 'error');
                return false;
            }
            var FileExeemption = document.getElementById('<%= FileExeemption.ClientID %>');
            if (FileExeemption.value == "" || FileExeemption.value == null) {
                    Message('Error', 'Please Upload Document', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
             
                return false;
                }
                else if (FileExeemption != null && FileExeemption.files != null && FileExeemption.files.length > 0 && typeof (FileExeemption.files) != undefined) {
                    if (FileExeemption.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
              if (document.getElementById('<%= txtexcemremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtexcemremarks.ClientID %>').focus();
            return false;
              }
            var status = "";
            if ($("#<%=rdsia.ClientID %> input:checked").val()== "1") {
                status = "Do you want to Submit";
            }
            if ($("#<%=rdsia.ClientID %> input:checked").val() == "2") {
                status = "Do you want to Forward to Commissioner";
            }
            Swal.fire({
                title: 'Are you sure?',
                text: status,
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    $("[id*=ContentPlaceHolder1_btnexempsubmit]").click();
                    return true;

                }
                else {
                    return false;
                }
            });
            return false;
        }

            function validateNonsiadata() {
          
            var FileExeemption = document.getElementById('<%= fileexpert.ClientID %>');
            if (FileExeemption.value == "" || FileExeemption.value == null) {
                    Message('Error', 'Please Upload Expert Committee Report', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
             
                return false;
                }
                else if (FileExeemption != null && FileExeemption.files != null && FileExeemption.files.length > 0 && typeof (FileExeemption.files) != undefined) {
                    if (FileExeemption.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
                var filegramasabha = document.getElementById('<%= filegramasabha.ClientID %>');
                if (filegramasabha.value == "" || filegramasabha.value == null) {
                    Message('Error', 'Please Upload Gramasabha Resolution Report', 'error');
                document.getElementById('<%= filegramasabha.ClientID %>').focus();
             
                return false;
                }
                else if (filegramasabha != null && filegramasabha.files != null && filegramasabha.files.length > 0 && typeof (filegramasabha.files) != undefined) {
                    if (filegramasabha.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                }
                var filesiafinalreport = document.getElementById('<%= filesiafinalreport.ClientID %>');
                if (filesiafinalreport.value == "" || filesiafinalreport.value == null) {
                    Message('Error', 'Please Upload SIA Final Report', 'error');
                document.getElementById('<%= filesiafinalreport.ClientID %>').focus();
             
                return false;
                }
                else if (filesiafinalreport != null && filesiafinalreport.files != null && filesiafinalreport.files.length > 0 && typeof (filesiafinalreport.files) != undefined) {
                    if (filesiafinalreport.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Submit',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    $("[id*=ContentPlaceHolder1_btnnonexesubmit]").click();
                    return true;

                }
                else {
                    return false;
                }
            });
            return false;
        }
        $('#<%= rdsplcoll.ClientID %> input').change(function () {
            if ($(this).val() === 'Y') {
             
                $('#<%= divsplcoll.ClientID %>').css("display", "block");
            }
            else {
               
                 $('#<%= divsplcoll.ClientID %>').css("display", "none");
            }
        });
           $('#<%= rdsia.ClientID %> input').change(function () {
            if ($(this).val() === '1') {
             
               $('#<%= lblsia.ClientID %>').text("Upload Document");
                $('#<%= lnkexempsubmit.ClientID %>').prop('text', 'Submit');
             
            }
            else {
               
                    $('#<%= lblsia.ClientID %>').text("Proposal for SIA Agency");
                    $('#<%= lnkexempsubmit.ClientID %>').prop('text', 'Forward to Commissioner');
            }
        });
        function validatespl() {
               if (document.getElementById('<%= txtgonumber.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Details of Notification or GO Number', 'error');
            document.getElementById('<%= txtgonumber.ClientID %>').focus();
            return false;
               }
            if (document.getElementById('<%= txtgodate.ClientID %>').value == "") {
                Message('Error', 'Please Enter Notification or GO Date', 'error');
            document.getElementById('<%= txtgodate.ClientID %>').focus();
            return false;
            }
            var filego = document.getElementById('<%= filego.ClientID %>');
            if (filego.value == "" || filego.value == null) {
                Message('Error', 'Please Upload Notification or GO ', 'error');
                document.getElementById('<%= filego.ClientID %>').focus();
             
                return false;
                }
            else if (filego != null && filego.files != null && filego.files.length > 0 && typeof (filego.files) != undefined) {
                if (filego.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
             if (document.getElementById('<%= txtsplcollname.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Name of the Collector', 'error');
            document.getElementById('<%= txtsplcollname.ClientID %>').focus();
            return false;
             }
             if (document.getElementById('<%= txtphonenumber.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Phone Number', 'error');
            document.getElementById('<%= txtphonenumber.ClientID %>').focus();
            return false;
               }
                 var secMobile = document.getElementById('<%= txtphonenumber.ClientID %>').value;
        if (document.getElementById('<%= txtphonenumber.ClientID %>').value != "") {
            if (document.getElementById('<%= txtphonenumber.ClientID %>').value.length < 10) {
                Message('Error', 'Mobile Number contains atleast 10 digits', 'error');
              document.getElementById('<%= txtphonenumber.ClientID %>').value = "";
                document.getElementById('<%= txtphonenumber.ClientID %>').focus();
                return false;
            }
            if (!(secMobile.charAt(0) == "9" || secMobile.charAt(0) == "8" || secMobile.charAt(0) == "7" || secMobile.charAt(0) == "6")) {

                Message('Error', 'Mobile Number Starts with 6 or 7 or 8 or 9 only', 'error');
                document.getElementById('<%= txtphonenumber.ClientID %>').value = "";
               document.getElementById('<%= txtphonenumber.ClientID %>').focus();
                return false;
            }
        }
              
              if (document.getElementById('<%= txtEmailID.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Email-ID', 'error');
            document.getElementById('<%= txtEmailID.ClientID %>').focus();
            return false;
               }
               var secemail = document.getElementById('<%= txtEmailID.ClientID %>');
        var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;

        if (secemail.value != "" && !filter.test(secemail.value)) {
            Message('Error', 'Please Enter Valid E-mail ID', 'error');
            document.getElementById('<%= txtEmailID.ClientID %>').value = "";
                email.focus();
                return false;
            }
             
            return true;
            //Swal.fire({
            //    title: 'Are you sure?',
            //    text: 'Do you want Appoint Spl.Collector',
            //    icon: 'warning',
            //    showCancelButton: true,
            //    confirmButtonColor: '#3085d6',
            //    cancelButtonColor: '#d33',
            //    confirmButtonText: 'Yes'

            //}).then((result) => {
            //    if (result.isConfirmed) {
                  
            //        return true;

            //    }
            //    else {
            //        return false;
            //    }
            //})
          
        }
    </script>
    <style>
        #ContentPlaceHolder1_rdsia tbody,
        #ContentPlaceHolder1_rdsplcoll tbody {
            display: flex;
        }
    </style>
</asp:Content>
