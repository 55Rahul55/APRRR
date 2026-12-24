<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="RRPAApproval.aspx.cs" Inherits="APRR.Views.RRPAApproval" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
            /*.form-group {
            position: relative;
        }
        .viewbtn a {
            position: absolute;
            right: 0px;
            bottom: 0px;
            padding: 8px;
            min-width: 70px;
        }*/
        .viewbtn {
            display: flex;
            justify-content: space-between
        }
            .viewbtn input {
                max-width: 50% !important;
            }
        .outerCon{
    overflow:hidden;
 
}
        #ContentPlaceHolder1_pnlupload input{margin-bottom:0px}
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
            height: 453px;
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
        .outer-wrapper{
            height:530px !important;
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
                            <div class="col-md-12 nomar">
                               
                                <div class="">
                                    <div class="forms1 text_align_center" style="border: 2px solid #2c587e; border-radius: 5px;margin-bottom:2px">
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
                                            <asp:DropDownList ID="ddlappno" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlappno_SelectedIndexChanged">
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
                                           <asp:Panel ID="pnlcontent" runat="server" Visible="false">
                                               <div class="row">
                                <div class="col-md-6 mb-pdr" style="padding-right:0px">
                                    <asp:Panel ID="pnlupload" runat="server" Visible="false">
                                    <div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 0px">

                                     
                                        
                                      
                                           <div class="" style="overflow:initial !important;">
                                            
                                               
                                                        
                                             <div class="row mt-5">
                                                 <div class="col-md-12 mb-1">
                                            <div class="form-group viewbtn">
                                                <label class="formlabel">Draft R&R Scheme<span style="color:red">*</span>:</label>
                                                   <asp:HyperLink ID="hy_rr_scheme" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" >View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_rr_scheme" runat="server" CssClass="form-control"   />
                                              
                                            </div>
                                              
                                        </div>
                                                  <div class="col-md-12 mb-1">
                                            <div class="form-group viewbtn">
                                                <label class="formlabel">Gramsabha Resolution<span style="color:red">*</span>:</label>
                                                   <asp:HyperLink ID="hy_gram_Resolution" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" >View / Download</asp:HyperLink>
                                                <asp:FileUpload ID="file_gramsabha_Resolution" runat="server" CssClass="form-control"   />
                                              
                                            </div>
                                              
                                        </div>
                                           <div class="col-md-12 mb-1">
                                            <div class="form-group viewbtn">
                                                <label class="formlabel">Scheme Proforma<span style="color:red">*</span>:</label>
                                                   <asp:HyperLink ID="hyScheme_Proforma" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank" >View / Download</asp:HyperLink>
                                              
                                            </div>
                                              
                                        </div>
                                           <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Scheme Tables<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyScheme_Tables" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                               
                                            </div>
                                           </div>
                                           <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-I<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_I" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                              
                                            </div>
                                           </div>
                                         <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-II<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_II" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                              
                                            </div>
                                           </div>
                                                 <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-III<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_III" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                              
                                            </div>
                                           </div>    
                                                    <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-IV<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_IV" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                               
                                            </div>
                                           </div>    
                                                   <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-V<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_V" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                                
                                            </div>
                                           </div>    
                                                  <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-VI<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_VI" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                               
                                            </div>
                                           </div>    
                                                  <div class="col-md-12 mb-1">
                                                  <div class="form-group viewbtn">
                                                <label class="formlabel">Annexure-VII<span style="color:red">*</span>:</label>
                                                      <asp:HyperLink ID="hyAnnexure_VII" runat="server" CssClass="btn btn-primary" Visible="false" Target="_blank">View / Download</asp:HyperLink>
                                               
                                            </div>
                                           </div>    
                                        </div>
                                                 
                                                       
                                                 
                                                  
                                               
                                        </div>
                                    
                                        
                                    </div>
                                             </asp:Panel>   
                                </div>
                                <div class="col-md-6">
                                     <asp:HiddenField ID="hfpnid" runat="server" />
                                       <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server" Visible="false">
                                        <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:530px !important">
                                          <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                  
                                             <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click" >Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                     
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                          
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                          <asp:Panel ID="pnlsign" runat="server">
                                                <div style="height:467px;overflow: auto; width: 100%; background-color: #b1f0b1; border-color:#309330; border-style:solid; border-width:thick;position: relative;" >
                                <br />
                       
                                <asp:Literal ID="liremarks" runat="server"></asp:Literal>
                            </div>
                                            </asp:Panel>
                                             
                                        </div>
                                            
                                        
                            </div>
                                    </asp:Panel>
                                    
                        </div>
                                <div class="col-md-12">
                       <div class="row">
                               
                                   
                                      
                                           <div class="col-md-4"> 
                                                  
                                            
                                            </div>
                                          <div class="col-md-8" style="margin-top:10px">
                                              <div>
                                                  
                                                     
                                                      
                                                   
                                                       <div  style="margin-top:8px;float:right;">
                                                            <h5 class="aprov" style="float:left;margin-right:10px;font-weight:400;margin-top:5px ;margin-bottom:12px;" >
                            <asp:Label ID="lblflowstatus" runat="server" ForeColor="white" Visible="false"></asp:Label>

                        </h5> 
                                                        <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back" style="float:right;"
                                                 OnClick="lnkback_Click"></asp:LinkButton>  
                                              <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to Collector" style="display:none;float:right;margin-right:15px"/>
                                               <input id="btnreturn" type="button" class="btn btn-primary" value="Sign & Return to RRO" style="display:none;float:right;margin-right:15px"/>
                                              <input id="btnforwardstatus" type="button" class="btn btn-success" value="Forwarded to Collector" style="display:none;float:right;margin-right:15px" disabled/>
                                               <input id="btnreturnstatus" type="button" class="btn btn-primary" value="Returned to RRO" style="display:none;float:right;margin-right:15px" disabled/>

                                                            <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                             <asp:Button ID="btnreturntorro" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnreturntorro_Click" Style="display: none;float:right;margin-right:15px"></asp:Button>
                                                  </div>   
                                                      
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
         <asp:PostBackTrigger ControlID="btnreturntorro" />
              <asp:PostBackTrigger ControlID="lnkback" />
            <asp:PostBackTrigger ControlID="lnkviewpdf" />
          <asp:PostBackTrigger ControlID="lnkaddnotes" />
             <asp:PostBackTrigger ControlID="ddlpns" />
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
                var file_rr_scheme = document.getElementById('<%= file_rr_scheme.ClientID %>');
                if (file_rr_scheme.value == "" || file_rr_scheme.value == null) {
                    Message('Error', 'Please Upload Draft R&R Scheme Proforma', 'error');
                document.getElementById('<%= file_rr_scheme.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_rr_scheme != null && file_rr_scheme.files != null && file_rr_scheme.files.length > 0 && typeof (file_rr_scheme.files) != undefined) {
                    if (file_rr_scheme.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }

                var file_gramsabha_Resolution = document.getElementById('<%= file_gramsabha_Resolution.ClientID %>');
                if (file_gramsabha_Resolution.value == "" || file_gramsabha_Resolution.value == null) {
                    Message('Error', 'Please Upload Gramsabha Resolution', 'error');
                document.getElementById('<%= file_gramsabha_Resolution.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_gramsabha_Resolution != null && file_gramsabha_Resolution.files != null && file_gramsabha_Resolution.files.length > 0 && typeof (file_gramsabha_Resolution.files) != undefined) {
                    if (file_gramsabha_Resolution.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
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
                   text: 'Do you want Forward  to Collector',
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

            $("#btnreturn").click(function () {
                var file_rr_scheme = document.getElementById('<%= file_rr_scheme.ClientID %>');
                if (file_rr_scheme.value == "" || file_rr_scheme.value == null) {
                    Message('Error', 'Please Upload Draft R&R Scheme Proforma', 'error');
                document.getElementById('<%= file_rr_scheme.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_rr_scheme != null && file_rr_scheme.files != null && file_rr_scheme.files.length > 0 && typeof (file_rr_scheme.files) != undefined) {
                    if (file_rr_scheme.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }

                var file_gramsabha_Resolution = document.getElementById('<%= file_gramsabha_Resolution.ClientID %>');
                if (file_gramsabha_Resolution.value == "" || file_gramsabha_Resolution.value == null) {
                    Message('Error', 'Please Upload Gramsabha Resolution', 'error');
                document.getElementById('<%= file_gramsabha_Resolution.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_gramsabha_Resolution != null && file_gramsabha_Resolution.files != null && file_gramsabha_Resolution.files.length > 0 && typeof (file_gramsabha_Resolution.files) != undefined) {
                    if (file_gramsabha_Resolution.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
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
                   text: 'Do you want Return  to RRO',
                   icon: 'warning',
                   showCancelButton: true,
                   confirmButtonColor: '#3085d6',
                   cancelButtonColor: '#d33',
                   confirmButtonText: 'Yes'

               }).then((result) => {
                   if (result.isConfirmed) {
                       object.status = true;
                     
                       $("[id*=btnreturntorro]").click();
                     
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
                $("#btnreturn").css("display", "block");

            }
            else {
                $("#btnforward").css("display", "none");
                $("#btnreturn").css("display", "none");
               <%-- var status = document.getElementById('<%= hdnstatus.ClientID %>').value;
                if (status == "5") {

                    $("#btnforward").css("display", "none");
                    $("#btnreturn").css("display", "none");
                }--%>
               
            }
        }
    </script>
</asp:Content>
