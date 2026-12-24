<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="Blockchain.aspx.cs" Inherits="APRR.Views.Blockchain" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager> 
    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hdndistid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfDatePN" runat="server" />
    <section class="contact-box">

        <div class="container">
            <div class="card-style1" style="padding-top: 15px;">
                 <br />
                <div class="row">
                    <h5 style="text-align: center; font-size: 18px;">Post the Document to Blockchain </h5>

                    <br />
                  
                   

                </div>
                <br />
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        <div class="row">
                            <div class="col-sm-4">
                                <label>Name of the Project <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlprojectname" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlprojectname_SelectedIndexChanged">
                                    <asp:ListItem Value="00">Select</asp:ListItem>
                                     <asp:ListItem Value="CRR00002">POLAVARAM IRRIGATION PROJECT</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>Requisition No. <span style="color: red;">*</span>:</label>
                                <asp:DropDownList ID="ddlreqNo" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlreqNo_SelectedIndexChanged">
                                   
                                </asp:DropDownList>
                            </div>
                            <div class="col-sm-4">
                                <label>PN ID <span style="color: red; font-weight: bold">*</span>:</label>
                                <asp:DropDownList ID="ddlpnid" AutoPostBack="true" runat="server" CssClass="form-control" OnSelectedIndexChanged="ddlpnid_SelectedIndexChanged">
                                </asp:DropDownList>
                            </div>
                         
                        </div>
                        <asp:Panel ID="pnlupload" runat="server" Visible="false">
                              <div class="row">
                               <div class="col-sm-4">
                                <label>PN Extent :</label>
                                <asp:Label runat="server" ID="lblextent" CssClass="form-control dis"></asp:Label>

                            </div>
                              <div class="col-sm-4">
                        <label>Date of PN :</label>
                        <asp:Label runat="server" ID="lbldate" CssClass="form-control dis"></asp:Label>

                    </div>
                             <div class="col-sm-4">
                        <label>Upload PN :</label>
                       <asp:FileUpload ID="filepn" runat="server" CssClass="form-control" />

                    </div>
                        </div>
                        <div class="row">
                        <div class="col-sm-12 mb-mr">
                         
                            <div class="text-center">
                                <input id="btnforward" type="button" value="Submit" class="btn btn-primary gen" Font-Bold="true" />
                                <asp:Button ID="btnaccept" runat="server" Text="Submit"  style="display:none"  OnClick="btnaccept_Click" CssClass="btn btn-primary gen"  />
                              
                            </div>
                        </div>
                    </div>
                        </asp:Panel>
                      
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="ddlprojectname" />
                        <asp:PostBackTrigger ControlID="ddlreqNo" />
                        <asp:PostBackTrigger ControlID="ddlpnid" />
                        <asp:PostBackTrigger ControlID="btnaccept" />
                    </Triggers>
                </asp:UpdatePanel>
           
                <div>

                 
            
                    
                </div>

            </div>

        </div>
     
    </section>
     <script src="CustomJS/ValidateToken.js"></script>
     <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <script>
        $(function () {
            $("#btnforward").click(function () {
  var file_LAO_Inspection = document.getElementById('<%= filepn.ClientID %>');
                if (file_LAO_Inspection.value == "" || file_LAO_Inspection.value == null) {
                    Message('Error', 'Please Upload PN File', 'error');
                document.getElementById('<%= filepn.ClientID %>').focus();
                e.preventDefault();
                return false;
                }
                else if (file_LAO_Inspection != null && file_LAO_Inspection.files != null && file_LAO_Inspection.files.length > 0 && typeof (file_LAO_Inspection.files) != undefined) {
                    if (file_LAO_Inspection.files[0].type != "application/pdf") {
                    Message('Error', 'Please Upload Document file .pdf file only', 'error');
                    e.preventDefault();
                    return false;
                }
                }
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'Do you want to ' + $(this).val(),
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: '#3085d6',
                    cancelButtonColor: '#d33',
                    confirmButtonText: 'Yes'

                }).then((result) => {
                    if (result.isConfirmed) {
                       
                        $("[id*=btnaccept]").click();
                        //if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "Y") {
                        //    $('#tokenPassword').val('');
                        //    callListCHProvider();
                        //    //callListCertificate();
                        //    document.getElementById("ContentPlaceHolder1_hdnbtntype").value = "F";
                        //}
                        //if (document.getElementById("ContentPlaceHolder1_hfSignEnable").value == "N") {
                          
                        //}

                    }
                })
            })

        })
        function validatedata() {

        }
    </script>
</asp:Content>
