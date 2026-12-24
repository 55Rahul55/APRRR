<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormIX.aspx.cs" Inherits="APRR.Views.FormIX" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

  
     <link href="../assets/css/Datepicker.css" rel="stylesheet" />


    <%--<script src="../assets/js/jquery.3.6.0.min.js"></script>--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--closing scripts--%>
    <script src="../assets/css/Datepicker.js"></script>
    <style>
         #ContentPlaceHolder1_txtremarks {
            height: 412px;
            box-shadow: 0px 0px 10px #918c8c;
            margin-bottom:10px;
        }
        .pnform{
            height:480px !important;
        }
          .txtpros {
            height: 100px;
            /*box-shadow: 0px 0px 10px #918c8c;*/
            background-color: #cbffe7 !important;
            
        }
          .card-style1{padding-top:30px !important}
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
        * {
            scrollbar-width: thin;
            scrollbar-color: green;
            scrollbar-color: #d5ac68 #f1db9d;
            /*scrollbar-width: thin;*/
            -ms-overflow-style: none;
        }

            /* Chrome, Edge, and Safari */
            *::-webkit-scrollbar {
                max-width: 100vw;
                overflow-x: scroll;
                position: relative;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }


            *::-webkit-scrollbar-track {
                background: #ffffff;
            }

            *::-webkit-scrollbar-thumb {
                background-color: #808080;
                border-radius: 10px;
                border: 6px solid #ffffff;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }

        .outer-wrapper {
            overflow-x: auto;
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
        /*.table thead *,
        .table tbody *,
        .table tbody tr *,
        .table tbody tr td * {
            vertical-align: middle !important;
            padding: 5px;
        }*/

        /*.table tbody tr td {
                display: flex;
                justify-content: center;
                align-items: center;
            }*/
        #ContentPlaceHolder1_gvAGData tbody tr:last-child td {
            background-color: #2c587e !important;
            color: #fff !important;
        }

            #ContentPlaceHolder1_gvAGData tbody tr td .form-control,
            #ContentPlaceHolder1_gvAGData tbody tr:last-child td .form-control {
                margin-bottom: 0px !important;
            }

        .modal {
            position: fixed;
            top: 0;
            left: 0;
            background-color: black;
            z-index: 99;
            opacity: 0.8;
            filter: alpha(opacity=80);
            -moz-opacity: 0.8;
            min-height: 100%;
            width: 100%;
        }

        .loading {
            font-family: Arial;
            font-size: 10pt;
            border: 5px solid #67CFF5;
            width: 200px;
            height: 100px;
            display: none;
            position: fixed;
            background-color: White;
            z-index: 999;
        }

        .placeholder{
            background-color: White !important;
        }
        .select-all
        {
            height:-1px !important;
        }

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
      <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />
      <asp:HiddenField ID="hdndistid" runat="server" />
    <section class="contact-box">
        <div class="container-fluid">
            <div class="card-style1">
              <div class="row">

                        <div class="clearfix">

                            <div class="col-md-16">
                                <div class="mb-2">
                                    


                                    <h5 style="text-align: center; font-size: 20px;">FORM IX
                                      <br />
                                     
                                        [See rule-26 read with Sections 23 & 30 of the Act (30 of 2013)]
                                                 <br />

                                         

                                        <span class="auto-style1" style="margin-top:15px">Land Acquisition Award
                                          
                                        </span>

                                        <br class="auto-style1" />
                                    </h5>

                                </div>
                                <br />
                            </div>
                        </div>

                    </div>

          <asp:UpdatePanel ID="up1" runat="server">
              <ContentTemplate>
                         <div class="row">
                    <div class="col-md-4"></div>
                    <div class="col-md-3">
                        <div class="alert alert-info p-2 mx-auto">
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
                        <label>DD No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDDID" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDDID_SelectedIndexChanged" >
                           
                        </asp:DropDownList>
                    </div>
             
                </div>
           <div class="row">
                       <div class="col-sm-3">
                           <label>Award No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlaward" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlaward_SelectedIndexChanged" >
                           
                        </asp:DropDownList>
                       </div>
                           <div class="col-sm-3">
                           <label>Survey No<span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlsurveyno" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlsurveyno_SelectedIndexChanged" >
                           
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
                   
                    
                    <div class="row m-0">
                         
                               <h5 class="alert alert-info p-2 mx-auto " style="background:#245076;color:#fff">Publication of Declaration  (U/s 19 of the RFCT in LAR&R ACT, 2013) </h5>
                            
                    </div>
                    <div class="row">
                     <div class="col-sm-3">
                        <label>Land Acquisition Case No<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtlandacqcaseno" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" ReadOnly="true" MaxLength="20"></asp:TextBox>
                    </div>
                    <div class="col-sm-3">
                        <label>Date <span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtlandacqdate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                    </div>
                          <div class="col-sm-3">
                                <label>Gazette No:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtGazetteNo" runat="server" CssClass="form-control" onkeypress="javascript:return isNumber(event);" MaxLength="20" ></asp:TextBox>
                          </div>
                         <div class="col-sm-3">
                                <label>Date of Publication:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtGazetteNodateofpublication" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;"   style="margin: 0px;"></asp:TextBox>
                          </div>
                          <div class="col-sm-3">
                                <label>Name of the News Paper-1:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtnameofnewpapper1" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                          </div>
                         <div class="col-sm-3">
                                <label>Date of Publication:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtnewspapper1date" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;"  ReadOnly="true" style="margin: 0px;"></asp:TextBox>
                          </div>
                          <div class="col-sm-3">
                                <label>Name of the News Paper-2:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtnameofnewpapper2" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                          </div>
                         <div class="col-sm-3">
                                <label>Date of Publication:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtnewspapper2date" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" ReadOnly="true" style="margin: 0px;"></asp:TextBox>
                          </div>
                          <div class="col-sm-3">
                                <label>Locality publication:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtLocalitypublication" runat="server" CssClass="form-control" onkeypress="javascript:return OnlyAlphabets(event)" ReadOnly="true"></asp:TextBox>
                          </div>
                         <div class="col-sm-3">
                                <label>Date of Publication:<span style="color: red">*</span>:</label>
                      <asp:TextBox ID="txtLocalitypublicationdate" runat="server" CssClass="form-control dtp" AutoComplete="off" onkeypress="return false;" ReadOnly="true" style="margin: 0px;"></asp:TextBox>
                          </div>
                            <div class="col-sm-6">
                                 <label><strong>Particulars of abatement of Government Revenue, or of the capitalized value paid</strong>:</label>
                                <asp:TextBox ID="txtabatementpaid" runat="server" CssClass="form-control decimal" 
                                    Autocomplete="off" ></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                 <label><strong>The date from which the abatement takes effect</strong>:</label>
                                <asp:TextBox ID="txtabatementdate" runat="server" CssClass="form-control dtp" 
                                     AutoComplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                            </div>
                            <div class="col-sm-6">
                                 <label><strong>Date on which possession was taken U/s. 38(1) & 40(1) of Act of 30/2013.</strong>:</label>
                                <asp:TextBox ID="txtpossessiondate" runat="server" CssClass="form-control dtp" 
                                    Autocomplete="off" onkeypress="return false;"  style="margin: 0px;"></asp:TextBox>
                            </div>
                        </div>
                    <br />
                    <div class="row m-0">
                         
                               <h5 class="alert alert-info p-2 mx-auto" style="background:#245076;color:#fff">APPORTIONMENT</h5>
                            
                    </div>
                  <div class="row">
                    
                             <div class="col-md-7">
                                  <div class="forms1 btn-font outer-wrapper pnform" style="border: 2px solid #2c587e; border-radius: 5px;padding:10px 5px;overflow-x:auto">
