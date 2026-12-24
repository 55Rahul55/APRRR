<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LtrSIANonExemption.aspx.cs" Inherits="APRR.Views.LtrSIANonExemption" %>


<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server">

    </asp:ScriptManager>
    <style>
        .card-style1{padding:5px 5px !important}
        
    </style>
    <section class="contact-box">
        <%--;padding-top:50px !important--%>
        <div class="container">
            <div class="card-style1">
               
                
                <asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>
                        
                            <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                         <h5 class="formmainheading" style="text-align: center;margin:5px">Order of SIA Non Exemption</h5>
                            <div class="row nomar text_align_center">
                                <div class="col-sm-3 f1bg st">
                                   
                                        <label class="formlabel">Name of the Project <span style="color: red">*</span>:</label>
                                   
                                </div>
                                <div class="col-sm-3 f2bg">

                                    <asp:DropDownList ID="ddlproj" runat="server" CssClass="form-control" AutoPostBack="true" Style="font-size: 15px" OnSelectedIndexChanged="ddlproj_SelectedIndexChanged">
                                    </asp:DropDownList>

                                </div>

                                <div class="col-sm-3 f1bg st">
                                    

                                        <label class="formlabel">Requisiton Number <span style="color: red">*</span>:</label>
                                    
                                </div>
                                <div class="col-sm-3 f2bg">

                                    <asp:DropDownList ID="ddlRequisitonNo" runat="server" CssClass="form-control" AutoPostBack="true" Style="font-size: 15px" OnSelectedIndexChanged="ddlRequisitonNo_SelectedIndexChanged">
                                    </asp:DropDownList>

                                </div>

                                <asp:Label ID="Label1" runat="server" Style="color: red; font-weight: bold; text-align: center" Visible="false"></asp:Label>
                            </div>
                         </div>
                                </div>
                            <div class="" id="divgrid" visible="false" runat="server">
                                <div class="row" style="margin: 10px 0px;">
                                    <%----%>

                                    <div>
                                        <%--style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">--%>
                                        <asp:GridView ID="grdReport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%" AutoPostBack="true"
                                            AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                            HorizontalAlign="Center" OnPreRender="grdReport_PreRender" OnRowDataBound="grdReport_RowDataBound">
                                            <%--Font-Bold="True"--%>

                                            <Columns>

                                                <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />

                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="District  Name" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDistName" runat="server" Text='<%# Eval("DistName") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="250px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblProject_Name" runat="server" Text='<%# Eval("Project_Name") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Name Of Agency / Deparment" HeaderStyle-Width="200px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDept" runat="server" Text='<%# Eval("Name Of Agency Deparment") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Department Name" HeaderStyle-Width="220px">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>

                                                <asp:TemplateField HeaderText="Total Agriculture Land Area Required (In Acrs)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblagriland" runat="server" Text='<%# Eval("Area_Agri_Land")%>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="Total Non-Agriculture Land Area Required (In Sq. Yrds)" HeaderStyle-Width="250px" ItemStyle-HorizontalAlign="Right">
                                                    <ItemTemplate>
                                                        <asp:Label ID="lblnonagriland" runat="server" Text='<%# Eval("Area_NonAgri_Land") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>



                                                <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                                    <ItemTemplate>
                                                        <asp:Label ID="EstimatedCostOfProject" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
                                                    </ItemTemplate>
                                                </asp:TemplateField>


                                            </Columns>
                                        </asp:GridView>
                                    </div>
                                </div>

                                <div class="row px-3">
                                    <div class="col-sm-3">
                                        <div class="backs">
                                            <label class="formlabel">Upload the order of SIA Non Exemption<span style="color: red">*</span> :</label>
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:FileUpload ID="FileExeemption" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hyfileexemp" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div> 
                                      <div class="col-sm-2 ">
                                        <div class="backs">
                                           <asp:Label ID="lblremarkscol" runat="server" style="font-weight:600" CssClass="formlabel">Remarks <span style="color: red">*</span> :</asp:Label>
                                          
                                        </div>
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:TextBox ID="txtremarks" runat="server" CssClass="form-control" MaxLength="500"
                                            AutoComplete="off" TextMode="MultiLine" Height="38" Rows="1" onkeyup="cnt()" style="padding:5px 10px !important"></asp:TextBox>
                                        <asp:Label ID="Label2" runat="server" Style="display: none; color: red" Text="500 Remaining Characters "></asp:Label>

                                    </div>
                                    </div>
                                  
                                <asp:Panel ID="pnluploadcol" runat="server"  Visible="false">
                                     
                                                <div class="row px-3 px-3">
                                    <div class="col-sm-3">
                                       <div class="backs">
                                             <label  class="formlabel"> Upload Expert Committe Report <span style="color: red">*</span> :</label>
                                        </div>
                                          
                                       
                                    </div>
                                    <div class="col-sm-3">
                                        <asp:FileUpload ID="fileexpert" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hyexpert" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                              
                                    <div class="col-sm-2">
                                       <div class="backs">
                                             <label  class="formlabel"> Gramasabha Resolution Report <span style="color: red">*</span> :</label>
                                        </div> 
                                    </div>
                                        
                                    <div class="col-sm-3">
                                    <asp:FileUpload ID="filegramasabha" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hygramasabha" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                </div>
                              
                                </div> 
                                                <div class="row mt-3 px-3">
                                      <div class="col-sm-3">
                                        <div class="backs">
                                            <label  class="formlabel"> SIA Final Report <span style="color: red">*</span> :</label>
                                       </div>
                                    </div>
                                  <div class="col-sm-3">
                                        <asp:FileUpload ID="filesiafinalreport" CssClass="form-control" runat="server" />
                                        <asp:HyperLink ID="hysiafinalreport" runat="server" CssClass="btn btn-primary" Target="_blank" Visible="false" >View / Download</asp:HyperLink>
                                    </div>
                             
                                </div>
                                        <div class="row px-3">
                                        <div class="float-end">
                                            <asp:LinkButton ID="lnkexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit"  OnClientClick="return validatedata();"></asp:LinkButton>
                                            <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-primary" Text="Submit" OnClick="btnsubmit_Click" style="display:none"></asp:Button>
                                            &nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="btnClear" runat="server" CssClass="btn btn-danger" Text="Clear" OnClick="btnClear_Click"></asp:Button>

                                        </div> 
                                </div>
                                    
                                                  <div class="col-sm-8 f2bg p-1 float-end mt-3">
                                                    <asp:LinkButton ID="lnknonexmsubmit" runat="server" CssClass="btn btn-success" Text="Submit"  OnClientClick="return validateNonsiadata();"></asp:LinkButton>
                                                    <asp:Button ID="btnnonexesubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnnonexesubmit_Click" style="display:none" />
                                                    <%--<asp:Button ID="btnexempsubmit" runat="server" CssClass="btn btn-success" Text="Submit" OnClick="btnexempsubmit_Click" OnClientClick="return validatesiadata();"></asp:Button>--%>
                                                     <br />
                                                </div>
                                      
                                             
                                            </asp:Panel>
                                    
                            </div>


                        
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="btnsubmit" />
                        <asp:PostBackTrigger ControlID="btnClear" />
                        <asp:PostBackTrigger ControlID="grdReport" />
                        <asp:PostBackTrigger ControlID="ddlproj" />
                        <asp:PostBackTrigger ControlID="ddlRequisitonNo" />
                    </Triggers>
                </asp:UpdatePanel>

            </div>
        </div>



    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>

    <script type="text/javascript">

        //function cnt() {
        //    debugger;
        //    var a = document.valueOf("txtremarks").length;
        //    var ab =   document.getElementById("Label2");
        //    var count = 500 - a;
        //    ab.innerHTML = count;
        //    }



        function validatedata() {
            if (document.getElementById('<%= ddlproj.ClientID %>').value == "") {
                Message('Error', 'Please Select Name of the Project', 'error');
                document.getElementById('<%= ddlproj.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= ddlRequisitonNo.ClientID %>').value == "") {
                Message('Error', 'Please Select Requisiton Number', 'error');
                document.getElementById('<%= ddlproj.ClientID %>').focus();
                 return false;
             }
             if (document.getElementById('<%= FileExeemption.ClientID %>').value == "") {
                Message('Error', 'Please Upload the order of SIA Non Exemption ', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
                return false;
            }
            if (document.getElementById('<%= txtremarks.ClientID %>').value == "") {
                Message('Error', 'Please Enter Remarks ', 'error');
                document.getElementById('<%= txtremarks.ClientID %>').focus();
                return false;
            }

            <%-- FileUpload Validation--%>
            var x = document.getElementById('<%=FileExeemption.ClientID %>').value;
            if (x == '') {
                Message('Error', 'Please  Upload the order of SIA Non Exemption ', 'error');
                document.getElementById('<%=FileExeemption.ClientID %>').focus();
                return false;
            }
            var ar_name = x.split('.');

            if (ar_name != null) {
                if (ar_name.length == "2") {
                    if (ar_name[ar_name.length - 1].toLowerCase() != "pdf") {
                        Message('Error', 'Please upload file only in pdf format', 'error');

                        document.getElementById('<%=FileExeemption.ClientID %>').value = "";
                        return false;
                    }
                }
                else {
                    Message('Error', 'Invalid File Name', 'error');
                    document.getElementById('<%=FileExeemption.ClientID %>').value = "";
                    document.getElementById('<%=FileExeemption.ClientID %>').focus();
                    return false;
                }
            }
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Forward to Commissioner',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    $("[id*=ContentPlaceHolder1_btnsubmit]").click();
                    return true;

                }
                else {
                    return false;
                }
            });
            return false;
        }
             function validateNonsiadata() {
          
            var FileExeemption = document.getElementById('<%= fileexpert.ClientID %>');
            if (FileExeemption.value == "" || FileExeemption.value == null) {
                    Message('Error', 'Please Upload Expert Committee Report', 'error');
                document.getElementById('<%= FileExeemption.ClientID %>').focus();
             
                return false;
                }
                else if (FileExeemption != null && FileExeemption.files != null && FileExeemption.files.length > 0 && typeof (FileExeemption.files) != undefined) {
                    if (FileExeemption.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
                var filegramasabha = document.getElementById('<%= filegramasabha.ClientID %>');
                if (filegramasabha.value == "" || filegramasabha.value == null) {
                    Message('Error', 'Please Upload Gramasabha Resolution Report', 'error');
                document.getElementById('<%= filegramasabha.ClientID %>').focus();
             
                return false;
                }
                else if (filegramasabha != null && filegramasabha.files != null && filegramasabha.files.length > 0 && typeof (filegramasabha.files) != undefined) {
                    if (filegramasabha.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                }
                var filesiafinalreport = document.getElementById('<%= filesiafinalreport.ClientID %>');
                if (filesiafinalreport.value == "" || filesiafinalreport.value == null) {
                    Message('Error', 'Please Upload SIA Final Report', 'error');
                document.getElementById('<%= filesiafinalreport.ClientID %>').focus();
             
                return false;
                }
                else if (filesiafinalreport != null && filesiafinalreport.files != null && filesiafinalreport.files.length > 0 && typeof (filesiafinalreport.files) != undefined) {
                    if (filesiafinalreport.files[0].type != "application/pdf") {
                            Message('Error', 'Please Upload Document file .pdf file only', 'error');
                
                    return false;
                        }
                    }
            Swal.fire({
                title: 'Are you sure?',
                text: 'Do you want to Submit',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#3085d6',
                cancelButtonColor: '#d33',
                confirmButtonText: 'Yes'

            }).then((result) => {
                if (result.isConfirmed) {
                    $("[id*=ContentPlaceHolder1_btnnonexesubmit]").click();
                    return true;

                }
                else {
                    return false;
                }
            });
            return false;
        }

    </script>


    <script type="text/javascript">
        function cnt() {
            //debugger;
            document.getElementById("ContentPlaceHolder1_Label2").style.display = "block";
            var a = document.getElementById("ContentPlaceHolder1_txtremarks").value;
            document.getElementById("ContentPlaceHolder1_Label2").innerHTML = 500 - a.length + " Remaining Characters";
        }

    </script>

</asp:Content>
