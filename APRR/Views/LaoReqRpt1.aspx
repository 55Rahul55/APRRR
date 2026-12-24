<%@ Page Title="" Language="C#" MasterPageFile="~/Views/APRRMaster.Master" AutoEventWireup="true" CodeBehind="LaoReqRpt1.aspx.cs" Inherits="APRR.Views.LaoReqRpt1" %>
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
        tbody tr:nth-child(even) {
            background: #f1f1f1 !important;
        }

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
    </style>
    <style type="text/css">
        /*.gvHeader table thead th:first-child {
            display: none;
        }

         .gvHeader table thead th:first-child {
            display: none;
        }*/

        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <section class="contact-box">
    <asp:UpdatePanel ID="up1" runat="server" class="container">
        <ContentTemplate>
            <asp:Panel ID="pnlgrid" runat="server">
                
                    <div class="container-fluid">
                        <br />
                        <%--             <div class="row" style="margin: 0px;" >
                 <asp:GridView ID="grdstatus" runat="server" CssClass="table table-bordered table-hover" AutoGenerateColumns="false" OnRowCommand="grdstatus_RowCommand"  >
                     <HeaderStyle />
                     <Columns>
                         <asp:TemplateField HeaderText="Total Requests" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnktotal" runat="server" CommandName="Total" Text='<%# Eval("Total_Requests") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                              <asp:TemplateField HeaderText="Not Viewed" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkNotViewed" runat="server" CommandName="NotViewed" Text='<%# Eval("Not_Viewed") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                          <asp:TemplateField HeaderText="Opened" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkopened" runat="server" CommandName="Opened" Text='<%# Eval("Opened") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                            <asp:TemplateField HeaderText="Forwarded to JC" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkForwardedTOJC" runat="server" CommandName="ForwardedtoJC" Text='<%# Eval("Forwarded_TO_JC") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                    
                           <asp:TemplateField HeaderText="Returned from JC" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                             <ItemTemplate>
                                 <asp:LinkButton ID="lnkretfromJC" runat="server" CommandName="ReturnedfromJC" Text='<%# Eval("Returned_from_JC") %>'></asp:LinkButton>
                             </ItemTemplate>
                         </asp:TemplateField>
                        </Columns>
                 </asp:GridView>
             </div>--%>
                        <br />
                        <div class="row" style="margin: 0px; display: none">

                            <div class="d-flex justify-content-between align-items-center">
                                <asp:LinkButton ID="LinkButton1" runat="server" OnClick="lnktotal_Click" Width="205px">
                                    <div class="card text-white bg-primary mb-3 text-center p-2">
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-user"></i>Total Requests
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lbltotal" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <%--        <asp:LinkButton ID="lnknotviewed" runat="server"  OnClick="lnknotviewed_Click"  Width="200px"> 
                <div class="card text-white bg-warning mb-3 text-center p-2">
                    <div class="card-header fw-bold">
                        <i class="fa fa-eye-slash"></i> Not Viewed
                    </div>
                    <div class="card-body nopad">
                        <div class="card-title">
                            <asp:Label ID="lblnotviewed" runat="server"></asp:Label>
                        </div>
                   </div>
                </div>
                    </asp:LinkButton>--%>
                                <asp:LinkButton ID="LinkButton2" runat="server" OnClick="lnkopened_Click" Width="200px">
                                    <div class="card text-white bg-info mb-3 text-center p-2">
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-eye"></i>Opened
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblopened" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>

                                <asp:LinkButton ID="lnkapproved" runat="server" OnClick="lnkapproved_Click" Width="200px">
                                    <div class="card text-white bg-success mb-3 text-center p-2">
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-check-circle"></i>Forwarded to JC
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="lblapproved" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButton3" runat="server" OnClick="lnkapproved_Click" Width="200px">
                                    <div class="card text-white bg-success mb-3 text-center p-2">
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-check-circle"></i>Forwarded to Spl.Collector
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="Label1" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                                <asp:LinkButton ID="LinkButton4" runat="server" OnClick="lnkapproved_Click" Width="200px">
                                    <div class="card text-white bg-success mb-3 text-center p-2">
                                        <div class="card-header fw-bold">
                                            <i class="fa fa-check-circle"></i>Forwarded to DRO
                                        </div>
                                        <div class="card-body nopad">
                                            <div class="card-title">
                                                <asp:Label ID="Label2" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                    </div>
                                </asp:LinkButton>
                            </div>
                        </div>
                    </div>
                    <div class="container-fluid">
                        <div class="row" style="margin: 0px;">
                            <asp:HiddenField ID="hfuserid" runat="server" />
                            <asp:HiddenField ID="hfname" runat="server" />
                            <asp:HiddenField ID="hfdesignation" runat="server" />
                            <asp:HiddenField ID="hfrole" runat="server" />
                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                <asp:GridView ID="grdReqReport" ShowHeaderWhenEmpty="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" OnPreRender="grdReqReport_PreRender"   Font-Bold="True" OnRowCommand="grdReqReport_RowCommand">
                                   
                                 <%--   --%>
                                    <Columns>

                                        <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="100px" HeaderStyle-HorizontalAlign="Center" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Project Name" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Project_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Name of  the Agency / Department" HeaderStyle-Width="250px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblAgentName" runat="server" Text='<%# Eval("Agent_Dept_Name") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Department" HeaderStyle-Width="200px">
                                            <ItemTemplate>
                                                <asp:Label ID="lblDepartmentName" runat="server" Text='<%# Eval("DepartmentName") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Estimated Cost Of Project" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Right">
                                            <ItemTemplate>
                                                <asp:Label ID="lblEstimated" runat="server" Text='<%# Eval("EstimatedCostOfProject") %>' />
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

                                        <asp:TemplateField HeaderText="Recived Date" HeaderStyle-Width="220px" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <%-- <asp:HyperLink ID="hyperdownload" runat="server" style="font-size:15px;" NavigateUrl='<%# Eval("EstimatedCostOfProject") %>' Text="Download">Download</asp:HyperLink>--%>
                                                <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <%--                             <asp:TemplateField HeaderText="Status">
                                  <ItemTemplate>
                                        <asp:Label ID="lblisavails" runat="server" Text='<%# Eval("Status_Name") %>' />  
                                   </ItemTemplate>
                             </asp:TemplateField>--%>

                                        <asp:TemplateField HeaderText="Action" ItemStyle-HorizontalAlign="Center">
                                            <ItemTemplate>
                                                <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("RegistrationID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <%--   <asp:TemplateField HeaderText="Requisition Report" ItemStyle-HorizontalAlign="Center">
                                <ItemTemplate>
                                    <asp:HiddenField ID="hdnregid" runat="server" Value='<%# Eval("RegistrationID") %>' />
                                   
                                    <asp:HyperLink ID="hlDocumentView" Target="_blank" CssClass="btn btn-primary" runat="server">View / Download</asp:HyperLink>
                                </ItemTemplate>
                            </asp:TemplateField>--%>
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                         <br />
                    <br />
                    <br />
                    </div>
                    <%--<div class="container-fluid">
                           <br />
                    <br />
                    <br />
                        <div class="row" style="margin: 0px;">
                            <div style="width: 100%; background: #fff; box-shadow: 0px 9px 19px #a39f9f; border-top: 5px solid #384b8f; padding: 10px">
                                <asp:GridView ID="GridLAO" runat="server" Width="100%"
                                    AutoGenerateColumns="false" class="table table-bordered table-hover tbldatatable"
                                    HorizontalAlign="Center" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                                    AlternatingRowStyle-CssClass="gvAltRow" OnPreRender="GridLAO_PreRender">
                                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                    <Columns>
                                        <asp:TemplateField>
                                            <HeaderTemplate>
                                                <thead>
                                                    <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">S.No</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Project Name</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Name of Agency / Department</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Department</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Estimated Cost of Project</th>

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" colspan="2">Total Land Area Required</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Received Date</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px" rowspan="2">Status</th>

                                                    </tr>
                                                    <tr style="vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 20px; font-family: Poppins;">
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">Agriculture Land</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">Non-Agriculture Land</th>

                                                    </tr>
                                                </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <tbody>
                                                <td style="text-align: center; font-size: 20px; font-family: Poppins;">
                                                    <%# Container.DataItemIndex+1 %>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblMandalName" runat="server" Width="80px" Text='<%#Eval("Project_Name")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblVillageName" runat="server" Width="70px" Text='<%#Eval("Agent_Dept_Name")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblSurveryNo" runat="server" Width="50px" Text='<%#Eval("DepartmentName")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblSubDivision" runat="server" Width="50px" Text='<%#Eval("EstimatedCostOfProject")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("Area_Agri_Land")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("Area_NonAgri_Land")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:Label ID="lblDate" runat="server" Text='<%# Eval("Date") %>' />
                                                </td>
                                                <td style="width: 10%; font-size: 10px; font-family: Poppins;">
                                                    <asp:LinkButton ID="lnkupdate" runat="server" CommandArgument='<%# Eval("RegistrationID") %>' CommandName="Submitview" CssClass="btn btn-primary" Text="View"></asp:LinkButton>
                                                </td>
                                                </tbody>
                                                <tfoot></tfoot>

                                            </ItemTemplate>
                                        </asp:TemplateField>
                                    </Columns>

                                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                                </asp:GridView>
                            </div>
                        </div>

                        <br />
                    <br />
                    <br />
                    </div>--%>
                
            </asp:Panel>
            <div>
                <asp:Panel ID="pnlform" runat="server" Visible="false">
                    <div class="container-fluid">
                        <div class="registrationform">
                            <div class="row">
                                <div class="col-md-12">
                                    <div class="forms1" style="border: 2px solid #2c587e; border-radius: 5px;">
                                        <%--<h1>Requiring Body Registration Details</h1>--%>
                                        <h6 class="text-center formmainheading" style="margin: 0px;">Project Details</h6>

                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Name of the Project:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lblprojectName" runat="server"></asp:Label>
                                            </div>
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Name of the Agency/Department:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lblAgentname" runat="server" MaxLength="75"></asp:Label>
                                            </div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Name of the Department:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lbldepttype" runat="server">
                                                </asp:Label>
                                            </div>
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Department Category:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lbldeptcatg" runat="server">
                                                </asp:Label>
                                            </div>
                                        </div>
                                        <div class="row nomar">
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Estimated Cost Of Project:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lblcost" runat="server"></asp:Label>
                                            </div>
                                            <div class="col-md-3 f1bg">
                                                <label class="formlabel">Recived Date:</label>
                                            </div>
                                            <div class="col-md-3 f2bg">
                                                <asp:Label ID="lbldate" runat="server"></asp:Label>
                                            </div>
                                        </div>
                                        <br />
                                        <br />
                                        <div class="row">
                                            <div class="col-md-4"></div>
                                            <div class="col-md-3">
                                                <h6>Combined Sketch</h6>
                                            </div>
                                            <div class="col-md-3">
                                                <h6>DPR</h6>
                                            </div>

                                        </div>
                                        <div class="row" style="margin-bottom: 10px;">
                                            <div class="col-md-4">
                                                <h6 style="text-align: right;">Agriculture 1(A)</h6>
                                            </div>
                                            <div class="col-md-3">
                                                <asp:HyperLink ID="hlagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                            </div>
                                            <div class="col-md-3">
                                                <asp:HyperLink ID="hlagridpr" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-md-4">
                                                <h6 style="text-align: right;">Non Agriculture 1(B)</h6>
                                            </div>
                                            <div class="col-md-3">
                                                <asp:HyperLink ID="hlnonagricombined" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                            </div>
                                            <div class="col-md-3">
                                                <asp:HyperLink ID="hlnonagridpr" Target="_blank" runat="server" CssClass="btn btn-primary hl" Visible="false">View / Download</asp:HyperLink>
                                            </div>
                                        </div>
                                        <%--<h6 class="text-left formmainheading" style="margin: 0px;">Project Address & Contact Details</h6>--%>
                                        <br />
                                        <br />
                                        <div class="row" style="margin: 0px;">

                                            <div class="col-xs-12 col-sm-6">
                                            </div>

                                            <div class="col-xs-12 col-sm-6">
                                            </div>

                                            <div class="col-xs-12 ">
                                                <h6 class="text-center" style="margin: 20px 0px; background: #e1e1e1;">Requisition Report : &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                        <asp:HyperLink ID="hlDocumentView" Target="_blank" runat="server" CssClass="btn btn-primary hl">View / Download</asp:HyperLink>
                                                </h6>
                                                <%-- <label class="formlabel">View/Download  :</label>
                                            <input id="btnview" type="button" value="Click Here" onclick="openModal();" />--%>
                                                <%-- <asp:LinkButton ID="lnkview" runat="server" Text="Click Here"></asp:LinkButton>--%>
                                            </div>



                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-5">

                                    <%--   <div class="forms1" style="border: 2px solid #2c587e; border-radius: 3px;padding: 10px;height:100%">
                                        <asp:LinkButton ID="lnkaddnotes" runat="server" CssClass="btn-bdr btn text-primary fw-bold m-r10" OnClick="lnkaddnotes_Click">Add Notes <i class="fa fa-plus-circle"></i></asp:LinkButton>
                                    --%>
                                    <%--                                        <asp:LinkButton ID="lnkviewpdf" runat="server"  CssClass="btn-bdr btn text-success fw-bold" OnClick="lnkviewpdf_Click">View Notes <i class="fa fa-book"></i></asp:LinkButton>--%>
                                    <%--<h1>Requiring Body Registration Details</h1>--%>
                                    <%--  <a href="#" class="btn-bdr btn text-primary fw-bold m-r10">Add Notes <i class="fa fa-plus-circle"></i></a>
                                        <a href="#" class="btn-bdr btn text-success fw-bold">View Notes <i class="fa fa-book"></i></a>--%>


                                    <%--<div class="col-xs-12 col-sm-12 outerCon" style="margin-top: 5px;height:444px">

                                            <%--<label class="formlabel">Remarks <span style="color: red">*</span> :</label>
                                            <asp:TextBox ID="txtremarks" runat="server"  CssClass="form-control" 
                                                 AutoComplete="off" TextMode="MultiLine" MaxLength="550" ReadOnly="true" ></asp:TextBox>
                                         
                                                <iframe id="ipdf" runat="server"  scrolling="no"   width="100%" height="100%" class="" style="overflow:hidden"  seamless="seamless"></iframe>
                                         
                                              

                                        </div>--%>

                                    <div class="row">


                                        <%--<div class="col-md-10">
                                               <div class="float-end" style="margin-bottom: 10px;width: 34%;">
                                                <label class="formlabel" style="float: left !important; line-height: 33px; margin-right: 10px;">Forward to <span style="color: red">*</span> : </label>
                                               <asp:DropDownList ID="ddlforwardto" runat="server" CssClass="form-control">
                                                   <asp:ListItem Value="00">Select</asp:ListItem>
                                                   <asp:ListItem Value="1">JC</asp:ListItem>
                                                   <asp:ListItem Value="2">Spl.Collector</asp:ListItem>
                                                       <asp:ListItem Value="3">DRO</asp:ListItem>
                                               </asp:DropDownList>
                                                   </div>
                                           </div>--%>
                                        <asp:HiddenField ID="hdnstatus" runat="server" />
                                        <div class="col-md-12">
                                            <div class="float-end" style="margin-bottom: 10px;">
                                                <input id="btnforward" type="button" class="btn btn-success" value="Sign & Forward to JC" style="display: none" />


                                            </div>

                                        </div>
                                        <br />
                                        <%-- <asp:Button ID="btnaccept" runat="server" CssClass="btn btn-success" Text="Forward to JD"
                                                OnClick="btnaccept_Click" Style="display: none"></asp:Button>--%>
                                        <asp:HiddenField ID="hdnregid" runat="server" />
                                        <asp:HiddenField ID="hdnfilepath" runat="server" />
                                    </div>
                                </div>
                            </div>
                            <%-- </div>--%>
                        </div>
                        <br />
                        <div class="row text-center">
                            <div class="col-md-4"></div>
                            <div class="col-md-4">
                                <asp:LinkButton ID="lnkback" runat="server" CssClass="btn btn-danger" Text="Back"
                                    OnClick="lnkback_Click"></asp:LinkButton>
                            </div>

                            <div class="col-md-4"></div>
                        </div>
                    </div>


                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="grdReqReport" />
           
            <%--  <asp:PostBackTrigger ControlID="grdstatus" />--%>

            <%--<asp:PostBackTrigger ControlID="lnknotviewed" />--%>

            <%--            <asp:PostBackTrigger ControlID="btnaccept" />--%>
            <%-- <asp:PostBackTrigger ControlID="lnkaddnotes" />--%>
            <asp:PostBackTrigger ControlID="lnkback" />
            <%--  <asp:PostBackTrigger ControlID="lnkviewpdf" />--%>
        </Triggers>
    </asp:UpdatePanel>
    </section>
    <script src="/APRR/assets/bootstrap/jquery.min.js"></script>
    <%--    <script>
        $(document).ready(function () {

            $("#ContentPlaceHolder1_ipdf").contents().find(".icon").hide();

        });
        var object = { status: false, ele: null };
            $(function () {
                $("#btnforward").click(function ()
                {
                    if (document.getElementById('<%= txtremarks.ClientID %>').value == "")
                    {
            Message('Error', 'Please Enter Remarks', 'error');
            document.getElementById('<%= txtremarks.ClientID %>').focus();
            return false;
            }
              
               Swal.fire({
                   title: 'Are you sure?',
                   text: 'Do you want Forward to JC',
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

            });

        function hidebutton(status) {
            if (status == "show") {
                $("#btnforward").css("display", "block");
               
            }
            else {
               
                $("#btnforward").css("display", "none");
            }
        }
    </script>--%>
</asp:Content>
