<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="SanctionsCOLApproval.aspx.cs" Inherits="APRR.Views.SanctionsCOLApproval" %>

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

        .outerCon {
            overflow: hidden;
        }

        .pnform {
            height: 480px !important;
        }

        .outerCon iframe {
            width: inherit;
            height: 412px;
            overflow-x: hidden;
            overflow-y: scroll;
        }

            .outerCon iframe::-webkit-scrollbar {
                display: none;
            }

        .icon {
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
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom: 10px;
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
            background-color: #ff7600 !important;
        }

        .justify-content-between.boxes a {
            width: 250px !important;
        }

        .normaltable {
            background-color: #2c587e !important;
            color: white !important;
            text-align: center !important;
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
            border-color: #245076 !important;
        }

        .btn-success {
            background: #309330 !important;
            border-color: #309330 !important;
        }

        #ContentPlaceHolder1_grdstatus a {
            color: blue !important;
            font-size: 20px;
        }

        textarea {
            height: 25em;
        }

        .forms1 h6 {
            margin: 10px 5px !important;
        }

        @media(max-width:420px) {
            #ContentPlaceHolder1_txtremarks {
                height: 368px !important;
            }

            .float-end .btn {
                width: 100% !important;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             
            
   
        
        <div class="">
                        <div class="registrationform">  
                            
                               
                                <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;;margin-bottom:5px">
                                       <h6 class="text-center formmainheading" style="margin: 5px;">Project Details</h6>
                                        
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
                               
                                  <asp:Panel ID="pnlform" runat="server" Visible="false">
                                                 
                            <div class="row">
                                <div class="col-md-6">
                                    
                                    <div class="forms1 outer-wrapper btn-font pnform" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 10px 0px 10px !important">

                                     
                                        
                                      
                                           <div class="">
                                               
                                              <div id="divBudgetDetails" runat="server" style="margin-top: 10px">

                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Administrative Sanctions :</h5>

                            </div>

                            <div class="row">
                                 <div class="col-md-6  mb-3">
                                    <label>GO/AS Order No.:</label>
                                    <asp:TextBox ID="txtASOrderNo" runat="server" ReadOnly="true" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    
                                </div>
                                 <div class="col-md-6  mb-3">
                                    <label>Date :</label>
                                    <asp:TextBox ID="txtASDate" runat="server" ReadOnly="true" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.:</label>
                                    <asp:TextBox ID="txtASAmount" runat="server" ReadOnly="true" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Upload GO/AS Order:</label>
                                    <asp:HyperLink ID="hlASDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>
                                    <asp:HiddenField ID="hdnASFilepath" runat="server" />
                                </div>
                                
                                
                            </div>
                           

                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Techinical Sanctions :</h5>

                            </div>

                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>GO/TS Order No.:</label>
                                    <asp:TextBox ID="txtTSOrderNo" runat="server" ReadOnly="true" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Date :</label>
                                    <asp:TextBox ID="txtTSDate" runat="server" ReadOnly="true" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.:</label>
                                    <asp:TextBox ID="txtTSAmount" runat="server" ReadOnly="true" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                     <label>Upload GO/TS Order:</label>
                                     <asp:HiddenField ID="hdnTSFilepath" runat="server" />

                                    <asp:HyperLink ID="hlTSDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>
                                    </div>
                                
                            </div>

                             
<asp:Panel ID="pnlbs" runat="server" Visible="false">

                            <div class="mb-2">

                                <h5 class="formmainheading" style="background: #245076; color: #fff; margin-top: 10px; font-size:14px">
                                    Budget Sanctions :</h5>

                            </div>

                            <div class="row">
                                <div class="col-md-6  mb-3">
                                    <label>GO/BS Order No.:</label>
                                    <asp:TextBox ID="txtBSOrderNo" runat="server" ReadOnly="true" CssClass="form-control" MaxLength="20"></asp:TextBox>
                                    
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Date :</label>
                                    <asp:TextBox ID="txtBSDate" runat="server" ReadOnly="true" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" Style="margin: 0px;"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                    <label>Amount in Sanction Order Rs.:</label>
                                    <asp:TextBox ID="txtBSAmount" runat="server" ReadOnly="true" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                                </div>
                                <div class="col-md-6  mb-3">
                                     <label>Upload GO/BS Order:</label>

                                     <asp:HiddenField ID="hdnBSFilepath" runat="server" />

                                    <asp:HyperLink ID="hlBSDocView" Target="_blank" CssClass="btn btn-primary" 
                                        runat="server" Visible="false">View / Download</asp:HyperLink>

                                </div>
                            </div>

                             </asp:Panel>

                        </div>
                                               
                                            
                                               
                                                                                              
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
                                               
                                            <asp:HiddenField ID="HiddenField1" runat="server" />
                                        <asp:HiddenField ID="HiddenField2" runat="server" />
                                           
                                            
                                         
                                </div>
                            </div>
                        </div>


                                <div class="col-md-12">
                     <div class="row">
                               
                                   
                                      
                                           <div class="col-md-4"> 
                                                   
                                            
                                            </div>
                                          <div class="col-md-8 text-right">
                                              <div style="margin:auto;text-align:right;margin-top:10px">
                                                    <h5 class="aprov" style="float:right;margin-right:10px;margin-left:5px;font-weight:400;margin-top:5px" >
                            <asp:Label ID="lblstatus" runat="server" ForeColor="white" Visible="false">Approved</asp:Label>

                        </h5>
                                                     
                                                       
                                              <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back"
                                                  style="float:right;"></asp:LinkButton> 
                                                       
                                                     <asp:Button ID="btnBSSubmit" runat="server" class="btn btn-primary" Text="Submit Budget Sanctions" OnClientClick="return ValidateBS(event);" Style="margin-right: 15px" OnClick="btnBSSubmit_Click" Visible="false" />
                                <asp:Button ID="btnSubmit" runat="server" class="btn btn-primary" Text="Submit AS & TS" OnClientClick="return validatedata(event);" Style="margin-right: 15px" OnClick="btnSubmit_Click" />

                                            <%--   <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to JC" style="display:none;margin-right:15px;float:right"/>
                                              <input id="btnclarify" type="button" class="btn btn-success" value="Approve" style="display:none;float:right;margin-right:15px"/>--%>
                                                   <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                     <asp:Button ID="btnreject" runat="server" CssClass="btn btn-danger" Text="Clarification Required from Registration Body"
                                                 style="display:none;float:right;margin-right:15px"></asp:Button>
                                                    <h5 style="margin-top: 10px; float: right; margin-right: 15px">
                                            <asp:Label ID="Label1" runat="server" ForeColor="Green" Visible="false">Approved</asp:Label>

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
                                      </asp:Panel>
                           
            </div>
             <asp:HiddenField ID="hfpnid" runat="server" />
              <asp:HiddenField ID="hfname" runat="server"/>
               <asp:HiddenField ID="hfdesignation" runat="server"/>
               <asp:HiddenField ID="hfuserid" runat="server"/>
  
                 
        </ContentTemplate>
        <Triggers>
            
            <asp:PostBackTrigger ControlID="ddlappno" />
             <asp:PostBackTrigger ControlID="ddlProjectName" />
            <asp:PostBackTrigger ControlID="btnreject" />
             <asp:PostBackTrigger ControlID="btnaccept" />
         <asp:PostBackTrigger ControlID="lnkaddnotes" />
              <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="lnkviewpdf" />
          <%-- <asp:PostBackTrigger ControlID="gvPNLAO" />--%>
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
                   text: 'Do you want Forward to JC',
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
        if (document.getElementById('<%= hdnstatus.ClientID %>').value === '16') {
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

    </script>
</asp:Content>
