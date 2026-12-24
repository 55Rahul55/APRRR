<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="BrownDataEntry.aspx.cs" Inherits="APRR.Views.BrownDataEntry" %>


<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }

        .rbl input[type="radio"] {
            margin-left: 10px;
            margin-right: 5px;
        }


        .graybg {
            background: whitesmoke;
            padding: 10px;
            border: 1px solid #ddd;
        }
    </style>

    <style type="text/css">
        .nav-justified {
            background: #074a86 !important;
        }

            .nav-justified li a {
                color: #fff !important;
            }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        .nav-justified .nav-item, .nav-justified > .nav-link {
            border-right: 1px solid #fff !important;
        }
    </style>

    <style type="text/css">
        .nav-justified, .btn-group-justified a.btn-primary {
            /*background: #074a86 !important;*/
        }

        .btn-group-justified a.btn-primary, .btn-group-justified input {
            border-radius: 0px !important;
            border-color: transparent !important;
        }

            /*.btn-group-justified input {
            background-color: #216599;
            margin-right: 5px;
            border-top-left-radius: 4px !important;
            border-top-right-radius: 4px !important;
        }*/
            .btn-group-justified input[type="submit"] {
                background-color: #216599;
                margin-right: 0px;
                border-radius: 15px 15px 0px 0px !important;
                min-width: 200px;
                border: 0px solid #fff !important;
                outline: none !important;
            }

        #ContentPlaceHolder1_divDD,
        #ContentPlaceHolder1_divPN,
        #ContentPlaceHolder1_divAward {
            /*border: 2px solid #064372 !important;*/
            box-shadow: 0px 2px 7px #a39f9f;
            padding: 10px;
            border-radius: 4px !important;
            margin-bottom: 15px;
        }

        .btn-group-justified a.btn-primary.active {
            background: #0f63ad !important;
        }


        .nav-justified li a {
            color: #fff !important;
        }

        .nav-link.active {
            background: #0f63ad !important;
        }

        .tab-content {
            border: 1px solid #074a86;
        }


        /*[type=button]:not(:disabled), [type=reset]:not(:disabled),*/ [type=submit]:not(:disabled) /*, button:not(:disabled)*/ {
            border: 1px solid #fff !important;
        }

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
            font-size: 12px;
        }
    </style>


