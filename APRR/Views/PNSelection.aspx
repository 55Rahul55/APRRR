<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="PNSelection.aspx.cs" Inherits="APRR.Views.PNSelection" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
 <style type="text/css">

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
    *::-webkit-scrollbar {
                max-width: 100vw;
                height:18px !important;
                width:18px !important;
                overflow-x: scroll;
                position: relative;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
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
    @media(max-width:420px){
        #ContentPlaceHolder1_btnnext{
            width:100% !important;
            margin-top:5px;
        }
        #ContentPlaceHolder1_h1Doc{
            width:100% !important;
            margin-top:5px;
        }
    }

    span.select2-selection {
            height: 36px !important;
        }

        /*#select2-ContentPlaceHolder1_ddlbenid-container {
            line-height: 34px;
        }*/
        .colur{
           
        }
        /*.aspNetDisabled{  
             background-color:#79b979;  
             
             /*color:white;
        }*/
     @media (min-width: 1200px) {
         .container {
             padding: 0px;
             width: 1280px !important;
             max-width: 1230px !important; 
         }
     }
     table tr td .form-control{
         margin-bottom:0px;
     }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="loading" align="center">
    <b>Generating PN. Please wait..</b><br />
    <br />
        <img src="../assets/images/loader.gif" />
   
</div>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
     <asp:HiddenField ID="hfregid" runat="server" />
     <asp:HiddenField ID="hfappid" runat="server" />
    <asp:HiddenField ID="hdnidk" runat="server" />
    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
                <h5 class="formmainheading">PN Generation </h5>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>



                        <div class="row">
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>District <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDistrict_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Mandal / Municipality / Municipal Corporation <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlMandal" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlMandal_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <%--<div class="col-sm-4">
                                <label>Revenue Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRevVillage" runat="server" CssClass="form-control">
                                    <asp:ListItem>Select</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>
                            <div class="col-sm-4">
                                <label>Village <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlVillage" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlVillage_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <%--<div class="col-sm-4">
                                <label>Habitation / Ward <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlHabitation" runat="server" CssClass="form-control">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="1">Test Habitaion</asp:ListItem>
                                </asp:DropDownList>
                            </div>--%>

                            <div class="col-sm-4">
                                <label>RSR Survey No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlRSRSurveyNo" runat="server" CssClass="form-control select2" AutoPostBack="true" OnSelectedIndexChanged="ddlRSRSurveyNo_SelectedIndexChanged">
                                    
                                </asp:DropDownList>
                            </div>
                        

                        </div>
                        <asp:Panel ID="pnlform" runat="server" Visible="false">

                      
                           <div class="row">
                               <div class="col-md-12">
 <h5 class="formmainheading">Agriculture</h5></div>

                    <div class="outer-wrapper">

                        
<div class="">
    <div class="table-responsive">
<asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                            Width="100%"  ShowHeaderWhenEmpty="true" OnPreRender="gvAGFinal_PreRender" OnRowCommand="gvAGFinal_RowCommand">

                            <Columns>
                                <asp:TemplateField HeaderText="Select" >
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnidkagri" runat="server" Value='<%#Eval("Agri_Child_ID_LAO") %>' />
                                        <asp:HiddenField ID="hdnpnfagagri" runat="server" Value='<%#Eval("PN_Flag") %>' />
                                        <asp:CheckBox ID="chkpn" runat="server" Checked='<%#Eval("PN_Flag").ToString()=="Y" || Eval("PN_Flag").ToString()=="R"?true:false %>' />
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
                              
                                    <asp:TemplateField HeaderText="Mandal">
                                    <ItemTemplate>
                                        <asp:Label ID="lblmandal" runat="server" Width="150" Text='<%#Eval("MandalName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Village">
                                    <ItemTemplate>
                                        <asp:Label ID="lblVillage" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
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
                              <asp:TemplateField HeaderText="Remarks">
                                 <ItemTemplate>
                                    
                                                    <asp:TextBox ID="txtremarks" runat="server" Width="250" CssClass="form-control clsremarksagri"   Text='<%#Eval("remarks") %>'></asp:TextBox>
                                          
                                 </ItemTemplate>
                             </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action">
                                 <ItemTemplate>
                                      <asp:LinkButton ID="lnksubmitremarkagri" runat="server" CssClass="btn btn-primary" CommandArgument='<%#Eval("Agri_Child_ID_LAO") %>' OnClientClick="return validateremarksagri(this);" Text="Submit" CommandName="updateremarks" ></asp:LinkButton>
                                       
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
                            
    
                         <div class="row">
                             <div class="col-md-12">
                             <h5 class="formmainheading" style="margin-top:10px">Non-Agriculture</h5>
                                 </div>
                               <div class="out-wrapper">
                                   <div class="">
                                        <div class="table-responsive">
                                       <asp:GridView ID="GrdNonagri" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                            Width="100%"  OnPreRender="GrdNonagri_PreRender" OnRowCommand="GrdNonagri_RowCommand" ShowHeaderWhenEmpty="true">

                            <Columns>
                                  <asp:TemplateField HeaderText="Select" >
                                    <ItemTemplate>
                                         <asp:HiddenField ID="hdnidknonagri" runat="server" Value='<%#Eval("NonAgri_Child_ID_LAO") %>' />
                                          <asp:HiddenField ID="hdnpnfagnonagri" runat="server" Value='<%#Eval("PN_Flag") %>' />
                                        <asp:CheckBox ID="chknonpn" runat="server" Checked='<%#Eval("PN_Flag").ToString()=="Y" || Eval("PN_Flag").ToString()=="R"?true:false %>'  />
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
                             
                                     <asp:TemplateField HeaderText="Mandal">
                                    <ItemTemplate>
                                        <asp:Label ID="lblmandal" runat="server" Width="150" Text='<%#Eval("MandalName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Village">
                                    <ItemTemplate>
                                        <asp:Label ID="lblVillage" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="RSR Survey No">
                                    <ItemTemplate>
                                        <asp:Label ID="lblRSRSurveyNonon" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             

                           
                              
                                <asp:TemplateField HeaderText="Name of the Land Owner">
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
                           <asp:TemplateField HeaderText="Remarks">
                                 <ItemTemplate>
                                  
                                       
                                                    <asp:TextBox ID="txtremarks" runat="server" Width="250" CssClass="form-control clsremarksnonagri" TextMode="MultiLine" Text='<%#Eval("remarks") %>'></asp:TextBox>
                                            
                                 
                                     
                                  
                                  
                                 </ItemTemplate>
                             </asp:TemplateField>
                                <asp:TemplateField HeaderText="Action">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnksubmitremarknonagri" runat="server" CssClass="btn btn-primary" CommandArgument='<%#Eval("NonAgri_Child_ID_LAO") %>' OnClientClick="return validateremarksnonagri(this);" Text="Submit" CommandName="updateremarks" ></asp:LinkButton>
            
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
                            
                               <div class="row">
                            <div style="text-align:right;margin-top:10px" >
                               <%--<asp:LinkButton ID="lnkGenerate" runat="server" class="btn btn-success" Text="Generate PN" OnClientClick="return Validateagrinonagri(this);" Visible="false" data-loading-text="<i class='fa fa-circle-o-notch fa-spin'></i> Processing Order"></asp:LinkButton>--%>
                                  <asp:Button ID="btnGenerate" runat="server" CssClass="btn btn-success" Text="Generate Draft PN" OnClientClick="return Validateagrinonagri(this);" Enabled="false" style="margin-right:15px;"/><span class="btn-ring"></span>
                               <asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server"  Visible="false" >View / Download</asp:HyperLink>
                                 <asp:Button ID="btnnext" runat="server" CssClass="btn btn-danger" Text="Back"  OnClick="btnnext_Click" style="margin-right:15px;" />
                             <asp:Button ID="Button1" runat="server" CssClass="btn btn-danger" Text="Back"  OnClick="Button1_Click" style="display:none"  />
                                <asp:HiddenField ID="hdnurl" runat="server" />

                            </div>
                        </div>
                
          </asp:Panel>
                    </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />
                          <asp:PostBackTrigger ControlID="Button1" />
                     
                        <asp:PostBackTrigger ControlID="ddlDistrict" />
                        <asp:PostBackTrigger ControlID="ddlMandal"/>
                         <asp:PostBackTrigger ControlID="ddlRSRSurveyNo" />
                         <asp:PostBackTrigger ControlID="ddlVillage" />
                        <asp:PostBackTrigger ControlID="btnGenerate" />

                    </Triggers>
                </asp:UpdatePanel>
            
             

                
            </div>
        </div>
    </section>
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
      
    </script> 
    <script>
        function BtnLoading(elem) {
          
            $(elem).prop("disabled", true);
            $("#ContentPlaceHolder1_btnGenerate").addClass('');
            //$("#ContentPlaceHolder1_btnGenerate").addClass('aspNetDisabled', "#79b979");
        }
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
            if (lstagri.length>0 || lstnonagri.length>0) {
                ShowProgress();
                $.ajax({
                    url: 'PNSelection.aspx/GeneratePNs',
                    method: 'post',
                    data: '{lstagri: ' + JSON.stringify(lstagri) + ',lstnonagri: ' + JSON.stringify(lstnonagri) + ',appid:' + document.getElementById("ContentPlaceHolder1_hfappid").value + ',idk:' + document.getElementById("ContentPlaceHolder1_hdnidk").value + ',userid:' + JSON.stringify(document.getElementById("ContentPlaceHolder1_hfuserid").value) + '}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {
                        var res = data.d;
                      
                        var resp = res.split('$$')[0];
                     
                        if (resp == "Saved") {
                            var url = res.split('$$')[1];
                            HideProgress();
                            Message('Updated!', 'PN Generated Successfully', 'success');
                          
                            $("#ContentPlaceHolder1_hdnurl").val(url);
                            $("#ContentPlaceHolder1_h1Doc").attr("href", url);
                            $('#ContentPlaceHolder1_Button1').click();
                            return false;
                        }
                        else {
                            console.log(res.split('$$')[1]);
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

        function validateremarksagri(e) {
            var row = $(e).closest('tr');
            var remarks = row.find('.clsremarksagri').val();
            if (remarks == '' || remarks==null) {
                Message('Error!', 'Please enter remarks', 'error');
                return false;
            }
            return true;
        }
        function validateremarksnonagri(e) {
            var row = $(e).closest('tr');
            var remarks = row.find('.clsremarksnonagri').val();
            if (remarks == '' || remarks == null) {
                Message('Error!', 'Please enter remarks', 'error');
                return false;
            }
            return true;
        }
    </script>
    
</asp:Content>
