<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="DDGenerationPNWise.aspx.cs" Inherits="APRR.Views.DDGenerationPNWise" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        @media(max-width:420px){
            .mb-btn .btn{
                width:100% !important;margin-bottom:5px;
            }
        }
        .btn-font{
            padding:0px !important;
        }
          #ContentPlaceHolder1_gvPNLAO tbody tr  th {
            background: #2c587e !important;
            color: #fff;
            text-align:center;
        }
          .card-style1{
              padding-top:10px !important;
          }
            .card-style1 .form-control {
                margin-bottom: 10px !important;
            }
          .contact-box{
              padding-bottom:0px !important;
          }
        .out-wrapper,
        .outer-wrapper {
            margin: 0px 0px;
            padding: 0px;
        }
           .modal {
        position: fixed;
        z-index: 998;
        height: 100% !important;
        width: 100% !important;
        top: 0;
        display: block;
        background-color: Black !important;
        filter: grayscale(100%);
        opacity: 0.6;
    }
          .loading {
        font-family: Arial;
        font-size: 10pt;
        border: 5px solid #245076;
        width: 200px;
        height: 100px;
        display: none;
        position: fixed;
        background-color: #fff;
        z-index: 999;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <div class="loading" align="center">
    <b>Generating DD. Please wait..</b><br />
    <br />
        <img src="../assets/images/loader.gif" />
   
</div>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
     <asp:HiddenField ID="hfregid" runat="server" />
     <asp:HiddenField ID="hfappid" runat="server" />
      <asp:HiddenField ID="hfddid" runat="server" />
     <asp:HiddenField ID="hfpnid" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">DD Generation (Draft) & Schedules </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>



                        <div class="row">
                             <div class="col-sm-4">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" >
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                           
                      <div class="col-sm-4">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlappno" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlappno_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                           
                        

                        </div>
                        <asp:Panel ID="pnlpns" runat="server" Visible="false">
                            <div class="row" style="margin: 0px;">  

                                         </div>
                                         <div class="col-xs-12">
                                             <div class="mb-grid btn-font" style="padding:0px !importants">
                                             <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true" EmptyDataText="No Records Found" Width="100%"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover"
                                            HorizontalAlign="Center"   OnRowDataBound="gvPNLAO_RowDataBound" OnRowCommand="gvPNLAO_RowCommand">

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
                                           
                                                <asp:TemplateField HeaderText="PRELIMINARY NOTIFICATION" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("COL_PN_Approval_FilePath") %>'/>
                                                        <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download"></asp:HyperLink>
                                                        <%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                   <asp:TemplateField HeaderText="Action"  ItemStyle-HorizontalAlign="Center" >
                                                    <ItemTemplate>
                                                        <asp:LinkButton ID="lnkView" runat="server" Width="200" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="Click here for Schedules"></asp:LinkButton>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                            </Columns>
                                        </asp:GridView>
                                         </div>
                                             </div>
                            </div>
                        </asp:Panel>
                        <asp:Panel ID="pnllaorecords" runat="server" Visible="false">
                                  <div class="">
 <h5 class="formmainheading">Agriculture</h5>

                    <div class="outer-wrapper">

                        
<div class="">
    <div class="table-responsive">
<asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                            Width="100%"  OnPreRender="gvAGFinal_PreRender" ShowHeaderWhenEmpty="true">

                            <Columns>
                                <asp:TemplateField HeaderText="Select" >
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnidkagri" runat="server" Value='<%#Eval("Agri_Child_ID_LAO") %>' />
                                     <asp:HiddenField ID="hdnpnfagagri" runat="server" Value='<%#Eval("DD_Flag") %>' />
                                        <asp:CheckBox ID="chkpn" runat="server" Checked='<%#Eval("DD_Flag").ToString()=="Y"?true:false %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                    <ItemTemplate>
                                        <span>
                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                            <%# Container.DataItemIndex+1 %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                              

                            

                                <asp:TemplateField HeaderText="RSR Survey No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             

                             
                              
                             
                            
                              
                                <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Father/Husband Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>

                                 <asp:TemplateField HeaderText="Aadhar No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAadharNo" runat="server" Width="140" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Owner Extent in Acres">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="Area under requisition(in Acres)">
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnagriAreaunderRequisition" runat="server" Value='<%#Eval("AreaUnderRequisition") %>' />
                                        <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            
                             
                            </Columns>
                        </asp:GridView>
        </div>
</div>


                   

                     

                        


                    </div>
                               </div>
                              <div id="divagritotal" style="display:none">
                                <div class="row">
                                 <div class="col-md-12 text-center">
 <h6 >Total Area under requisition(in Acres) : &nbsp;&nbsp;<span style="color:#003f6f"><strong><asp:Label ID="lbltotalagriarea" runat="server"></asp:Label></strong>  </span></h6>  </div>
                            </div>
                            </div>
                         <div class="">
                             <h5 class="formmainheading">Non-Agriculture</h5>
                               <div class="out-wrapper">
                                   <div class="">
                                        <div class="table-responsive">
                                       <asp:GridView ID="GrdNonagri" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                            Width="100%"  OnPreRender="GrdNonagri_PreRender" ShowHeaderWhenEmpty="true">

                            <Columns>
                                  <asp:TemplateField HeaderText="Select" >
                                    <ItemTemplate>
                                         <asp:HiddenField ID="hdnidknonagri" runat="server" Value='<%#Eval("NonAgri_Child_ID_LAO") %>' />
                                          <asp:HiddenField ID="hdnpnfagnonagri" runat="server" Value='<%#Eval("DD_Flag") %>' />
                                        <asp:CheckBox ID="chknonpn" runat="server" Checked='<%#Eval("DD_Flag").ToString()=="Y"?true:false %>' />
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                    <ItemTemplate>
                                        <span>
                                            <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                            <%# Container.DataItemIndex+1 %>
                                        </span>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             

                             

                           
                              
                                <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Father/Husband Name">
                                    <ItemTemplate>
                                        <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="House No/Plot No">
                                            <ItemTemplate>
                                                <asp:Label ID="lblKhathaNo" runat="server" Width="120" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                            </ItemTemplate>
                                        </asp:TemplateField>
                               <asp:TemplateField HeaderText="Aadhar No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblAadharNo" runat="server" Width="140" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Owner Extent in Acres">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="Area under requisition(in Acres)">
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnnonagriAreaunderRequisition" runat="server" Value='<%#Eval("AreaUnderRequisition") %>' />
                                        <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             
                            </Columns>
                        </asp:GridView>
                                            </div>
                                   </div>
                                   
                               </div>
                             </div>
                              <div id="divnonagritotal" style="display:none">
                                <div class="row">
                                 <div class="col-md-12 text-center">
 <h6 >Total Area under requisition(in Acres) : &nbsp;&nbsp;<span style="color:#003f6f"><strong><asp:Label ID="lblnonagritotal" runat="server"></asp:Label></strong>  </span></h6>  </div>
                            </div>
                            </div>
                        </asp:Panel>                     
                               <div class="row">
                            <div class="d-flex justify-content-end mb-btn" style="column-gap: 5px;margin-top:10px">
                              
                                  <asp:Button ID="btnGenerate" runat="server" class="btn btn-success" Text="Generate DD" OnClientClick="return Validateagrinonagri(this);"  Visible="false" style="margin-right:15px"/>
                               <asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                                 <asp:Button ID="btnnext" runat="server" class="btn btn-danger" Text="Back"  OnClick="btnnext_Click"  />
                             <asp:Button ID="Button1" runat="server" class="btn btn-danger" Text="Back"  OnClick="Button1_Click" style="display:none"  />
                                <asp:HiddenField ID="hdnurl" runat="server" />
                                

                            </div>
                        </div>
                
        
                    </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />

                     <asp:PostBackTrigger ControlID="gvPNLAO" />
                         <asp:PostBackTrigger ControlID="Button1" />
                     
                        <asp:PostBackTrigger ControlID="btnGenerate" />

                    </Triggers>
                </asp:UpdatePanel>
            
             

                
            </div>
        </div>
    </section>
    
<br />
<br />
      <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
       <script type="text/javascript">
        var modal, loading;
        function ShowProgress() {
            modal = document.createElement("DIV");
            modal.className = "modal";
            document.body.appendChild(modal);
            loading = document.getElementsByClassName("loading")[0];
            loading.style.display = "block";
            var top = Math.max(window.innerHeight / 2 - loading.offsetHeight / 2, 0);
            var left = Math.max(window.innerWidth / 2 - loading.offsetWidth / 2, 0);
            loading.style.top = top + "px";
            loading.style.left = left + "px";
        };

        function HideProgress() {
            document.body.removeChild(modal);
            loading.style.display = "none";
        };
        $(function () {

            $('#ContentPlaceHolder1_gvAGFinal').on('change', 'input', function () {
                var total = 0;
                jQuery($("#ContentPlaceHolder1_gvAGFinal").dataTable().fnGetNodes()).each(function () {
                    var pnflag = $(this).closest('tr').find('[id*=hdnpnfagagri]').val();
                    var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                    var hdnagriAreaunderRequisition = $(this).closest('tr').find('[id*=hdnagriAreaunderRequisition]').val();
                    if (pnflag == 'N' && chkpn == true) {
                        total += parseFloat(hdnagriAreaunderRequisition);
                    }
                });
                if (total > 0) {
                    $("#divagritotal").css("display", "block");
                    $("#ContentPlaceHolder1_lbltotalagriarea").text(total.toFixed(4));
                }
                else {
                    $("#divagritotal").css("display", "none");
                    $("#ContentPlaceHolder1_lbltotalagriarea").text("0.0");
                }
            });
            $('#ContentPlaceHolder1_GrdNonagri').on('change', 'input', function () {
                var total = 0;
                jQuery($("#ContentPlaceHolder1_GrdNonagri").dataTable().fnGetNodes()).each(function () {
                    var pnflag = $(this).closest('tr').find('[id*=hdnpnfagnonagri]').val();
                    var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                    var hdnagriAreaunderRequisition = $(this).closest('tr').find('[id*=hdnnonagriAreaunderRequisition]').val();
                    if (pnflag == 'N' && chkpn == true) {
                        total += parseFloat(hdnagriAreaunderRequisition);
                    }
                });
                if (total > 0) {
                    $("#divnonagritotal").css("display", "block");
                    $("#ContentPlaceHolder1_lblnonagritotal").text(total.toFixed(4));
                }
                else {
                    $("#divnonagritotal").css("display", "none");
                    $("#ContentPlaceHolder1_lblnonagritotal").text("0.0");
                }
            });
        });
        function Validateagrinonagri(e) {
            var lstagri = [];
            var lstnonagri = [];

            // BtnLoading(e);
            jQuery($("#ContentPlaceHolder1_gvAGFinal").dataTable().fnGetNodes()).each(function () {
                var pnflag = $(this).closest('tr').find('[id*=hdnpnfagagri]').val();
                var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                var agriid = $(this).closest('tr').find('[id*=hdnidkagri]').val();
                if (pnflag == 'N' && chkpn == true) {
                    lstagri.push(agriid);
                }
            });
            jQuery($("#ContentPlaceHolder1_GrdNonagri").dataTable().fnGetNodes()).each(function () {
                var pnflag = $(this).closest('tr').find('[id*=hdnpnfagnonagri]').val();
                var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                var agriid = $(this).closest('tr').find('[id*=hdnidknonagri]').val();
                if (pnflag == 'N' && chkpn == true) {
                    lstnonagri.push(agriid);
                }
            });
            console.log(lstagri);
            console.log(lstnonagri);
            if (lstagri.length > 0 || lstnonagri.length > 0) {
                ShowProgress();
                $.ajax({
                    url: 'DDGenerationPNWise.aspx/GenerateDDs',
                    method: 'post',
                    data: '{lstagri: ' + JSON.stringify(lstagri) + ',lstnonagri: ' + JSON.stringify(lstnonagri) + ',pnid:"' + document.getElementById("ContentPlaceHolder1_hfpnid").value + '",idk:' + document.getElementById("ContentPlaceHolder1_hfddid").value + ',Pid:"' + document.getElementById("ContentPlaceHolder1_ddlProjectName").value + '",Did:' + document.getElementById("ContentPlaceHolder1_ddlDistrict").value + ',Userid:"' + document.getElementById("ContentPlaceHolder1_hfuserid").value + '",Appid:"' + document.getElementById("ContentPlaceHolder1_ddlappno").value + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {
                        var res = data.d;

                        var resp = res.split('$$')[0];

                        if (resp == "Saved") {
                            var url = res.split('$$')[1];
                            HideProgress();
                            Message('Updated!', 'DD Generated Successfully', 'success');

                            $("#ContentPlaceHolder1_hdnurl").val(url);
                            $("#ContentPlaceHolder1_h1Doc").attr("href", url);
                            $('#ContentPlaceHolder1_Button1').click();
                            return false;
                        }
                        else {
                            Message('Error!', 'Please try after sometime', 'error');
                        }
                        return false;
                        //if (data.d == 'Success') {

                        //    $('#btnsavemissing').click();



                        //    return false;
                        //}
                        //else {

                        //    return false;
                        //}

                    },
                    error: function (err) {
                        console.log(err);
                    }
                });
            }
            else {
                Message('Error!', 'Please Check Atleast one Record', 'error');
                return false;
            }
            return false;
        }
    </script> 
</asp:Content>