</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappid" runat="server" />
    <asp:HiddenField ID="hfSignEnable" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading">Brown Data Entry </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>




                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>

                        </asp:DropDownList>
                    </div>
                    <div class="col-sm-4">
                        <label>Total Extent <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtTotalExtent" runat="server" CssClass="form-control">  </asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <label>Estimated Project Cost(Rs.) <span style="color: red">*</span>:</label>
                        <asp:TextBox ID="txtProjectCost" runat="server" CssClass="form-control">  </asp:TextBox>
                    </div>
                    <div class="col-sm-4">
                        <label>Upload Form-I <span style="color: red">*</span>:</label>
                        <asp:FileUpload ID="flFormI" CssClass="form-control" runat="server" />
                    </div>

                </div>


                <div id="divDetails" runat="server">
                    <asp:UpdatePanel ID="up1" runat="server">
                        <ContentTemplate>



                            <div class="row">
                                <div class="col-sm-4">
                                    <label>Specify Whether the SIA is Exempted or Not Exempted <span style="color: red">*</span>:</label>
                                    <asp:RadioButtonList ID="rdsia" runat="server" CssClass="form-control" AutoPostBack="true" RepeatDirection="Horizontal">
                                        <asp:ListItem Value="1" style="margin-right: 20px;">SIA Exempted</asp:ListItem>
                                        <asp:ListItem Value="2">SIA Not Exempted</asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                                <div class="col-sm-4" id="divSIA" runat="server">
                                    <label>Upload Copy <span style="color: red">*</span>:</label>
                                    <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />

                                </div>

                            </div>
                            <%-- <div class="row" id="divSIANot" runat="server">

                            <div class="col-sm-4">
                                <label>Proposal for SIA Agency Document <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flAgencyDoc" CssClass="form-control" runat="server" />
                                <asp:HyperLink ID="hysiaproposal" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false">View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>SIA Agency Appointment Letter <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flAppointmentLetter" CssClass="form-control" runat="server" />
                            </div>
                            <div class="col-sm-4">
                                <label>Gramasabha Resolution <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flGramasabha" CssClass="form-control" runat="server" />
                                <asp:HyperLink ID="hygramasabha" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false">View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>Expert Committee Report <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flExpertCommittee" CssClass="form-control" runat="server" />
                                <asp:HyperLink ID="hyexpert" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false">View / Download</asp:HyperLink>
                            </div>
                            <div class="col-sm-4">
                                <label>SIA Final Report <span style="color: red">*</span>:</label>
                                <asp:FileUpload ID="flSIAFinal" CssClass="form-control" runat="server" />
                                <asp:HyperLink ID="hysiafinalreport" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false">View / Download</asp:HyperLink>
                            </div>
                        </div>

                        <div class="row">
                            <div>

                                <span style="float: right;">
                                    <asp:Button ID="btnSubmitPN" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit" OnClick="btnSubmitPN_Click" />

                                </span>


                            </div>

                        </div>--%>


                            <div class="text-center">
                                <%--<div class="btn-group btn-group-justified d-block text-center">--%>

                                <asp:Button ID="btnAPTSPCol" class="btn btn-primary" runat="server" Text="Appointment of Spl.Collector" OnClick="btnAPTSPCol_Click" />

                                <asp:Button ID="btnAPTLAO" class="btn btn-primary" runat="server" Text="Appointment of LAO" OnClick="btnAPTLAO_Click" />


                                <%--</div>--%>
                            </div>


                            <div id="divSPCol" runat="server">

                                <h6 class="text-center formmainheading" style="margin: 5px;">Appointment of Spl. Collector</h6>
                                <div class="row">

                                    <div class="col-sm-4">
                                        <label>Whether any Spl.Collector is notified for the Project <span style="color: red">*</span>:</label>
                                        <asp:RadioButtonList ID="rdsplcoll" runat="server" CssClass="form-control m-0" RepeatDirection="Horizontal">

                                            <asp:ListItem Value="Y">Yes</asp:ListItem>
                                            <asp:ListItem Value="N" Selected="True">No</asp:ListItem>
                                        </asp:RadioButtonList>
                                    </div>


                                    <div class="col-sm-4">
                                        <label>If Yes Details of Notification or GO Number <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtgonumber" runat="server" CssClass="form-control m-0" MaxLength="20"></asp:TextBox>
                                    </div>

                                    <div class="col-sm-4">
                                        <label>Notification or GO Date <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtgodate" runat="server" CssClass="form-control dtp m-0"></asp:TextBox>
                                    </div>


                                </div>
                                <div id="divsplcoll" runat="server">


                                    <div class="row">
                                        <div class="col-sm-4">
                                            <label>Upload Notification or GO <span style="color: red">*</span>:</label>
                                            <asp:FileUpload ID="filego" CssClass="form-control m-0" runat="server" />
                                        </div>
                                        <div class="col-sm-4">
                                        </div>

                                    </div>
                                   
                                    
                                           <h4> <label class="formlabel"><b>Enter the Details of Spl.Collector:</b></label></h4>
                                       
                                    <div class="row">

                                        <div class="col-sm-4">
                                            <label>Name of the Collector <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtsplcollname" runat="server" CssClass="form-control m-0" MaxLength="75" onkeypress="javascript:return OnlyAlphabets(event)"></asp:TextBox>
                                        </div>
                                        <div class="col-sm-4">
                                            <label>Phone Number <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtphonenumber" runat="server" CssClass="form-control m-0" MaxLength="10" onkeypress="javascript:return isNumber(event);"></asp:TextBox>
                                        </div>
                                        <div class="col-sm-4">
                                            <label>Email-ID <span style="color: red">*</span>:</label>
                                            <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control m-0" MaxLength="75"></asp:TextBox>
                                        </div>

                                    </div>
                                    <br />
                                    <div class="row">
                                        <div>

                                            <span style="float: right;">
                                                <asp:Button ID="btnsplcoll" runat="server" CssClass="btn btn-primary" OnClientClick="return validatespl()" Text="Submit" />

                                            </span>


                                        </div>

                                    </div>



                                </div>

                            </div>

                            <div id="divLAO" runat="server">

                                <div class="row">
                                    <div class="col-sm-4">
                                        <label>Name of the Project <span style="color: red">*</span>:</label>
                                        <asp:DropDownList ID="ddlLAOProjectname" runat="server" CssClass="form-control">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <%--<asp:ListItem Value="1">Project 1</asp:ListItem>--%>
                                        </asp:DropDownList>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Name of the LAO <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtLAOName" runat="server" CssClass="form-control">  </asp:TextBox>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Designation <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control">  </asp:TextBox>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Phone No <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtPhoneNo" runat="server" CssClass="form-control">  </asp:TextBox>
                                    </div>
                                    <div class="col-sm-4">
                                        <label>Email ID <span style="color: red">*</span>:</label>
                                        <asp:TextBox ID="txtLAOEmailID" runat="server" CssClass="form-control">  </asp:TextBox>
                                    </div>
                                </div>



                                <div class="row">
                                    <div>

                                        <span style="float: right;">
                                            <asp:Button ID="btnSubmitDD" class="btn btn-primary waves-effect waves-light" runat="server" Text="Submit" />

                                        </span>


                                    </div>

                                </div>







                            </div>

                        </ContentTemplate>
                        <Triggers>
                            <%--<asp:PostBackTrigger ControlID="btnSubmitPN" />
                        <asp:PostBackTrigger ControlID="rdsia" />--%>
                        </Triggers>
                    </asp:UpdatePanel>


                </div>










            </div>
        </div>

    </section>

    <link href="../assets/assets/css/jquery-ui.min.css" rel="stylesheet" />
    <%--<link href="../assets/css/Datepicker.css" rel="stylesheet" />--%>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>
    <script src="../assets/bootstrap.min.js"></script>
    <script src="CustomJS/ValidateToken.js"></script>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script src="../assets/assets/jquery.ui.core.js"></script>
    <script src="../assets/assets/jquery.ui.datepicker.js"></script>
    <%--closing scripts--%>
    <%--<script src="../assets/css/Datepicker.js"></script>--%>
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
            dateFormat: "dd/mm/yy",
            autoclose: true,
            yearRange: "-100:+0",
            //maxDate: new Date(currentYear, currentMonth, currentDate)

        });


    </script>





</asp:Content>
