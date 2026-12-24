<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewDraftPNCOL.aspx.cs" Inherits="APRR.Views.ViewDraftPNCOL" %>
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
            height: 385px;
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
            margin-top: 00px !important;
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
        
        <div class="">
                        <div class="registrationform">  
                            
                               
                                <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;;margin-bottom:5px">
                                       <h6 class="text-center formmainheading" style="margin: 0px;">Project Details</h6>
                                        
                                          <div class="row nomar text_align_center">
                                        <div class="col-md-3 f1bg st"><label class="formlabel">Project Name:</label></div>
                                        <div class="col-md-3 f2bg">  <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                                </asp:DropDownList></div>
                                        <div class="col-md-3 f1bg st"><label class="formlabel">Requisition No.:</label></div>
                                        <div class="col-md-3 f2bg"><asp:DropDownList ID="ddlappno" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlapp_SelectedIndexChanged">
                                                    </asp:DropDownList></div>
                                    </div>
                                </div>
                                    </div>
                               
                             
                                                 
                            <div class="row">
                                <div class="col-md-6">
                                     <asp:Panel ID="pnlgrid" runat="server" Visible="false">
                                    <div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 0px">

                                     
                                        
                                      
                                           <div class="row nomar">
                                            <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found" Width="100%"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover"
                                            HorizontalAlign="Center" OnPreRender="gvPNLAO_PreRender" style="margin-bottom:0px;" OnRowDataBound="gvPNLAO_RowDataBound" OnRowCommand="gvPNLAO_RowCommand">

                                            <Columns>

                                                <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                                    <ItemTemplate>
                                                        <span>
                                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                            <%# Container.DataItemIndex+1 %>
                                                        </span>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                                <asp:TemplateField HeaderText="PN ID">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNId" runat="server" Width="150" Text='<%#Eval("PNID") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                           
<%--                                                <asp:TemplateField HeaderText="PN DATE">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNDate" runat="server" Width="150" Text='<%#Eval("PN_Date") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>--%>
                                           <asp:TemplateField HeaderText="Status">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblstatus" runat="server" Width="150" ></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <%--<asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("PN_FilePath") %>'/>
                                                        <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download Draft PN"></asp:HyperLink>--%>
                                                        <table>
                                                            <tr>
                                                                <td>
                                                                    <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("PN_FilePath") %>' />
                                                                    <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="English"></asp:HyperLink><br />
                                                                 </td>
                                                                <td>
                                                                    <asp:HiddenField ID="hdnpathtelugu" runat="server" Value='<%#Eval("TeluguPNdraftpath") %>' />
                                                                    <asp:HyperLink ID="hypnlinktelugu" runat="server" CssClass="btn btn-primary" Target="_blank" Text="Telugu"></asp:HyperLink>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Remarks" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                         <asp:HiddenField ID="hdnflag" runat="server" Value='<%#Eval("COL_PN_Draft_Flag") %>'/>
                                                        <asp:LinkButton ID="lnkviewadd" runat="server" CssClass="btn btn-primary" CommandName="ViewPN" CommandArgument='<%# Eval("PNID") %>'></asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                        </div>
                                    
                                        
                                    </div>
                                            </asp:Panel>
                                </div>
                                <div class="col-md-6">
                                       <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                  
                                             <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                      
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                          
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                         
                                                <iframe id="ipdf" runat="server"  scrolling="no"   width="100%"  class="" style="overflow:hidden;height:385px"  seamless="seamless"></iframe>
                                         
                                              

                                        </div>
                                            </div>
                                        
                                    </asp:Panel>
                                    
                        </div>
                                <div class="col-md-12">
                     <div class="row">
                               
                                   
                                      
                                           <div class="col-md-4"> 
                                                   
                                            
                                            </div>
                                          <div class="col-md-8 text-right">
                                              <div style="margin:auto;text-align:right;margin-top:10px">
                                                  
                                                     
                                                       
                                              <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back"
                                                 OnClick="lnkback_Click" style="float:right;"></asp:LinkButton> 
                                                       
                                                   
                                              <input id="btnforward" type="button" class="btn btn-success" value="Approve & Forward to LAO" style="display:none;float:right;margin-right:15px;"/>
                                             <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                    <h5 style="margin-top: 10px; float: right; margin-right: 15px">
                                            <asp:Label ID="lblstatus" runat="server" ForeColor="Green" Visible="false">Approved</asp:Label>

                                        </h5>
                                                     <asp:HiddenField ID="hdnstatus" runat="server" />
                                                      <asp:HiddenField ID="hdnregid" runat="server"/>
                                          <asp:HiddenField ID="hdnfilepath" runat="server"/>
                                              <asp:HiddenField ID="hdnflow" runat="server"/>
                                                  </div>
                                          
                                              
                                           
                                     
                                  
                             
                                  </div>  
                                        
                            </div> 
                                </div>
                    </div>
                           
            </div>
             <asp:HiddenField ID="hfpnid" runat="server" />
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
                   text: 'Do you want Forward  to LAO',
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
                     
                       $("[id*=btnreject]").click();
                     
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
