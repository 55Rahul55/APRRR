<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" MaintainScrollPositionOnPostback="true"
     CodeBehind="DeterminationofMVRequests.aspx.cs" Inherits="APRR.Views.DeterminationofMVRequests" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style>
        
        .outerCon{
    overflow:hidden;
 
}
      .disablesubmit{
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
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
            height: 355px;
            box-shadow: 0px 0px 10px #918c8c;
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
    
        #ContentPlaceHolder1_gvMVRequests thead tr  th {
            background: #2c587e !important;
            color: #fff;

        }
         #ContentPlaceHolder1_gvMVRequests tbody tr  th {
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
        .outerCon textarea{background:#cbffe7;}
        .outerCon textarea:focus{background:#cbffe7 !important;}
       
     
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             <asp:Panel ID="pnlgrid" runat="server" style="position: relative;">
    
        <h5 class="formmainheading">Determination of Market Value</h5>
                 <span  style="float: right;margin-bottom:10px">

                     <%--<asp:Button ID="btnNew" runat="server" Text="New" style="outline:none; border:none; background:transparent;width: 0px; padding: 0px;margin: 0px;" OnClick="btnNew_Click"  
                                /> <i class="fa fa-plus"></i>--%>
                     <asp:Button ID="btnNew" runat="server" Text="New" class="btn btn-primary"  OnClick="btnNew_Click"  />
                    
                 </span>
          <div class="">
             
        <div class="row" style="margin: 0px;width:100%">
              <asp:HiddenField ID="hfuserid" runat="server"/>
            <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
            <asp:HiddenField ID="hfrole" runat="server"/>
         
            
            <div style="width:100%;background: #fff;box-shadow: 0px 9px 19px #a39f9f; border-top:5px solid #384b8f; padding:10px">
               <asp:GridView ID="gvMVRequests" ShowHeaderWhenEmpty="true" runat="server" Width="100%" 
                        AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                        HorizontalAlign="Center" OnPreRender="gvMVRequests_PreRender" Font-Bold="True" 
                     OnRowDataBound="gvMVRequests_RowDataBound"  >
                      <%-- //ProjectID,b.Project_Name,a.RequisitionNo,a.PIN,a.DD_Id,a.DeterminationOfMarketValueBy
//,Land_Parcel_SurveyNo,Confirmation_Flag as Status, LandType--%>
                        <Columns>

                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="30px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                </ItemTemplate>
                                <HeaderStyle HorizontalAlign="Center" Width="30px" />
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                    <asp:Label ID="lblProjectID" runat="server" Visible="false" Text='<%# Eval("ProjectID") %>' />
                                    <%--<asp:Label ID="lblLandType" runat="server" Visible="false" Text='<%# Eval("LandType") %>' />--%>
                                    <asp:Label ID="lblAward_No" runat="server" Visible="false" Text='<%# Eval("Award_No") %>' />
                                    
                                </ItemTemplate>
                                <HeaderStyle Width="200px" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Land Type" HeaderStyle-Width="50px">
                                <ItemTemplate>
                                    
                                    <asp:Label ID="lblLandType" runat="server" Text='<%# Eval("LandType") %>' />
                                    
                                    
                                </ItemTemplate>
                                <HeaderStyle Width="50px" />
                            </asp:TemplateField>
                                <asp:TemplateField HeaderText="Requisition No" HeaderStyle-Width="150px">
                                <ItemTemplate>
                                    <asp:Label ID="lblRequisitionNo" runat="server"  Text='<%# Eval("RequisitionNo") %>' />
                                 
                                </ItemTemplate>
                                    <HeaderStyle Width="150px" />
                            </asp:TemplateField>
                                
                                <asp:TemplateField HeaderText="PN ID" HeaderStyle-Width="120px">
                                <ItemTemplate>
                                    <asp:Label ID="lblPIN" runat="server" Text='<%# Eval("PIN") %>' />
                                </ItemTemplate>
                                    <HeaderStyle Width="120px" />
                            </asp:TemplateField>
                               <asp:TemplateField HeaderText="DD No" HeaderStyle-Width="120px">
                                <ItemTemplate>
                                    <asp:Label ID="lblDD_Id" runat="server" Text='<%# Eval("DD_Id") %>' />
                                </ItemTemplate>
                                   <HeaderStyle Width="120px" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Determination of Market value by" HeaderStyle-Width="120px">
                                <ItemTemplate>
                                    <asp:Label ID="lblDeterminationOfMarketValueBy" runat="server" Text='<%# Eval("DeterminationOfMarketValueBy") %>' />
                                </ItemTemplate>
                                <HeaderStyle Width="120px" />
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Land Parcel" HeaderStyle-Width="120px">
                                <ItemTemplate>
                                    <asp:Label ID="lblLand_Parcel_SurveyNo" runat="server" Text='<%# Eval("Land_Parcel_SurveyNo") %>' />
                                </ItemTemplate>
                                <HeaderStyle Width="120px" />
                            </asp:TemplateField>
                             <asp:TemplateField HeaderText="Status" HeaderStyle-Width="100px">
                                <ItemTemplate>
                                    <asp:Label ID="lblstatus" runat="server"  />
                                    <asp:HiddenField ID="hdnStatus" runat="server" Value='<%# Eval("Status") %>' />
                                </ItemTemplate>
                                 <HeaderStyle Width="100px" />
                            </asp:TemplateField>
                          
                              <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center" HeaderStyle-Width="190px">
                                <ItemTemplate>
                                  
                                   <asp:LinkButton ID="lnkupdate" runat="server"  CssClass="btn btn-primary"  
                                       CommandName="Submitview" Text="View" OnClick="lnkupdate_Click"></asp:LinkButton>
                                    &nbsp;&nbsp;
                                    <asp:Button ID="btnDelete" runat="server"  CssClass="btn btn-danger" OnClientClick="return confirm('Do you want to Delete this record?');" 
                                        Text="Delete" OnClick="btnDelete_Click"></asp:Button>
                                  
                                </ItemTemplate>
                                  <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>
                        
                         
                        
              
                        </Columns>
                    </asp:GridView>
                </div>
           </div>
              </div>

    
          </asp:Panel>
             
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="gvMVRequests" />
           
         
             <%--<asp:PostBackTrigger ControlID="lnknotviewed" />--%>
           
       
     
        </Triggers>
    </asp:UpdatePanel>
    </section>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    
</asp:Content>
