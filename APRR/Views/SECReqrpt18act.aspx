<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="SECReqrpt18act.aspx.cs" Inherits="APRR.Views.SECReqrpt18act" %>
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
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
             <asp:Panel ID="pnlgrid" runat="server">
    
        <div class="">
            
            
                 <div class="grid_scroll">
                 <asp:GridView ID="grdstatus" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="false"   >
                     <HeaderStyle />
                     <Columns>
                         <asp:TemplateField HeaderText="Total Requests" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnktotal" runat="server" CommandName="Total" Text='<%# Eval("Total_Requests") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                            <asp:TemplateField HeaderText="Pending" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkopened" runat="server" CommandName="Pending" Text='<%# Eval("Pending") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                              <asp:TemplateField HeaderText="Forwarded to Collector" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkNotViewed" runat="server" CommandName="Forwarded_to_Collector" Text='<%# Eval("Forwarded") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                       
                       
                        </Columns>
                 </asp:GridView>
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
                              <asp:TemplateField HeaderText="District Name" HeaderStyle-Width="200px">
                                <ItemTemplate>
                                    <asp:Label ID="lbldistName" runat="server" Text='<%# Eval("DistName") %>' />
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
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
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
                                        <div class="col-md-3 f1bg st"><label class="formlabel ">Department Category:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lbldeptcatg" runat="server" >
                                            </asp:Label></div>
                                    </div>
                                    <div class="row nomar">
                                        <div class="col-md-3 f1bg"><label class="formlabel">Estimated Cost Of Project:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lblcost" runat="server" ></asp:Label></div>
                                        <div class="col-md-3 f1bg st"><label class="formlabel ">Submitted Date:</label></div>
                                        <div class="col-md-3 f2bg st"><asp:Label ID="lbldate" runat="server" ></asp:Label></div>
                                    </div>
                                    <br />
                                    <div class="color-bg">
                                    <div class="row">
                                        <div class="col-md-4"></div>
                                        <div class="col-md-4"><h6>Combined Sketch</h6> </div>
                                          <div class="col-md-4"><h6>DPR</h6> </div>
                                        
                                    </div>
                                    <div class="row" style="margin-bottom: 10px;">
                                         <div class="col-md-4"><h6 style="text-align: right;">Agriculture 1(A)</h6></div>
                                        <div class="col-md-4">
                                             <asp:HyperLink ID="hlagricombined" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                        </div>
                                          <div class="col-md-4"><asp:HyperLink ID="hlagridpr" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> </div>
                                    </div>
                                      <div class="row">
                                         <div class="col-md-4"><h6 style="text-align: right;">Non Agriculture 1(B)</h6></div>
                                        <div class="col-md-4">
                                             <asp:HyperLink ID="hlnonagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                        </div>
                                          <div class="col-md-4"><asp:HyperLink ID="hlnonagridpr" Target="_blank" runat="server"  CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink> </div>
                                    </div>
                                        </div>
                                        <%--<h6 class="text-left formmainheading" style="margin: 0px;">Project Address & Contact Details</h6>--%>
                            
                                        <div class="row" style="margin: 0px;">                                       

                                        <div class="col-xs-12 col-sm-6">
                                         
                                        </div>

                                        <div class="col-xs-12 col-sm-6">
                                            
                                        </div>
                                            
                                        <div class="col-xs-12 " style="padding:0px">
                                            <h6 class="text-center" style="margin: 74px 0px 0px;background: #e1e1e1;padding:12px">Requisition Report : &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server"  CssClass="btn btn-primary hl">View / Download</asp:HyperLink>
                                    </h6>
                                           <%-- <label class="formlabel">View/Download  :</label>
                                            <input id="btnview" type="button" value="Click Here" onclick="openModal();" />--%>
                                          <%-- <asp:LinkButton ID="lnkview" runat="server" Text="Click Here"></asp:LinkButton>--%>
                                        </div>
                                               
                                         
                                        
                                    </div>
                                </div>
                                </div>
                                <div class="col-md-6">
                                      
                                   <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;padding: 0px 10px;height:100%">
                                         <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" >View Notes <i class="fa fa-book"></i></asp:LinkButton>
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" >Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                       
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
                                
                         
                   
                
            <div class="row"> 
                <div class="col-md-12 text-right mb-btns">
                    <div style="margin-top:8px;float:right;">
                        <h5 class="aprov" style="float:left;margin-right:10px;font-weight:400;margin-top:5px ;margin-bottom:12px;" >
                            <asp:Label ID="lblstatus" runat="server" ForeColor="white" Visible="false">Approved</asp:Label>

                        </h5> 
                      
                       <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to Collector" style="display:none;margin-right:15px;float:left"/>
                                       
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
          
          
            
        </Triggers>
    </asp:UpdatePanel>
         </section>
    <link href="../assets/css/Datepicker.css" rel="stylesheet" />
      <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
     <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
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
            format: "dd/mm/yyyy",
            autoclose: true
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
                   text: 'Do you want Forward to Collector',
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
                $("#btnforward").prop("disabled", false);
            }
            else {
                $("#btnforward").prop("disabled", true);
               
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
   
    </script>
    <style>
        #ContentPlaceHolder1_rdsia tbody,
        #ContentPlaceHolder1_rdsplcoll tbody {
            display: flex;
        }
    </style>
</asp:Content>
