<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="NewDoc.aspx.cs" Inherits="APRR.Views.NewDoc" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>

    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <meta charset="utf-8" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <style type="text/css">
        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }
       
    </style>
    
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }

        .total-border {
            border: 2px solid black;
            height: auto !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
            padding: 20px !important;
        }

        @media print {
            .row {
                display: flex;
                justify-content: center;
                width: 100%;
                align-items: center;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="container-fluid">
                <div id="divPrints" style="width: 100% !important; display: flex !important; float: none !important;">
                    <div class="container" runat="server">

                        <div style="width: 80%; display: block; margin: 0 auto;">
                            <div style="width: 10%; float: left; margin-top: 25px">
                            </div>
                            <div style="width: 80%; float: left;">
                                <div class="mb-2">
                                    <h5 style="text-align: center; font-size: 20px; font-family: Poppins;">FORM-F

                                       <br />
                                        Notification by the District Collector
                                          <br />
                                        <span style="text-align: center; font-size: 18px; font-family: Poppins;">(See rule 7 (c))
                                        </span>

                                    </h5>
                                </div>
                            </div>
                        </div>
                        <br />
                        <br />
                        <br />
                        <br />
                        <section>
                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal">
                                Where a notification was issued vide letter No<asp:Label ID="lblLetterNo" runat="server"></asp:Label>
                                dated
                        <asp:Label ID="lblDate1" runat="server"></asp:Label>
                                and published in the
                        <asp:Label ID="lblPublished" runat="server"></asp:Label>
                                for acquisition of the land for the project for the public purpose.

                            </p>
                            <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal">
                                In response to the said notification, the following affected Persons (land owners and others) have come forward to settle their claims through negotiation. The details of the willing affected persons are as follows.

                            </p>
                        </section>
                        <b style="text-align: left; font-size: 17px;">(i) Land Owners
                        </b>
                         <br />
                        <br />
                        <div id="divAG1" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 20% !important;">
                            <asp:GridView ID="gvLand" runat="server" Width="100%" class="table table-bordered"
                                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                                AlternatingRowStyle-CssClass="gvAltRow">
                                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <thead>
                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 17px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Name and address of the Land Owner</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Survey No.</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Extent</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Remarks</th>

                                                </tr>

                                            </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>

                                            <td style="width: 10%; text-align: center; font-size: 20px; font-family: Poppins;">
                                                <%# Container.DataItemIndex+1 %>
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("Name")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("Survey")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("Extent")%>'></asp:Label>
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("Remarks")%>'></asp:Label>
                                            </td>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>

                                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                            </asp:GridView>

                        </div>
                        <b style="text-align: left; font-size: 17px;">(ii) Other than the land Owners
                        </b>
                        <br />
                         <br />
                        <div id="div1" runat="server" class="container" style="padding: 0px; margin-left: 0px; height: 30% !important;">
                            <asp:GridView ID="gvOtherLand" runat="server" Width="100%" class="table table-bordered"
                                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                                AlternatingRowStyle-CssClass="gvAltRow">

                                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <thead>
                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 17px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Name and Address of the Person interested</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Survey No.</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Extent</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px">Nature of interest</th>
                                                </tr>
                                            </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>

                                            <td style="width: 10%; text-align: center; font-size: 20px; font-family: Poppins;">
                                                <%# Container.DataItemIndex+1 %>
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Width="90px" Text='<%#Eval("Name")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("Survey")%>'></asp:Label>
                                            </td>
                                            <td style="width: 15%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("Extent")%>'></asp:Label>
                                            </td>
                                            <td style="width: 20%; font-size: 17px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Width="150px" Text='<%#Eval("Nature")%>'></asp:Label>
                                            </td>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>

                                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                            </asp:GridView>

                        </div>
                        <p style="text-align: justify; font-size: 18px; font-family: Poppins; font-weight: normal">
                            It is hereby notified for calling claims and objections in any, to be filed before the District Collector/Collector within the seven days of publication of this notification.
                        </p>
                        <section>
                            <p style="text-align: right; font-weight: bold; font-size: 17px; padding-right: 40px; font-family: Poppins;">
                                Signature of District Collector/collector
                            <br />
                                Date:<asp:Label ID="lblSignDate" runat="server"></asp:Label>
                            </p>
                        </section>
                    </div>
                </div>
            </div>
        </div>

    </form>
</body>
</html>
