<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="ViewPNCRR.aspx.cs" Inherits="APRR.Views.ViewPNCRR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .outerCon {
            overflow: hidden;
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
            height: 355px;
            box-shadow: 0px 0px 10px #918c8c;
        }
        /*body {
            height: 100vh;
        }*/
        #ContentPlaceHolder1_pnlform {
            width: 100% !important;
        }

        .registrationform {
            margin-top: 10px !important;
            padding: 0px;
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

        #ContentPlaceHolder1_gvPNLAO thead tr th {
            background: #2c587e !important;
            color: #fff;
        }

        #ContentPlaceHolder1_gvPNLAO tbody tr th {
            background: #2c587e !important;
            color: #fff;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <section class="contact-box">
        <asp:UpdatePanel ID="up1" runat="server" class="container">
            <ContentTemplate>


                <asp:Panel ID="pnlform" runat="server">

                    <div class="container-fluid">
                        <div class="registrationform">


                            <div class="col-md-12" style="margin-bottom: 5px">
                                <div class="row nomar">
                                    <div class="forms1 text_align_center" style="padding: 0px; border: 2px solid #2c587e; border-radius: 5px;">
                                        <h6 class="text-center formmainheading" style="margin: 5px;">PN Details</h6>

                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg st">
                                                <label class="formlabel st">District:</label></div>
                                            <div class="col-md-3 f2bg">
                                                <asp:DropDownList ID="ddlDistrict" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddldistrict_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                            <div class="col-md-3 f1bg st">
                                                <label class="formlabel st">Project Name:</label></div>
                                            <div class="col-md-3 f2bg">
                                                <asp:DropDownList ID="ddlProjectName" runat="server" AutoPostBack="true" CssClass="form-control" Style="font-size: 16px" OnSelectedIndexChanged="ddlprojectname_SelectedIndexChanged">
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-2">
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-12">
                                    <asp:Panel ID="pnlgrid" runat="server" Visible="false">
                                        <div class="forms1 outer-wrapper btn-font" style="border: 2px solid #2c587e; border-radius: 5px; padding: 10px 0px">




                                            <div class="">
                                                <asp:GridView ID="gvPNLAO" runat="server" ShowHeaderWhenEmpty="true"  Width="100%"
                                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                                    HorizontalAlign="Center" OnPreRender="gvPNLAO_PreRender" Style="margin-bottom: 0px" OnRowDataBound="gvPNLAO_RowDataBound">

                                                    <Columns>

                                                        <asp:TemplateField HeaderText="S.No" ItemStyle-HorizontalAlign="Center">
                                                            <ItemTemplate>
                                                                <span>
                                                                    <%--<asp:Label ID="lblSNo" runat="server" Width="70" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                                    <%# Container.DataItemIndex+1 %>
                                                                </span>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                             <asp:TemplateField HeaderText="Project Name">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblpname" runat="server" Width="120" Text='<%#Eval("Project_Name") %>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                           <asp:TemplateField HeaderText="Requisition No.">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblappid" runat="server" Width="120" Text='<%#Eval("Req_ID") %>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>

                                                        <asp:TemplateField HeaderText="PN ID">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblPNId" runat="server" Width="120" Text='<%#Eval("PNID") %>'></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>



                                                <asp:TemplateField HeaderText="Approved Date">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblPNDate" runat="server" Width="150" Text='<%#Eval("PN_Date") %>'></asp:Label>
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Status" ItemStyle-HorizontalAlign="Center">
                                                            <ItemTemplate>
                                                                <asp:Label ID="lblstatus" runat="server" Width="150"></asp:Label>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                                            <ItemTemplate>
                                                                 <asp:HiddenField ID="hdnflag" runat="server" Value='<%#Eval("COL_PN_Final_Flag") %>'/>
                                                                <asp:HiddenField ID="hdnpath" runat="server" Value='<%#Eval("PNFinal_FilePath") %>' />
                                                                <asp:HyperLink ID="hypnlink" runat="server" CssClass="btn btn-primary" Target="_blank" Text="View / Download PN"></asp:HyperLink>
                                                                <%--<asp:LinkButton ID="lnkView" runat="server" CommandArgument='<%# Eval("PNID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>--%>
                                                            </ItemTemplate>
                                                        </asp:TemplateField>
                                                        
                                                    </Columns>
                                                </asp:GridView>
                                            </div>


                                        </div>
                                    </asp:Panel>
                                </div>
                                

                            </div>







                        </div>
                        <asp:HiddenField ID="hfname" runat="server" />
                        <asp:HiddenField ID="hfdesignation" runat="server" />
                        <asp:HiddenField ID="hfpnid" runat="server" />
                           <asp:HiddenField ID="hdnstatus" runat="server" />
                           <asp:HiddenField ID="hfuserid" runat="server" />
                           <asp:HiddenField ID="hfrole" runat="server" />
                                                    <asp:HiddenField ID="hdnregid" runat="server" />
                                                    <asp:HiddenField ID="hdnfilepath" runat="server" />
                                                    <asp:HiddenField ID="hdnflow" runat="server" />
                </asp:Panel>

            </ContentTemplate>
            <Triggers>

                <asp:PostBackTrigger ControlID="ddlprojectname" />
                <asp:PostBackTrigger ControlID="ddldistrict" />
               <%-- <asp:PostBackTrigger ControlID="btnaccept" />
                <asp:PostBackTrigger ControlID="lnkaddnotes" />--%>
              <%--  <asp:PostBackTrigger ControlID="lnkback" />--%>
                <%--<asp:PostBackTrigger ControlID="lnkviewpdf" />--%>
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
              
               <%--  if (document.getElementById('<%= ddlforwardto.ClientID %>').value == "00") {
                     Message('Error', 'Please Select Forward to', 'error');
            document.getElementById('<%= ddlforwardto.ClientID %>').focus();
            return false;
                 }--%>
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

                       $("[id*=btnaccept]").click();

                   }
               })

           });
                $("#btnclarify").click(function () {
                  <%--  if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                          Message('Error', 'Please Enter Remarks', 'error');
                          document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
        }--%>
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
                  <%--  if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                        Message('Error', 'Please Enter Remarks', 'error');
                        document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
        }--%>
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
