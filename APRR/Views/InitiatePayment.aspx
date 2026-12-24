<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="InitiatePayment.aspx.cs" Inherits="APRR.Views.InitiatePayment" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">


 
    <style>
       
        /*#ContentPlaceHolder1_txtremarks {
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
        }*/
        .mb-pd {
            width: 75%;
        }

            .mb-pd label {
                margin-left: 5px;
            }

        .txtheight {
            height: 0px !important;
        }

        .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
        }

        .card-style1 {
            padding-top: 15px !important;
        }

        .form-control {
            margin-bottom: 20px;
        }
        /*.SumoSelect {
            width: 100% !important;
        }*/
        label {
            font-weight: 600;
            font-size: 14px;
        }

        #ContentPlaceHolder1_pnlform h5 {
            font-size: 16px;
        }

        #ContentPlaceHolder1_pnlform strong {
            font-size: 14px !important;
        }

        #ContentPlaceHolder1_pnlform textarea {
            margin-bottom: 0px !important;
        }

        .card-style1 {
            min-height: 414px;
        }
        /*.formmainheading {
            background: #ff6a00;
            color: #fff;
            padding: 5px;
        }*/


        /**/ /* ===== Scrollbar CSS ===== */
        /* Firefox */
     
         

        .outer-wrapper {
            overflow-x: auto;
        }

            .outer-wrapper table td .form-control {
                margin-bottom: 0px !important;
            }

        tr#trAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trAG:hover td label {
                color: white !important;
            }

        tr#trNonAG {
            background-color: #2c587e !important;
            color: white;
        }

            tr#trNonAG:hover td label {
                color: white !important;
            }

        #ContentPlaceHolder1_gvAGData th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

        /*#ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

       #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }*/

        @media(max-width:480px) {
            .tabbed {
                min-width: 0px !important;
            }

            .mb-input input {
                margin-bottom: 5px;
                width: 100% !important;
            }

            .mb-input {
                display: block !important;
            }
        }

        #ContentPlaceHolder1_gvAGFinal th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }
    </style>
    <style>
        #ContentPlaceHolder1_GrdAppro textarea {
            margin: 0px !important;
        }

        table#ContentPlaceHolder1_GrdAppro {
            border-color: #a7a3a3 !important;
        }

        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }

        .tabbed.round ul li.app1a,
        .tabbed.round ul li.app1a:before,
        .tabbed.round ul li.app1a:after {
            background: #ed9841 !important;
        }

        .alert-info table {
            width: 100% !important;
        }

        .table tbody,
        .table tbody tr,
        .table tbody tr td {
            background: #fff !important;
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

   span.select2-selection {
            height: 36px !important;
        }
      
        /*table header with size increase */
        /*.outer-wrapper th{
            white-space:nowrap !important;
        }*/
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
       <div class="loading" align="center">
    <b>Initiating Payment. Please wait..</b><br />
    <br />
        <img src="../assets/images/loader.gif" />
   
</div>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <div class="row">

                    <div class="clearfix">

                        <div class="col-md-16">
                            <div class="mb-2">



                                <h5 style="text-align: center; font-size: 20px;">INITIATE PAYMENT<br class="auto-style1" />
                                </h5>

                            </div>

                        </div>
                    </div>

                </div>

                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-md-4"></div>
                            <div class="col-md-4" style="text-align: center">
                                <div class="alert alert-info p-2 mx-auto mb-pd">
                                    <asp:RadioButtonList ID="rbtnlstAGNonAG" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="rbtnlstAGNonAG_SelectedIndexChanged">
                                        <asp:ListItem Selected="True" Value="1" style="margin-right: 20px;">Agriculture</asp:ListItem>
                                        <asp:ListItem Value="2">Non Agriculture</asp:ListItem>
                                    </asp:RadioButtonList>
                                    <asp:Label ID="lblEdit" runat="server" Visible="false"></asp:Label>
                                </div>
                            </div>
                            <div class="col-md-4"></div>
                        </div>
                        <div class="row">

                            <div class="col-sm-3">
                                <label>Name of the Project <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Requisition No. <span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlReqNo" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlReqNo_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>PN ID<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlPN" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlPN_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>DD No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>

                        </div>
                        <div class="row">
                            <div class="col-sm-3">
                                <label>Award No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlaward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlaward_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-3">
                                <label>Survey No.<span style="color: red">*</span>:</label>
                                <asp:DropDownList ID="ddlsurveyno" runat="server" CssClass="form-control select2" AutoPostBack="true"
                                    OnSelectedIndexChanged="ddlsurveyno_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                            <%--    <div class="col-sm-3">
                        <label>Rc. No <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcno" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20"></asp:TextBox>
                    </div>--%>
                            <%--  <div class="col-sm-3">
                        <label>Date <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtrcdate" runat="server" CssClass="form-control rcdtp" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                    </div>--%>
                        </div>
                        <asp:Panel ID="pnlform" runat="server" Visible="false" CssClass="">

                            <div class="outer-wrapper">

                        
<div class="">
    <div class="table-responsive">
<asp:GridView ID="gvpayment" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                            Width="100%"  OnPreRender="gvpayment_PreRender" ShowHeaderWhenEmpty="true">

                            <Columns>
                                <asp:TemplateField HeaderText="Select" >
                                    <ItemTemplate>
                                        <asp:HiddenField ID="hdnidk" runat="server" Value='<%#Eval("IDK") %>' />
                                     <asp:HiddenField ID="hdnpaymentflag" runat="server" Value='<%#Eval("Initiate_Payment") %>' />
                                        <asp:CheckBox ID="chkpn" runat="server" Checked='<%#Eval("Initiate_Payment").ToString()=="Y"?true:false %>' />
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
                                        <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("Land_Parcel_SurveyNo") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Owner Extent in Acres">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("Extent") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               

                             
                              
                             
                            
                              
                                <asp:TemplateField HeaderText="Name of the<br> Land Owner">
                                    <ItemTemplate>
                                        <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("Name_Address_IntrstedPersion") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                 <asp:TemplateField HeaderText="Aadhar No.">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblaadharno" runat="server" Width="150" Text='<%#Eval("Aadhar_No") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="Bank Name">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblBank_bankname" runat="server" Width="150" Text='<%#Eval("Bank_Name") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               
                                <asp:TemplateField HeaderText="Account No.">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblBank_Account_No" runat="server" Width="150" Text='<%#Eval("Bank_Account_No") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                             <asp:TemplateField HeaderText="IFSC Code">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblIFSC_Code" runat="server" Width="150" Text='<%#Eval("IFSC_Code") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Amount (Rs.)">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblTotal_Amount_Payable" runat="server" Width="150" Text='<%#Eval("Total_Amount_Payable") %>'></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                               <asp:TemplateField HeaderText="Payment Status">
                                    <ItemTemplate>
                                        
                                        <asp:Label ID="lblpstatus" runat="server" Width="150"  Text='<%#Eval("Initiate_Payment").ToString()=="Y"?"Inititated":"Not Inititated" %>' ></asp:Label>
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
        </div>
</div>


                   

                     

                        


                    </div>
                            <div class="row">
                            <div class="d-flex justify-content-end mb-btn" style="column-gap: 5px;margin-top:10px">
                              
                                  <asp:Button ID="btnGenerate" runat="server" class="btn btn-success" Text="Initiate Payment" OnClientClick="return Validateagrinonagri(this);"  Visible="false" style="margin-right:15px"/>
                               
                                 <asp:Button ID="btnnext" runat="server" class="btn btn-danger" Text="Back"  OnClick="btnnext_Click"  />
                             <asp:Button ID="Button1" runat="server" class="btn btn-danger" Text="Back"  OnClick="Button1_Click" style="display:none"  />
                                <asp:HiddenField ID="hdnurl" runat="server" />
                                

                            </div>
                        </div>
                        </asp:Panel>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlProjectName" />
                         <asp:PostBackTrigger ControlID="ddlProjectName" />
                        <asp:PostBackTrigger ControlID="ddlReqNo" />
                        <asp:PostBackTrigger ControlID="ddlPN" />
                        <asp:PostBackTrigger ControlID="ddlDDID" />
                      <asp:PostBackTrigger ControlID="Button1" />
                       <asp:PostBackTrigger ControlID="btnnext" />
                          <asp:PostBackTrigger ControlID="gvpayment" />
                          <asp:PostBackTrigger ControlID="ddlaward" />
                        <asp:PostBackTrigger ControlID="ddlsurveyno" />
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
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
     
        function Validateagrinonagri(e) {
            var lstagri = [];
            var lstnonagri = [];

            // BtnLoading(e);
            jQuery($("#ContentPlaceHolder1_gvpayment").dataTable().fnGetNodes()).each(function () {
                var pnflag = $(this).closest('tr').find('[id*=hdnpaymentflag]').val();
                var chkpn = $(this).closest('tr').find('input:checkbox')[0].checked;
                var agriid = $(this).closest('tr').find('[id*=hdnidk]').val();
                if (pnflag == 'N' && chkpn == true) {
                    lstagri.push(agriid);
                }
            });
        
            console.log(lstagri);
         
            if (lstagri.length > 0) {
                ShowProgress();
                $.ajax({
                    url: 'InitiatePayment.aspx/Initatepayment',
                    method: 'post',
                    data: '{lstagri: ' + JSON.stringify(lstagri) + '}',
                    contentType: "application/json; charset=utf-8",
                    dataType: "json",
                    success: function (data) {
                        var res = data.d;

                        var resp = res.split('$$')[0];

                        if (resp == "Saved") {
                            var resp = res.split('$$')[1];
                            console.log(resp);
                            HideProgress();
                            Message('Updated!', 'Payment Initiated Successfully', 'success');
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