<asp:GridView ID="GrdAppro" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="false" OnPreRender="GrdAppro_PreRender">
                              <Columns>
                                  <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="10px">
                                      <ItemTemplate>
                                        <%# Container.DataItemIndex+1 %>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                   <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px">
                                      <ItemTemplate>
                                      <asp:Label ID="lblname" runat="server" Text='<%# Eval("Name_Address_IntrstedPersion") %>' ></asp:Label>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                                       
                                  <asp:BoundField DataField="Land_Parcel_SurveyNo" HeaderText="R.S.No." ItemStyle-HorizontalAlign="Left" ItemStyle-Width="20px" />
                                    <asp:BoundField DataField="Extent"  HeaderText="Extent (in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="50px" />
                                  <asp:BoundField DataField="Finel_Market_Value"  HeaderText="Market Value (in Rs.)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="100px" />
                                  <asp:TemplateField HeaderText="Nature of Interest" ItemStyle-Width="500px">
                                      <ItemTemplate>
                                          <asp:HiddenField ID="hdnDistrictID" runat="server" Value='<%# Eval("DistrictID") %>' />
                                            <asp:HiddenField ID="hdnProjectID" runat="server" Value='<%# Eval("ProjectID") %>' />
                                            <asp:HiddenField ID="hdnRequisitionNo" runat="server" Value='<%# Eval("RequisitionNo") %>' />
                                            <asp:HiddenField ID="hdnPIN" runat="server" Value='<%# Eval("PIN") %>' />
                                            <asp:HiddenField ID="hdnDD_Id" runat="server" Value='<%# Eval("DD_Id") %>' />
                                  
                                            <asp:HiddenField ID="hdnFinel_Market_Value" runat="server" Value='<%# Eval("Finel_Market_Value") %>' />
                                           <asp:HiddenField ID="hdnExtent" runat="server" Value='<%# Eval("Extent") %>' />
                                             <asp:HiddenField ID="hdnAward_No" runat="server" Value='<%# Eval("Award_No") %>' />
                                           <asp:HiddenField ID="hdnLand_Parcel" runat="server" Value='<%# Eval("Land_Parcel") %>' />
                                            <asp:HiddenField ID="hdnLand_Parcel_SurveyNo" runat="server" Value='<%# Eval("Land_Parcel_SurveyNo") %>' />
                                              <asp:TextBox ID="txtref" runat="server"  CssClass="form-control txtpros" 
                                                 AutoComplete="off" TextMode="MultiLine" Text='<%# Eval("Description") %>' ></asp:TextBox>
                                      </ItemTemplate>
                                  </asp:TemplateField>
                              </Columns>
                          </asp:GridView>
