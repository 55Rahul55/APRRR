<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AdminUploadDocs.aspx.cs" Inherits="APRR.Views.AdminUploadDocs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

     <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <input type="hidden" id="div_position" name="div_position" />
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <asp:HiddenField ID="hfappno" runat="server" />

    <section class="contact-box">
        <div class="container">
            <div class="card-style1" style="padding-top: 30px;">
                <h5 class="formmainheading"> Upload Documents </h5>
                <asp:Label ID="lblAppID" Visible="false" runat="server"></asp:Label>




                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-sm-4">
                        <label>Select <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlPNDD" runat="server" CssClass="form-control">
                            <asp:ListItem Value="">Select</asp:ListItem>
                            <asp:ListItem Value="PN">Up to PN</asp:ListItem>
                            <asp:ListItem Value="DD">Up to DD</asp:ListItem>
                        </asp:DropDownList>
                    </div>



                </div>

                <div id="divdetails" runat="server">

                   <%-- <h6>Agriculture : </h6>--%>

                    <div class="row">


                        <div class="outer-wrapper">

                            <%--PattadarPassBookID	PattadarPassBook_FilePath	OneBID	OneB_FilePath	AdangalID	Adangal_FilePath	DFormPattaID	
                                                DFormPatta_FilePath	ECID	EC_FilePath	RegistrationDocumentID	RegistrationDocument_FilePath	
                                                LinkDocumentID	LinkDocument_FilePath	WillID	Will_FilePath	FamilyMemberCertificateID	FamilyMemberCertificate_FilePath
                                                PattadarPassBookName	OneBName	AdangalName	DFormPattaName	ECName	RegistrationDocumentName	LinkDocumentName	
                                                    WillName	FamilyMemberCertificateName 
                                                    
                                --%>

                            <%--<asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false"
                                CssClass="table table-bordered table-hover tblJdatatable" ShowHeaderWhenEmpty="true"
                                Width="100%" >
                                
                                <Columns>
                                    
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50">
                                        <ItemTemplate>
                                            <span>

                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="140" Text='<%#Eval("MandalID") %>'></asp:Label>
                                            <asp:Label ID="lblMandalName" runat="server" Width="140" Text='<%#Eval("MandalName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Village" ItemStyle-Width="140">
                                        <ItemTemplate>
                                            <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="140" Text='<%#Eval("VillageID") %>'></asp:Label>
                                            <asp:Label ID="lblVillageName" runat="server" Width="140" Text='<%#Eval("VillageName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Survey No" ItemStyle-Width="110">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="110" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="110">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="110" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="120" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="120" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                   
                                    <asp:TemplateField HeaderText="Classification of Land" ItemStyle-Width="110">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="110" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="110" Text='<%#Eval("Description") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Land Type" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                            <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Khatha No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKhathaNo" runat="server" Width="100" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Aadhar No" ItemStyle-Width="100">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="100" Text='<%#Eval("AadharNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Name of the Land Owner" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/Husband Name" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Phone No" ItemStyle-Width="90">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPhoneNo" runat="server" Width="90" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Owner Extent in Acres" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent Selection" ItemStyle-Width="120">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Area under requisition(in Acres)" ItemStyle-HorizontalAlign="Right" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Right"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="North" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="East" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="West" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="South" ItemStyle-Width="150">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="No.of Trees" ItemStyle-Width="90">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="90" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                    <asp:TemplateField HeaderText="No.of Structures" ItemStyle-Width="118">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="118" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>


                                    
                                </Columns>
                            </asp:GridView>--%>


                        </div>
                    </div>

                    <div class="row">
                        <h4></h4>
                        <div class="col-sm-4">
                            <label>Upload SIAExemption(.pdf only) <span style="color: red">*</span>:</label>
                            <asp:FileUpload ID="flSIAExemption" runat="server" CssClass="form-control f1" Style="width: 100%;"></asp:FileUpload>
                           
                        </div>
                        <div class="col-sm-5">
                        </div>

                    </div>



                    <div class="row">
                        <div class="float-end mb-p">


                            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary" Text="Submit" />


                        </div>
                    </div>
                </div>

            </div>
        </div>

    </section>


</asp:Content>
