<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="AppendixSchedulesEdit.aspx.cs" Inherits="APRR.Views.AppendixSchedulesEdit" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajax" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <style>
        .form-control {
            margin-bottom: 20px;
        }

        label {
            font-weight: 600;
            font-size: 14px;
        }
       .card-style1{
           padding-top:10px !important;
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

        #ContentPlaceHolder1_gvAGData td:first-child {
            display: none;
        }

        #ContentPlaceHolder1_gvAGData tr:first-child {
            display: none;
        }

        /*.copyright {
                position: absolute !important;
                bottom: 0px !important;
            }

        .contact-box {
            min-height: 68vh;
        }*/

        #ContentPlaceHolder1_gvDocs th {
            text-align: center;
            vertical-align: middle;
            background-color: #2c587e !important;
            color: white;
            font-weight: normal;
        }

    </style>
    




</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <asp:HiddenField ID="hfuserid" runat="server" />
    <asp:HiddenField ID="hfrole" runat="server" />
    <section class="contact-box">
        <div class="container">
            <div class="card-style1">
                <h5 class="formmainheading">Schedules  </h5>

                <%--<asp:UpdatePanel ID="up1" runat="server">
                    <ContentTemplate>--%>



                <div class="row">
                    <div class="col-sm-4">
                        <label>Name of the Project <span style="color: red">*</span>:</label>
                        <%-- <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control"
                                     OnSelectedIndexChanged="ddlProjectName_SelectedIndexChanged" AutoPostBack="true">
                                </asp:DropDownList>--%>
                        <asp:DropDownList ID="ddlProjectName" runat="server" CssClass="form-control" >
                        </asp:DropDownList>
                        <asp:Label ID="lblAutoID" runat="server" Visible="false" ></asp:Label>
                        <asp:Label ID="lblApp1_LAO_ID" runat="server" Visible="false" ></asp:Label>
                        <%--App1_LAO_ID, --%>
                    </div>
                   <div class="col-sm-4">
                        <label>District <span style="color: red">*</span>:</label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" >
                        </asp:DropDownList>
                    </div>
                   
                </div>

               

                <%-- </ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />

                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />

                    </Triggers>
                </asp:UpdatePanel>--%>


                <div id="divDetails" runat="server">

                    <h6>Agriculture Lands : </h6>

                    <div class="row">


                        <div class="outer-wrapper">



                            <asp:GridView ID="gvAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblJdatatable"
                                Width="100%"  OnRowDataBound="gvAGFinal_RowDataBound" OnPreRender="gvAGFinal_PreRender" ShowHeaderWhenEmpty="true">

                                <Columns>
                                    <asp:TemplateField HeaderText="" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="50" Visible="false">
                                        <ItemTemplate>
                                            <span>

                                                
                                               
                                              

                                                <asp:Label ID="lblApp1_Agri_Child_LAO_ID" runat="server" Visible="false" Text='<%#Eval("App1_Agri_Child_LAO_ID")%>'></asp:Label>

                                               

                                                <%--<asp:Label ID="lblPattadarPassBookID" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookID")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBookName" runat="server" Visible="false" Text='<%# Eval("PattadarPassBookName")%>'></asp:Label>
                                                <asp:Label ID="lblPattadarPassBook_FilePath" runat="server" Visible="false" Text='<%# Eval("PattadarPassBook_FilePath")%>'></asp:Label>
                                                
                                                <asp:Label ID="lblOneBID" runat="server" Visible="false" Text='<%# Eval("OneBID")%>'></asp:Label>
                                                <asp:Label ID="lblOneBName" runat="server" Visible="false" Text='<%# Eval("OneBName")%>'></asp:Label>
                                                <asp:Label ID="lblOneB_FilePath" runat="server" Visible="false" Text='<%# Eval("OneB_FilePath")%>'></asp:Label>

                                                <asp:Label ID="lblAdangalID" runat="server" Visible="false" Text='<%# Eval("AdangalID")%>'></asp:Label>
                                                <asp:Label ID="lblAdangal_FilePath" runat="server" Visible="false" Text='<%# Eval("Adangal_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblAdangalName" runat="server" Visible="false" Text='<%# Eval("AdangalName")%>'></asp:Label>
                                                
                                                <asp:Label ID="lblDFormPattaID" runat="server" Visible="false" Text='<%# Eval("DFormPattaID")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPatta_FilePath" runat="server" Visible="false" Text='<%# Eval("DFormPatta_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblDFormPattaName" runat="server" Visible="false" Text='<%# Eval("DFormPattaName")%>'></asp:Label>

                                                <asp:Label ID="lblECID" runat="server" Visible="false" Text='<%# Eval("ECID")%>'></asp:Label>
                                                <asp:Label ID="lblEC_FilePath" runat="server" Visible="false" Text='<%# Eval("EC_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblECName" runat="server" Visible="false" Text='<%# Eval("ECName")%>'></asp:Label>

                                                <asp:Label ID="lblRegistrationDocumentID" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentID")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("RegistrationDocument_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblRegistrationDocumentName" runat="server" Visible="false" Text='<%# Eval("RegistrationDocumentName")%>'></asp:Label>

                                                <asp:Label ID="lblLinkDocumentID" runat="server" Visible="false" Text='<%# Eval("LinkDocumentID")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocument_FilePath" runat="server" Visible="false" Text='<%# Eval("LinkDocument_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblLinkDocumentName" runat="server" Visible="false" Text='<%# Eval("LinkDocumentName")%>'></asp:Label>

                                                <asp:Label ID="lblWillID" runat="server" Visible="false" Text='<%# Eval("WillID")%>'></asp:Label>
                                                <asp:Label ID="lblWill_FilePath" runat="server" Visible="false" Text='<%# Eval("Will_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblWillName" runat="server" Visible="false" Text='<%# Eval("WillName")%>'></asp:Label>

                                                <asp:Label ID="lblFamilyMemberCertificateID" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateID")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificate_FilePath" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificate_FilePath")%>'></asp:Label>
                                                <asp:Label ID="lblFamilyMemberCertificateName" runat="server" Visible="false" Text='<%# Eval("FamilyMemberCertificateName")%>'></asp:Label>

                                              --%>


                                                
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="50px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center" ItemStyle-Width="70">
                                        <ItemTemplate>
                                            <span>
                                              
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>

                                        <ItemStyle HorizontalAlign="Center" Width="70px"></ItemStyle>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation">
                                        <ItemTemplate>
                                            <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="180" Text='<%#Eval("MandalID") %>'></asp:Label>
                                            <asp:Label ID="lblMandalName" runat="server" Width="180" Text='<%#Eval("MandalName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Village">
                                        <ItemTemplate>
                                            <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="150" Text='<%#Eval("VillageID") %>'></asp:Label>
                                            <asp:Label ID="lblVillageName" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Survey No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Total Extent<br> in Acres">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="170" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                 
                                    <asp:TemplateField HeaderText="Classification<br> of Land">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Land Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandTypeID" runat="server" Visible="false" Width="120" Text='<%#Eval("LandTypeID") %>'></asp:Label>
                                            <asp:Label ID="lblLandType" runat="server" Width="120" Text='<%#Eval("LandType") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Khatha No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblKhathaNo" runat="server" Width="120" Text='<%#Eval("KhataNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Aadhar No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAadharNo" runat="server" Width="140" Text='<%#Eval("AadharNo") %>'></asp:Label>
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

                                    <asp:TemplateField HeaderText="Phone No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPhoneNo" runat="server" Width="120" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Owner Extent in Acres">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent Selection">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Area under requisition(in Acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAreaunderRequisition" runat="server" Width="150" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                     <asp:TemplateField HeaderText="North">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="East">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="West">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                    <asp:TemplateField HeaderText="South">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>

                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="No. of Trees">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="120" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No. of Structures">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>
                    <br />

                    
                      <h6>Non Agriculture Lands : </h6>

                    <div class="row">
                        <div class="outer-wrapper">

                            <asp:GridView ID="gvNonAGFinal" runat="server" AutoGenerateColumns="false" CssClass="table table-bordered table-hover tblNonAGJdatatable"
                                Width="100%" ShowHeaderWhenEmpty="true"  OnRowDataBound="gvNonAGFinal_RowDataBound" OnPreRender="gvNonAGFinal_PreRender">

                                <Columns>
                                    
                                    <asp:TemplateField HeaderText="S.No." ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <span>
                                                <%--asp:Label ID="lblSNo" runat="server" Width="50" Text='<%#Eval("SNo") %>'></asp:Label>--%>
                                                <%# Container.DataItemIndex+1 %>
                                            </span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Mandal / Municipality / Municipal Corporation">
                                        <ItemTemplate>
                                            <asp:Label ID="lblMandalID" runat="server" Visible="false" Width="180" Text='<%#Eval("MandalID") %>'></asp:Label>
                                            <asp:Label ID="lblMandalName" runat="server" Width="180" Text='<%#Eval("MandalName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Village">
                                        <ItemTemplate>
                                            <asp:Label ID="lblVillageID" runat="server" Visible="false" Width="150" Text='<%#Eval("VillageID") %>'></asp:Label>
                                            <asp:Label ID="lblVillageName" runat="server" Width="150" Text='<%#Eval("VillageName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Survey No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSurveyNo" runat="server" Width="150" Text='<%#Eval("RSR_SurveyNo") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Total Extent in Acres">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRExtent" runat="server" Width="170" Text='<%#Eval("RSR_TotalExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="RSR Sub Division">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivision" runat="server" Width="150" Text='<%#Eval("RSR_SubDivision") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="RSR Sub Division Extent(acres)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblRSRSubDivExtent" runat="server" Width="150" Text='<%#Eval("RSR_SubDivisionExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Classification of Land">
                                        <ItemTemplate>
                                            <asp:Label ID="lblLandClassificationID" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                            <asp:Label ID="lblLandClassification" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>

                                            <%--<asp:Label ID="Label1" runat="server" Visible="false" Width="120" Text='<%#Eval("ClasificationLand") %>'></asp:Label>
                                                <asp:Label ID="Label2" runat="server" Width="120" Text='<%#Eval("Description") %>'></asp:Label>--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="TP No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblTPNo" runat="server" Width="120" Text='<%#Eval("TPNo") %>'></asp:Label>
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
                                    <asp:TemplateField HeaderText="Name of the Pattadar">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharName" runat="server" Width="150" Text='<%#Eval("NameOfPattadhar") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Father/Husband Name">
                                        <ItemTemplate>
                                            <asp:Label ID="lblFatherName" runat="server" Width="150" Text='<%#Eval("Father_HusbandName") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Phone No">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPhoneNo" runat="server" Width="120" Text='<%#Eval("Mobile_Number") %>'></asp:Label>
                                        </ItemTemplate>

                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Owner Extent in Sq. Yards">
                                        <ItemTemplate>
                                            <asp:Label ID="lblPattadharExtent" runat="server" Width="120" Text='<%#Eval("PattadharExtent") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Extent Selection">
                                        <ItemTemplate>
                                            <asp:Label ID="lblExtentSelection" runat="server" Width="120" Text='<%#Eval("ExtentSelection") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Area under requisition(in Sq. Yards)">
                                        <ItemTemplate>
                                            <asp:Label ID="lblAreaunderRequisition" runat="server" Width="180" Text='<%#Eval("AreaUnderRequisition") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="North">
                                        <ItemTemplate>
                                            <asp:Label ID="lblNorth" runat="server" Width="150" Text='<%#Eval("North") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="East">
                                        <ItemTemplate>
                                            <asp:Label ID="lblEast" runat="server" Width="150" Text='<%#Eval("East") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="West">
                                        <ItemTemplate>
                                            <asp:Label ID="lblWest" runat="server" Width="150" Text='<%#Eval("West") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    
                                    <asp:TemplateField HeaderText="South">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSouth" runat="server" Width="150" Text='<%#Eval("South") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="No. of Trees">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="120" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <%--<asp:TemplateField HeaderText="Sub Type">
                                        <ItemTemplate>
                                            <asp:Label ID="lblSubType" runat="server" Width="120" Text='<%#Eval("Structure_Sub_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="No. of Structures">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <%--<asp:TemplateField HeaderText="No. of Trees">
                                        <ItemTemplate>
                                            <asp:Label ID="lblType" runat="server" Width="120" Text='<%#Eval("Structure_Type") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                   
                                    <asp:TemplateField HeaderText="No. of Structures">
                                        <ItemTemplate>
                                            <asp:Label ID="lblCount" runat="server" Width="120" Text='<%#Eval("Structure_Count") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>


                                    
                                </Columns>
                            </asp:GridView>


                        </div>
                    </div>
                   
                    <div class="row">
                        <div class="float-end">
                            <%--<button runat="server" class="btn btn-primary">Submit</button>
                                <button class="btn btn-danger">Clear</button>--%>

                            
                        </div>
                    </div>

                </div>


                <%--</ContentTemplate>

                    <Triggers>
                        <asp:PostBackTrigger ControlID="gvAGFinal" />

                        <asp:PostBackTrigger ControlID="btnSave" />

                        <asp:AsyncPostBackTrigger ControlID="ddlDistrict" EventName="SelectedIndexChanged" />
                        <asp:AsyncPostBackTrigger ControlID="ddlMandal" EventName="SelectedIndexChanged" />

                    </Triggers>
                </asp:UpdatePanel>--%>
            </div>
        </div>
    </section>

    
    <script src="/APRR/assets/DataTables/datatables.min.js"></script>
    <script type="text/javascript">
        $(document).ready(function () {

            // AG Jqeury Grid Start  //

            $('.tblJdatatable').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,
                'autoWidth': false,
                //'aoColumns':  ,
                //'aoColumnDefs': [
                //    { 'bSortable': false, "aTargets": [0, 17] }

                //]
                "columnDefs": [{ "orderable": false, "targets": [0, 1] }]
                //        // Or using columns option.
                //        //"columns": [null, null, null, { "orderable": false}]

            });

            // AG End //


            $('.tblNonAGJdatatable').dataTable({
                "oLanguage": {
                    "sEmptyTable": "No Records Found"
                },
                bPaginate: true,
                'autoWidth': false,
                //'aoColumns':  ,
                //'aoColumnDefs': [
                //    { 'bSortable': false, "aTargets": [0, 17] }

                //]
                "columnDefs": [{ "orderable": false, "targets": [0, 1] }]
                //        // Or using columns option.
                //        //"columns": [null, null, null, { "orderable": false}]

            });




        });





    </script>

    <style>
        .gvFooter {
            background-color: #2c587e !important;
            color: white;
        }

        .tabbed.round ul li.app1a,
        .tabbed.round ul li.app1a:before,
        .tabbed.round ul li.app1a:after {
            background: #ed9841 !important;
        }
    </style>
    <script type="text/javascript">
        $('app1b').removeClassName('active');
        $('app2').removeClassName('active');
        $('app3').removeClassName('active');
    </script>


</asp:Content>
