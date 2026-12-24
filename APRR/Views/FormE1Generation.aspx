<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="FormE1Generation.aspx.cs" Inherits="APRR.Views.FormE1Generation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="../assets/bootstrap/jquery.min.js"></script>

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
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfConfirm" runat="server" />

    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Form-E-1 </h5>

                    <br />
                    <h5 style="text-align: center; font-size: 15px;">For Land owners</h5>
                    <br />
                    <h5 style="text-align: center; font-size: 15px;">(See rule 7 (b)(i))</h5>
                    <br />


                </div>
                <%-- <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>
                <asp:HiddenField ID="hfSignEnable" runat="server" />
                <asp:HiddenField ID="hdntokentype" runat="server" />

                <div class="row">
                    <div class="col-md-4"></div>

                    <div class="col-md-4"></div>
                </div>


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
                </div>



                <asp:Panel ID="pnlform" runat="server" Visible="false">
                    <div class="row">
                        <div class="table-responsive">
                            <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tbldatatable"
                                Width="100%" ShowHeaderWhenEmpty="true" OnPreRender="gvAGFinal_PreRender" OnRowCommand="gvAGFinal_RowCommand" OnRowDataBound="gvAGFinal_RowDataBound">

                                <Columns>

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

                                    <asp:TemplateField HeaderText="Form E">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="lnkdownload" runat="server" CssClass="btn btn-primary gen" Text="Download" CommandName="Downloadforme" CommandArgument='<%# Eval("IDK") %>'></asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Acceptance Document">
                                        <ItemTemplate>
                                            <asp:FileUpload ID="fpAcceptance" runat="server" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="Remarks">
                                        <ItemTemplate>
                                           <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" Width="500" TextMode="MultiLine" Text='<%#Eval("Acceptance_remarks") %>'></asp:TextBox>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Action">
                                        <ItemTemplate>
                                            <asp:HiddenField ID="hdnIS_Accepted" runat="server" Value='<%#Eval("IS_Accepted") %>' />
                                            <%----%>
                                            <%--<input id="btnforward" type="button" class="btn btn-primary" value="Acceptance" OnClientClick="GetSelectedRow(this); return false;" onclick="GetSelectedRow(this);" />--%>
                                            <asp:LinkButton ID="lnkacceptence" runat="server" CssClass="btn btn-primary gen"
                                                Text="Acceptance"  OnClientClick="return confirmAccept1(this);"></asp:LinkButton>
                                            <%--<asp:LinkButton ID="lnkacceptenceMain" runat="server" OnClick="lnkacceptenceMain_Click" CssClass="btn btn-primary gen" Text="Acceptances" CommandArgument='<%# Eval("IDK") %>'></asp:LinkButton>--%>
                                            <%--onclick="lnkacceptenceMain_Click" OnClientClick="return confirmAccept1(this);"   --%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </div>
                    <br />
                </asp:Panel>
                <%--</ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="rbtnlstAGNonAG" />
                        <asp:PostBackTrigger ControlID="ddlProject" />
                        <asp:PostBackTrigger ControlID="ddlRequisition" />
                        <asp:PostBackTrigger ControlID="ddlfromc" />
                        <asp:PostBackTrigger ControlID="gvAGFinal" />
                       
                    </Triggers>
                </asp:UpdatePanel>--%>
            </div>
        </div>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        function getBase64(file) {
            var reader = new FileReader();
            reader.readAsDataURL(file);
            reader.onload = function () {
                console.log(reader.result);
            };
            reader.onerror = function (error) {
                console.log('Error: ', error);
            };
        }
        function confirmAccept1(UserLink) {
            var row = UserLink.parentNode.parentNode;
            var rowIndex = row.rowIndex - 1;

            var idk = $("#ContentPlaceHolder1_gvAGFinal_hdnidkagri_" + rowIndex).val();
            var txtremarks = $("#ContentPlaceHolder1_gvAGFinal_txtremarks_" + rowIndex).val();
            
            //var idk = "";
            var Type = $('#ContentPlaceHolder1_rbtnlstAGNonAG').find('input:checked').val();
             if (txtremarks == "") {
                   Message('Error', 'Please Enter Remarks', 'error');
              
                    return false;
                }
           
            var file_Acceptance = document.getElementById("ContentPlaceHolder1_gvAGFinal_fpAcceptance_" + rowIndex);
            if (file_Acceptance.value == "" || file_Acceptance.value == null) {
                    Message('Error', 'Please Upload Acceptance Document', 'error');
                    document.getElementById("ContentPlaceHolder1_gvAGFinal_fpAcceptance_" + rowIndex).focus();
                    
                    return false;
                }
            else if (file_Acceptance != null && file_Acceptance.files != null && file_Acceptance.files.length > 0 && typeof (file_Acceptance.files) != undefined) {
                if (file_Acceptance.files[0].type != "application/pdf") {
                        Message('Error', 'Please Upload Document file .pdf file only', 'error');
                      
                        return false;
                    }
                }
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Accept ?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed == true) {
                    {
                        var project = document.getElementById("ContentPlaceHolder1_ddlProject").value;
                        var reqno = document.getElementById("ContentPlaceHolder1_ddlRequisition").value;
                        var formcid = document.getElementById("ContentPlaceHolder1_ddlfromc").value;
                      //  var bas64file = getBase64(document.getElementById("ContentPlaceHolder1_gvAGFinal_fpAcceptance_" + rowIndex).files[0]);
                        var formData = new FormData();
                        //data.append('RegistrationNo', RegId); Testing
                        formData.append('IDK', idk);
                        formData.append('rbtnlstAGNonAG', Type);
                        formData.append('formcid', formcid);
                        formData.append('project', project);
                        formData.append('reqno', reqno);
                        formData.append('remarks', txtremarks);
                        formData.append('accfile', $("#ContentPlaceHolder1_gvAGFinal_fpAcceptance_" + rowIndex)[0].files[0]);
                        $.ajax({
                            type: "POST",
                            url: "Uploadhandler.ashx",
                            data: formData,
                            contentType: "application/json; charset=utf-8",
                          //  data: "{'IDK':'" + idk + "','rbtnlstAGNonAG':'" + Type + "','formcid':'" + formcid + "','project':'" + project + "','reqno':'" + reqno + "','fileBase64': '" + bas64file + "'}",
                          //  contentType: "application/json; charset==utf-8",
                         //   dataType: "json",
                            cache: false,
                            contentType: false,
                            processData: false,
                            success: function (data) {
                                debugger;
                                if (data!= '') {
                                    if (data== "1") {
                                       // Message('Success', 'Acceptance Submitted Successfully!', 'success');
                                        Swal.fire({
                                            title: 'Success!',
                                            text: 'Acceptance Submitted Successfully!',
                                            icon: 'success',
                                        }).then((value) => {
                                            window.location.href = "FormE1Generation.aspx";
                                        });
                                        // window.location.href = "FormE1Generation.aspx";
                                        return false;
                                    }
                                    else {
                                        Message('Error', 'Failed to Submit!', 'error');
                                        return false;
                                    }
                                }
                                else {
                                    Message('Error', 'Failed to Submit!', 'error');
                                    return false;
                                }
                                //}
                                return false;
                            },
                            error: function (response) {
                                debugger;
                                var Res = response;
                                return false;
                            }
                        });
                        //return false;
                    }
                }
                return false;
            });

            return false;

        }
        function confirmAccept() {
            debugger;
            var t = document.getElementById('ContentPlaceHolder1_hfConfirm').value;
            //alert(e);
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Accept ?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                  //  return true;
                    t = "true";
                    document.getElementById(t).value = "true";

                }
                t = "false";
                document.getElementById(t).value = "false";

            });
           
            return t;

        }
       
        function GetSelectedRow(UserLink) {
            var row = UserLink.parentNode.parentNode;
            var rowIndex = row.rowIndex - 1;

            var isConfirmed = false;
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Accept ?',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes',
                //closeOnConfirm: false


            }).then((result) => {
                debugger;
                if (result.isConfirmed == true) {
                    // $("#ContentPlaceHolder1_gvAGFinal_lnkacceptenceMain_" + rowIndex).trigger('click');
                    //$("#ContentPlaceHolder1_gvAGFinal_lnkacceptence_" + rowIndex).trigger('click');
                    $("#ContentPlaceHolder1_gvAGFinal_lnkacceptenceMain_" + rowIndex).click();
                    //$("[id*=ContentPlaceHolder1_gvAGFinal_lnkacceptenceMain_" + rowIndex).click();

                }
                //if (isConfirmed == false) {

                //}
                //else {
                //    $("#ContentPlaceHolder1_gvAGFinal_lnkacceptence_" + rowIndex).click();
                //    return true;
                //}
                //return false;
            });
            //return false;
        }
    </script>

    <%--<script type="text/javascript">
        $(document).ready(function () {
            $.ajax({
                type: "POST",
                contentType: "application/json; charset=utf-8",
                url: "Default.aspx/BindDatatable",
                data: "{}",
                dataType: "json",
                success: function (data) {
                    for (var i = 0; i < data.d.length; i++) {
                        $("#gvDetails").append("<tr><td>" + data.d[i].UserId + "</td><td>" + data.d[i].UserName + "</td><td>" + data.d[i].Location + "</td></tr>");
                    }
                },
                error: function (result) {
                    alert("Error");
                }
            });
        });
    </script>--%>
</asp:Content>
