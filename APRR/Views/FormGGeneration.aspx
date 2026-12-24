<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormGGeneration.aspx.cs" Inherits="APRR.Views.FormGGeneration" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
        Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <style>
        .alert-info table {
            margin: auto;
        }

        .alert-info label {
            margin-left: 5px;
        }

        .formmainheading {
            display: inline-block !important;
            width: auto !important;
        }

        @media(max-width:420px) {
            #ContentPlaceHolder1_btnAdd {
                margin: 5px 0px !important;
                width: 100% !important;
            }

            .mb-mr {
                margin: 0px !important;
            }

                .mb-mr input {
                    width: 100% !important;
                }
        }

        .lstbox {
            /*height: 100px;*/
            box-shadow: 0px 0px 10px #918c8c;
            background-color: #cbffe7 !important;
            color: black !important;
            border-color: #34a7b8;
        }

        .mt-4 {
            margin-top: 4.5rem !important;
        }


        .dis {
            background: #e9ecef !important;
        }

        label {
            font-size: 13px;
            font-weight: 600;
            color: #000;
        }

        .auto-style1 {
            text-decoration: underline;
        }

        .form-control:disabled {
            background-color: #e9ecef;
        }

        .form-control {
            height: 37px;
        }

        .gen {
            margin: auto;
        }

        .formmainheading {
            display: inline-block;
            border-radius: 20px;
            font-size: 12px;
            padding: 8px 14px;
        }

        span.select2-selection {
            height: 36px !important;
        }
    </style>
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

        #ContentPlaceHolder1_pnlupload input {
            margin-bottom: 0px;
        }

        .outerCon iframe {
            width: inherit;
            height: inherit;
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
            height: 453px;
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

        .outer-wrapper {
            height: 530px !important;
        }
    </style>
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
    <b>Generating Form G. Please wait..</b><br />
    <br />
        <img src="../assets/images/loader.gif" />
   
</div>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Form-G </h5><br />
                    <h5 style="text-align: center; font-size: 15px;">(See Rule 9)</h5>
                     <br />
                    <h5 style="text-align: center; font-size: 15px;">Agreement</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">(with land owners)</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">(Under section 23 A and 31 A)</h5>
                    <br />


                </div>
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <asp:HiddenField ID="hfSignEnable" runat="server" />
                        <asp:HiddenField ID="hdntokentype" runat="server" />

                          
                       


                        <div class="row">
                               <div class="col-md-3" style="padding: 17px 23px">
                        <div class="alert alert-info p-2 mx-auto" style="margin-right: 20px;">
                           <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged" AutoPostBack="true">
                                        <asp:ListItem Value="1">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                            <%--  Selected="True"--%>
                           <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                        </div>
                    </div>
                            <div class="col-sm-3">
                                <label>Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlProject" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlProject_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlRequisition" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlRequisition_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>

                            <div class="col-sm-3">
                                <label>Form C ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlfromc" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlfromc_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>
                                 <%--  <div class="col-sm-3">
                                <label>Form F ID <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlformF" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlformF_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>
                            </div>--%>
                        </div>



                        <asp:Panel ID="pnlform" runat="server" Visible="false">
                            <div class="row">
                                <div class="table-responsive">
                                    <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                                        Width="100%" ShowHeaderWhenEmpty="true" OnPreRender="gvAGFinal_PreRender" OnRowCommand="gvAGFinal_RowCommand">

                                        <Columns>
                                          <%--  <asp:TemplateField HeaderText="Select"  ItemStyle-HorizontalAlign="center" ItemStyle-Width="100">
                                           
                                                <ItemTemplate>
                                                       <asp:HiddenField ID="hdnpnfagagri" runat="server" Value='<%#Eval("FormG_Flag") %>' />
                                                    <asp:CheckBox ID="chkpn" runat="server" Checked='<%#Eval("FormG_Flag").ToString()=="Y"?true:false %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>--%>
                                            <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                                <ItemTemplate>
                                                    <span>
                                                        <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                        <%# Container.DataItemIndex+1 %>
                                                        <asp:HiddenField ID="hdnidkagri" runat="server" Value='<%#Eval("IDK") %>' />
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
                                                    <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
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
                                              <asp:TemplateField HeaderText="Form GI">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkdownload" runat="server" CssClass="btn btn-primary gen" Text="Download" CommandName="Downloadforme" CommandArgument='<%# Eval("IDK") %>'></asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                        </Columns>
                                    </asp:GridView>
                                </div>

                            </div>
                              <div id="divdt" runat="server" visible="false" >
                                    <div style="width: 100%;" align="center">
                                        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%"
                                            DocumentMapWidth="100%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                            BackColor="#dbdbdb" ShowParameterPrompts="true">
                                        </rsweb:ReportViewer>
                                    </div>
                                </div>
                            <%--<div class="row">
                            <div class="d-flex justify-content-end mb-btn" style="column-gap: 5px;margin-top:10px">
                              
                                  <asp:Button ID="btnGenerate" runat="server" class="btn btn-success" Text="Generate Form G" OnClientClick="return Validateagrinonagri(this);"  Visible="false" style="margin-right:15px"/>
                               <asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server" Visible="false">View / Download</asp:HyperLink>
                                 <asp:Button ID="btnnext" runat="server" class="btn btn-danger" Text="Back"  OnClick="btnnext_Click"  />
                             <asp:Button ID="Button1" runat="server" class="btn btn-danger" Text="Back"  OnClick="Button1_Click" style="display:none"  />
                                <asp:HiddenField ID="hdnurl" runat="server" />
                                

                            </div>
                        </div>--%>
                            <br />
                              <br />
                              <br />
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                        <asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />
                        <asp:PostBackTrigger ControlID="ddlfromc" />
                        <%--<asp:PostBackTrigger ControlID="ddlformF" />--%>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />
                      
                      <%--   <asp:PostBackTrigger ControlID="Button1" />
                     
                        <asp:PostBackTrigger ControlID="btnGenerate" />--%>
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
   
        function Validateagrinonagri(e) {
            var lstagri = [];
            var lstnonagri = [];
            var chkrd = '';
            // BtnLoading(e);
            jQuery($("#ContentPlaceHolder1_gvAGFinal").dataTable().fnGetNodes()).each(function () {
                var pnflag = $(this).closest('tr').find('[id*=hdnpnfagagri]').val();
                var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                var agriid = $(this).closest('tr').find('[id*=hdnidkagri]').val();
                if (pnflag == 'N' && chkpn == true) {
                    lstagri.push(agriid);
                }
            });
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG_0").prop("checked")) {
                chkrd = '1';
            }
            if ($("#ContentPlaceHolder1_rbtnlstAGNonAG_1").prop("checked")) {
                chkrd = '2';
            }
            var rdtype = $("#<%= rbtnlstAGNonAG.ClientID %> input:checked").val();
         
       
            if (lstagri.length > 0) {
                ShowProgress();
                $.ajax({
                    url: 'FormGGeneration.aspx/GenerateDDs',
                    method: 'post',
                    data: '{lstagri: ' + JSON.stringify(lstagri) + ',pnid:"' + document.getElementById("ContentPlaceHolder1_ddlfromc").value + '",Pid:"' + document.getElementById("ContentPlaceHolder1_ddlProject").value + '",Userid:"' + document.getElementById("ContentPlaceHolder1_hfuserid").value + '",Appid:"' + document.getElementById("ContentPlaceHolder1_ddlRequisition").value + '",rdtype:"' + chkrd + '",DDID:"' + document.getElementById("ContentPlaceHolder1_ddlformF").value + '"}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {
                        var res = data.d;

                        var resp = res.split('$$')[0];

                        if (resp == "Saved") {
                            var url = res.split('$$')[1];
                            HideProgress();
                            Message('Updated!', 'Form F Generated Successfully', 'success');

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