</div>
                          
                                 </div>
                          <div class="col-md-5">
                                       <asp:HiddenField ID="HiddenField1" runat="server" />
                                     <asp:HiddenField ID="hfddid" runat="server" />
      
    <asp:HiddenField ID="hfregid" runat="server" />
                                    <asp:Panel ID="pnlremarks" runat="server">
                                        <div class="forms1 pnform" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                       <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" >ADD APPORTIONMENT <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                      
                                        <div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;">

                                          
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550"  ></asp:TextBox>
                                         
                                             

                                        </div>
                                               
                                        
                            </div>
                                        
                                    </asp:Panel>
                                    
                        </div>
                     
                  </div>
                    <div class="row" style="margin-top:10px">
                          <div class="d-flex justify-content-end">
                                <asp:Button ID="btnGenerate" runat="server" class="btn btn-primary" Text="Generate Form -IX & Forward to Collector" OnClientClick="return validatedata();"  OnClick="btnGenerate_Click"  style="margin-right:15px"/>
                                <asp:Button ID="btnclear" runat="server" class="btn btn-danger" Text="Clear"  OnClick="btnclear_Click" />                             
                                <%--<asp:HyperLink ID="h1Doc" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>--%>
                        </div>
                    </div>
                    
                </asp:Panel>
              </ContentTemplate>
              <Triggers>
                  <asp:PostBackTrigger ControlID="ddlProjectName" />
                  <asp:PostBackTrigger ControlID="ddlReqNo" />
                     <asp:PostBackTrigger ControlID="ddlPN" />
                     <asp:PostBackTrigger ControlID="ddlDDID" />
                    <asp:PostBackTrigger ControlID="btnGenerate" />
                   <asp:PostBackTrigger ControlID="btnclear" />
                   <asp:PostBackTrigger ControlID="ddlaward" />
                    <asp:PostBackTrigger ControlID="ddlsurveyno" />
                  <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
              </Triggers>
          </asp:UpdatePanel>

           
            </div>
        </div>

    </section>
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
      
        $('.rcdtp').datepicker({
            changeMonth: true,
            changeYear: true,
            endDate: "currentDate",
            maxDate: 0,
            format: "dd/mm/yyyy",
            autoclose: true,
            //onSelect: function (datetext) {
            //    //console.log($(this).val());
            //    //var datetypevar = $(".rcdtp").datepicker('getDate');
            //    //var copydate = $.datepicker.formatDate('dd/mm/yyyy', datetypevar);
            //    $("#ContentPlaceHolder1_txtlandacqdate").val(datetext);
            //}
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });
        $(".rcdtp").on("change", function () {
            $("#ContentPlaceHolder1_txtlandacqdate").val($(this).val());
        })
    </script>
    


    <script src="../assets/js/daterangepicker.js"></script>

    <script src="../assets/js/moment.min.js"></script>
       <script type="text/javascript">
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

        function validateAlphabets() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }

        function validateAlphabetsforName() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[A-Za-z.]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }
        }

        function AllowSpace(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == " ") {
                // alert('First Letter should not start with Space and Special Characters');
                document.getElementById('' + txtbx + '').value = null;
                return false;
            }
            var result = true;
            var inputs = document.getElementsByTagName('input');
            var select = document.getElementsByTagName('select');
            for (i = 0; i < inputs.length; i++) {
                if (inputs[i].type == 'text') {
                    if (inputs[i].value != "") {
                        result = false;
                    }
                }
            }
        }

        function onlyNum() {
            var ch = String.fromCharCode(event.keyCode);
            var filter = /[0-9 ]/;
            if (!filter.test(ch)) {
                event.returnValue = false;
            }

        }

        function Allowzero(txt) {
            var txtbx = txt;
            var amount = document.getElementById('' + txtbx + '').value;
            var de1 = amount.charAt(0);
            var sp = /[a-zA-Z 0-9\n\r.,()\/-]/;
            if (amount.charAt(0) == 0) {
                document.getElementById('' + txtbx + '').value = null;
                return false;
            }
            var result = true;
            var inputs = document.getElementsByTagName('input');
            var select = document.getElementsByTagName('select');
            for (i = 0; i < inputs.length; i++) {
                if (inputs[i].type == 'text') {
                    if (inputs[i].value != "") {
                        result = false;
                    }
                }
            }
        }
        function allowAlphaNumericSpace(e) {
            var code = ('charCode' in e) ? e.charCode : e.keyCode;
            if (!(code > 47 && code < 58) && // numeric (0-9)
              !(code > 64 && code < 91) && // upper alpha (A-Z)
              !(code > 96 && code < 123) && !(code == 32) && (code >= 32 && code <= 32)) { // lower alpha (a-z)
                e.preventDefault();
            }
            //((code>=32 && code<=32)||)
        }
    </script>
    <script>
        function validatedata() {


                     if (document.getElementById('<%= ddlProjectName.ClientID %>').value == "00" || document.getElementById('<%= ddlProjectName.ClientID %>').value=="") {
                         Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlProjectName.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlReqNo.ClientID %>').value == "00" || document.getElementById('<%= ddlReqNo.ClientID %>').value=="") {
                Message('Error', 'Please Select Requisition No.', 'error');
                document.getElementById('<%= ddlReqNo.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlPN.ClientID %>').value == "00" || document.getElementById('<%= ddlPN.ClientID %>').value == "") {
                Message('Error', 'Please Select PN ID', 'error');
                document.getElementById('<%= ddlPN.ClientID %>').focus();
                return false;
            }
             if (document.getElementById('<%= ddlDDID.ClientID %>').value == "00" || document.getElementById('<%= ddlDDID.ClientID %>').value == "") {
                 Message('Error', 'Please Select DD No', 'error');
                document.getElementById('<%= ddlDDID.ClientID %>').focus();
                return false;
             }
            
               if (document.getElementById('<%= ddlaward.ClientID %>').value == "00" || document.getElementById('<%= ddlaward.ClientID %>').value=="") {
                         Message('Error', 'Please Select Award No.', 'error');
                document.getElementById('<%= ddlaward.ClientID %>').focus();
                return false;
               }
            
               if (document.getElementById('<%= ddlsurveyno.ClientID %>').value == "00" || document.getElementById('<%= ddlsurveyno.ClientID %>').value=="") {
                         Message('Error', 'Please Select Survey No.', 'error');
                document.getElementById('<%= ddlsurveyno.ClientID %>').focus();
                return false;
               }
               <%--    if (document.getElementById('<%= txtrcno.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Rc. No', 'error');
                document.getElementById('<%= txtrcno.ClientID %>').focus();
                return false;
             }--%>
          <%--   if (document.getElementById('<%= txtrcdate.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Rc. Date', 'error');
                document.getElementById('<%= txtrcdate.ClientID %>').focus();
                return false;
             }--%>
              if (document.getElementById('<%= txtlandacqcaseno.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Land Acquisition Case No', 'error');
                document.getElementById('<%= txtlandacqcaseno.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtlandacqdate.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Land Acquisition Date', 'error');
                document.getElementById('<%= txtlandacqdate.ClientID %>').focus();
                return false;
              }
      
               if (document.getElementById('<%= txtGazetteNo.ClientID %>').value == "") {
                   Message('Error', 'Please Enter Gazette No', 'error');
                document.getElementById('<%= txtGazetteNo.ClientID %>').focus();
                return false;
               }
              if (document.getElementById('<%= txtGazetteNodateofpublication.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Gazette Date of Publication', 'error');
                document.getElementById('<%= txtGazetteNodateofpublication.ClientID %>').focus();
                return false;
              }
             if (document.getElementById('<%= txtnameofnewpapper1.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Name of the News Paper-1', 'error');
                document.getElementById('<%= txtnameofnewpapper1.ClientID %>').focus();
                return false;
             }
             if (document.getElementById('<%= txtnewspapper1date.ClientID %>').value == "") {
                 Message('Error', 'Please Enter News Paper-1 Date of Publication', 'error');
                document.getElementById('<%= txtnewspapper1date.ClientID %>').focus();
                return false;
             }
             if (document.getElementById('<%= txtnameofnewpapper2.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Name of the News Paper-2', 'error');
                document.getElementById('<%= txtnameofnewpapper2.ClientID %>').focus();
                return false;
             }
              if (document.getElementById('<%= txtnewspapper2date.ClientID %>').value == "") {
                  Message('Error', 'Please Enter News Paper-2 Date of Publication', 'error');
                document.getElementById('<%= txtnewspapper2date.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtLocalitypublication.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Locality publication', 'error');
                document.getElementById('<%= txtLocalitypublication.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Locality Date of Publication', 'error');
                document.getElementById('<%= txtLocalitypublicationdate.ClientID %>').focus();
                return false;
              }

             if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                 Message('Error', 'Please Enter APPORTIONMENT', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
                return false;
              }
         <%--     if (document.getElementById('<%= txtabatementpaid.ClientID %>').value == "") {
                  Message('Error', 'Please Enter Particulars of abatement of Government Revenue, or of the capitalized value paid', 'error');
                document.getElementById('<%= txtabatementpaid.ClientID %>').focus();
                return false;
              }
              if (document.getElementById('<%= txtabatementdate.ClientID %>').value == "") {
                  Message('Error', 'Please Enter The date from which the abatement takes effect', 'error');
                document.getElementById('<%= txtabatementdate.ClientID %>').focus();
                return false;
              }
             if (document.getElementById('<%= txtpossessiondate.ClientID %>').value == "") {
                 Message('Error', 'Please Enter Date on which possession was taken U/s. 38(1) & 40(1) of Act of 30/2013.', 'error');
                document.getElementById('<%= txtpossessiondate.ClientID %>').focus();
                return false;
             }--%>
            return true;
        }
    </script>
</asp:Content>
