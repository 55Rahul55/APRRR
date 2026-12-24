<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewDDLAO.aspx.cs" Inherits="APRR.Views.ViewDDLAO" %>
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
        /*.aspNetDisabled {
            background: #a4c1ed !important;
            cursor: default !important;
            pointer-events: none !important;
            border: 1px solid #a4c1ed !important;
        }*/

        /*#ContentPlaceHolder1_hlDocumentView {
            color: blue !important;
        }*/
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
            padding: 0px;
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

    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             
            
    <asp:Panel ID="pnlform" runat="server" >
        
        <div class="container">
                        <div class="registrationform">  
                            <div class="row nomar">
                                
                                <div class="col-md-12 pd">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                       <h6 class="text-center formmainheading" style="margin: 0px;">Project Details</h6>
                                        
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
                                <div class="col-md-2">

                                </div>
                            </div>   
                                            
                            <div class="row">
                                <div class="col-md-12">
                                     <asp:Panel ID="pnlgrid" runat="server" Visible="false">
                                    <div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 0px;overflow-x:auto">

                                     
                                        
                                      
                                           <div class="row nomar">
                                            <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found" Width="100%"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover"
                                            HorizontalAlign="Center"  style="margin-bottom:0px" OnPreRender="gvPNLAO_PreRender" OnRowDataBound="gvPNLAO_RowDataBound" OnRowCommand="gvPNLAO_RowCommand">

                                            <Columns>

                                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                                    <ItemTemplate>
                                                        <span>
                                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                 <asp:TemplateField HeaderText="Status">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstatus" runat="server" Width="150" ></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                                                                  <asp:TemplateField HeaderText="Approved Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNDate" runat="server" Width="150" Text='<%#Eval("COL_DD_Final_Date") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="PN No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNId" runat="server" Width="150" Text='<%#Eval("PNID") %>'></asp:Label>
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

                                                   <asp:TemplateField HeaderText="DD No.">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDDId" runat="server" Width="150" Text='<%#Eval("DDID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                  <asp:TemplateField HeaderText="View / Download DD" ItemStyle-HorizontalAlign="Center" >
                                                    <ItemTemplate>
                                                            <table>
                                                                    <tr>
                                                                        <td>
                                                                   <asp:HiddenField ID="hdnflag" runat="server" Value='<%#Eval("COL_DD_Final_Flag") %>'/>
                                                        <asp:HiddenField ID="hdnddpath" runat="server" Value='<%#Eval("COL_DD_Approval_FilePath") %>'/>
                                                        <asp:HyperLink ID="hyddlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download DD"></asp:HyperLink>
                
                                                                        </td>
                                                                        <td>
                                                                            <asp:HiddenField ID="hdnddpathtelugu" runat="server" Value='<%#Eval("TeluguDDfinalpath") %>' />
                                                                            <asp:HyperLink ID="hyddlinktelugu" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Telugu"></asp:HyperLink>


                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                     
                                                        <%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                     
                                           
                                            
                                              <%--     <asp:TemplateField HeaderText="Remarks" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        
                                                        <asp:LinkButton ID="lnkviewadd" runat="server" CssClass="btn btn-primary" CommandName="ViewPN" CommandArgument='<%# Eval("DDID") %>'></asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                            </Columns>
                                        </asp:GridView>
                                        </div>
                                    
                                        
                                    </div>
                                            </asp:Panel>
                                     <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfregid" runat="server" />
                                     <asp:HiddenField ID="hdnstatus" runat="server" />
                                     <asp:HiddenField ID="hdnfilepath" runat="server" />
                                    
                                </div>
                                <%--<div class="col-md-5">
                                      
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" Visible="false" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                        <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                  
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;height:444px">

                                          
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                         
                                                <iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden"  seamless="seamless"></iframe>
                                         
                                              

                                        </div>
                                               
                                        
                            </div>
                                         <div class="row">
                                <div class="col-md-4"></div>
                                <div class="col-md-8">
                                    <div style="margin: auto; float: right;margin-top:10px">
                                         <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" style="float:right"
                                                 OnClick="lnkback_Click"></asp:LinkButton> 
                                                            <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                       
                                                  
                                                      
                                                     
                                                    
                                                     <asp:HiddenField ID="hdnstatus" runat="server" />
                                                      <asp:HiddenField ID="hdnregid" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                                        <h5 style="margin-top: 10px; float: left; margin-right: 10px">
                                            <asp:Label ID="lblstatus" runat="server" ForeColor="Green" Visible="false">Approved</asp:Label>

                                        </h5>
                                    </div>
                                </div>
                            </div>
                                    </asp:Panel>
                                    
                        </div>--%>
                     
                    </div>
                            
                              
                           
            </div>
              <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
             <asp:HiddenField ID="hfddid" runat="server"/>
               
    </asp:Panel>
                 
        </ContentTemplate>
        <Triggers>
            
            <asp:PostBackTrigger ControlID="ddlappno" />
             <asp:PostBackTrigger ControlID="ddlProjectName" />
          <%--   <asp:PostBackTrigger ControlID="btnaccept" />
         <asp:PostBackTrigger ControlID="lnkaddnotes" />
              <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="lnkviewpdf" />--%>
            <asp:PostBackTrigger ControlID="ddlpns" />
         <asp:PostBackTrigger ControlID="gvPNLAO" />
        </Triggers>
    </asp:UpdatePanel>
    </section>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
            $(function () {
           $("#btnforward").click(function () {
         <%--   if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }--%>
               <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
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
                     
                       $("[id*=btnaccept]").click();
                     
                   }
               })
              
           });
                  $("#btnclarify").click(function () {
         <%--   if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
                 }--%>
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
                     
                       $("[id*=btnreject]").click();
                     
                   }
               })
              
                  });
                $("#btnlao").click(function () {
          <%--  if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
                 }--%>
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
                     
                       $("[id*=btnfowardLAO]").click();
                     
                   }
               })
              
           });
            });

  
   
     
    </script>
    <script>
        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");

            }
            else {

                $("#btnforward").css("display", "none");
            }
        }
    </script>
</asp:Content>
