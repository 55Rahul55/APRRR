<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AwargenerationDocConsent.aspx.cs" Inherits="APRR.Views.AwargenerationDocConsent" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <script src="../assets/js/jquery.3.6.0.min.js" type="text/javascript"></script>
    <script type="text/javascript">

        $(document).ready(function () {

            //var PId = "CRR00024";
            /* var post_data = JSON.stringify({ "PId": PId });
             $.ajax({
                 type: "POST",
                 url: "FormVI.aspx/GetData",
                 dataType: "json",
                 data: post_data,
                 contentType: "application/json",
                 success: function (res) {
                     var Data = JSON.parse(res.d);
                     if (Data.length > 0) {
                         var tr = document.createElement('tr');
                         var Index = 1;
                         for (var i = 0; i < Data.length > 0; i++) {
                             var data = "<tr style='font-size:11px;'><td>" + Index + "</td><td>" + Data[i]["MandalName"] + "</td><td>" + Data[i]["VillageName"] + "</td><td>" + Data[i]["SurveyNo"] + "</td><td>" + Data[i]["SubDivision"] + "</td><td>" + Data[i]["TotalExtent"] + "</td><td>" + Data[i]["Extent Under Acquisition"] + "</td><td>" + Data[i]["ClasificationLand"] + "</td><td>" + Data[i]["Catagory OF Land"] + "</td><td>" + Data[i]["NameOfPattadhar"] + "</td><td>" + Data[i]["East"] + "</td><td>" + Data[i]["West"] + "</td><td>" + Data[i]["North"] + "</td><td>" + Data[i]["South"] + "</td><td>" + Data[i]["Detailes of Trees,Structures etc If Any"] + "</td></tr>";
                             Index++;
                             $("#tblFormVIDetails").append(data);
                         }
                         if (Data.length > 0) {
 
                         }
                         else {
                             Index = 1;
                             return false;
                         }
                     }
                 }
             });*/
        });
    </script>
    <script>
        function substitutePdfVariables() {

            function getParameterByName(name) {
                var match = RegExp('[?&]' + name + '=([^&]*)').exec(window.location.search);
                return match && decodeURIComponent(match[1].replace(/\+/g, ' '));
            }

            function substitute(name) {
                var value = getParameterByName(name);
                var elements = document.getElementsByClassName(name);

                for (var i = 0; elements && i < elements.length; i++) {
                    elements[i].textContent = value;
                }
            }

            ['frompage', 'topage', 'page', 'webpage', 'section', 'subsection', 'subsubsection']
                .forEach(function (param) {
                    substitute(param);
                });
        }
    </script>
    <%--<style>
        table, th, td {
            border: 1px solid black;
            border-collapse: collapse;
            text-align: center;
        }

        .table thead tr th {
            background: #074a86;
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
        }

        th {
            background-color: white;
            font-weight: normal;
        }
        /*First table*/


        #tblAGs thead tr th {
            background: #074a86;
            color: white;
            vertical-align: middle;
            text-align: center;
            line-height: 20px;
        }

        #tblAGs tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblAGs tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        .table {
            margin-bottom: 0px;
        }



        .Increase {
            width: 50px;
        }
        /*second table*/
        #tblshow thead tr th {
            background: #074a86;
            color: white;
            text-align: center;
            vertical-align: middle;
        }

        #tblshow tbody tr:nth-child(even) {
            background: #f1f1f1;
        }

        #tblshow tbody tr:nth-child(odd) {
            background: #f8f9f2;
        }

        .auto-style8 {
            width: 386px;
        }

        .auto-style9 {
            position: relative;
            width: 100%;
            -ms-flex: 0 0 100%;
            flex: 0 0 100%;
            max-width: 100%;
            left: 0px;
            top: 0px;
            padding-left: 15px;
            padding-right: 15px;
        }

        .auto-style10 {
            height: 2017px;
        }
    </style>--%>
    <%-- <style>
        table * {
            /*font-size:11px !important;*/
            padding: 1px;
        }

        table thead th, table th {
            font-size: 11px !important;
        }

        table thead th {
            background: #074a86 !important;
            color: white !important;
        }
    </style>--%>
    <style>
        .gvRow td:first-child {
            display: none;
        }

        .gvAltRow td:first-child {
            display: none;
        }

        .tblcls > tbody > tr:last-child {
            background-color: #074a86 !important;
            color: white;
            font-weight: bold;
        }

        /*#gvAgri1 td, #gvAgri1 th {
            font-size: 14px !important;
            margin-left: -15px;
        }

        #gvNonAgri td, #gvNonAgri th {
            font-size: 14px !important;
            margin-left: -15px;
        }*/

        .auto-style1 {
            position: relative;
            width: 100%;
            -ms-flex: 0 0 50%;
            flex: 0 0 50%;
            max-width: 50%;
            left: 0px;
            top: 0px;
            padding-left: 15px;
            padding-right: 15px;
        }
    </style>
    <style type="text/css" media="print">
        section {
            width: 100% !important;
        }

        .total-border {
            border: 2px none;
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

            .col-md-2 {
                width: 20%;
            }

            .col-md-8 {
                width: 80%;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">



        <div class="container-fluid total-border" style="background-color: White; font-family: Poppins !important; page-break-after: always !important; min-height: 1440px !important;">



            <img src="../assets/images/Governmenticon.png" style="display: block; width: 10%; margin-left: auto; margin-right: auto" />

            <br />

            <div>
                <h5 style="text-align: center; font-size: 20px;">
                    <b>PROCEEDINGS OF THE SUB COLLECTOR &SUB DIVISIONAL MAGISTRATE</b><br />

                    <b>PRESENT: 
                    <asp:Label ID="lblpresant" runat="server"></asp:Label></b>
                    <br />

                </h5>
            </div>
            <div style="margin-top: 50px; margin-bottom: 50px;">
                <p style="font-size: 20px; font-family: Poppins; font-weight: normal; margin-top: 40px;">
                    <span style="float: left;">Draft Award No :<b><asp:Label ID="lbldraftaward" runat="server">------------------</asp:Label></b></span>

                </p>
            </div>
            <br />
            <div style="margin-top: 40px; margin-bottom: 50px;">
                <p style="font-size: 20px; font-family: Poppins; font-weight: normal; margin-top: 40px;">
                    <span style="float: left;">Rc. :<b><asp:Label ID="lblrcno" runat="server">------------------</asp:Label></b></span>
                    <span style="float: right">Dt.<b><asp:Label ID="lblDate" runat="server">--------------</asp:Label></b></span>
                </p>
            </div>
            <br />
            <br />
            <table>
                <tr>
                    <td style="display: flex; vertical-align: top;">
                        <div>
                            <b style="font-size: 18px;"><u>Sub:-</u></b> &nbsp;&nbsp;&nbsp;
                        </div>
                    </td>
                    <td>
                        <div id="divsub" runat="server" style="font-size: 20px; margin-left: 10px; font-family: Poppins; font-weight: normal; text-align: justify"></div>
                    </td>

                </tr>
            </table>
            <br />
            <br />
            <table>
                <tr>
                    <td  style="display: flex; vertical-align: top;">
                        <div style="">
                            <b style="font-size: 18px;"><u>Read:- </u></b>&nbsp;&nbsp;&nbsp;
                        </div>
                    </td>
                    <td>
                        <div id="divread" runat="server" style="font-size: 20px; margin-left: 10px; font-family: Poppins; font-weight: normal; text-align: justify"></div>
                    </td>

                </tr>
            </table>
            <br />
            <br />
            <div>
                <h5 style="text-align: center; font-size: 20px;">***
                </h5>
            </div>
            <br />
            <br />
            <table>
                <tr>
                    <td style="display: flex; vertical-align: top;">
                        <div>
                            <b style="font-size: 18px;"><u>ORDER:- </u></b>&nbsp;&nbsp;&nbsp;
                        </div>
                    </td>
                    <td>
                        <div id="divorder" runat="server" style="font-size: 20px; margin-left: 10px; font-family: Poppins; font-weight: normal; text-align: justify; page-break-after: always; overflow: hidden;"></div>
                    </td>

                </tr>
            </table>
            <br />
            <br />

            <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                <FooterStyle CssClass="gvfooter" />
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>
                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 16px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">
                                    <th style="background-color: #074a86 !important; color: white; font-weight:bold;  padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight:bold;  padding: 5px; width: 5%;" rowspan="2">Gazette No. & Date</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight:bold; text-align: center; padding: 5px; width: 40%;" colspan="4">Publication Dates</th>
                                </tr>
                                <tr style="width: 100%; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 16px; font-family: Poppins;">
                                    <th style="background-color: #074a86 !important; font-weight:bold; color: white;">Affixed in the Notice Board of the Village Secretariat/ Ward Secretariat</th>
                                    <th style="background-color: #074a86 !important; font-weight:bold; color: white;">Gram Panchayat Office</th>
                                    <th style="background-color: #074a86 !important; font-weight:bold; color: white;">Tahsildar Office/ Muncipal Commissioner</th>
                                    <th style="background-color: #074a86 !important; font-weight:bold; color: white;">By Beat of Tom-Tom in the Village</th>
                                </tr>
                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <td style="width: 3%; text-align:center; font-size: 16px; font-family: Poppins;">
                               <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                            </td>
                            
                            <td style="width: 5%; text-align:center; font-size: 16px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("Gazette_No_Date")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:center; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("Publication_Date_Village_Ward_Secretariat")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:center; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Text='<%#Eval("Publication_Date_Gram_Panchayat_Office")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:center; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("Publication_Date_Tahsildar_Municipal_Office")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:center; font-family: Poppins;">
                                <asp:Label ID="Label1" runat="server" Text='<%#Eval("Publication_Date_Tom_Tom")%>'></asp:Label>
                            </td>


                        </ItemTemplate>


                        <ItemStyle HorizontalAlign="Left"></ItemStyle>

                    </asp:TemplateField>

                </Columns>

                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
            </asp:GridView>
            <br />
            <br />
            <div id="divproposedamt" runat="server" style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; page-break-after: always; overflow: hidden;"></div>
            <br />
            <div>
                <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; page-break-after: always; overflow: hidden;">
                    Keeping in view of the above, the basic value of the proposed land and the rate requested by the farmers and negotiated value agreed by the farmers are as hereunder:
                </p>
            </div>
            <br />
            <asp:GridView ID="grdDLNC" runat="server" class="table table-bordered"
                AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                AlternatingRowStyle-CssClass="gvAltRow">

                <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                <FooterStyle CssClass="gvfooter" />
                <Columns>
                    <asp:TemplateField>
                        <HeaderTemplate>

                            <thead>

                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 16px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">Survey  No.</th>

                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">Basic value of the Proposed land</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">Market value taken into consideration</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">With multiplication Factor 1 or 1.25 or 1.5 Compensation per Acre</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">Solatium 100%</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">Total Amount has to be Arrived</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 20%;">Rate Requested by the Farmers</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 60%;">Rate Proposed by the Committee and Agreed by the Rate as Package Deal</th>
                                    <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 40%;">Excess</th>

                                </tr>


                            </thead>
                        </HeaderTemplate>
                        <ItemTemplate>

                            <td style="width: 3%; text-align:center; font-size: 16px; font-family: Poppins;">
                               <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                            </td>
                            <td style="width: 5%; text-align:center; font-size: 16px; font-family: Poppins;">
                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("SurveyNo")%>'></asp:Label>
                            </td>

                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("BasicValue")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="lblWest" runat="server" Text='<%#Eval("Marketvalue")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("WithMultiplication")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="Label1" runat="server" Text='<%#Eval("Solatium")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="Label2" runat="server" Text='<%#Eval("TotalAmount")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="Label5" runat="server" Text='<%#Eval("Rate_Requested_Farmer")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="Label3" runat="server" Text='<%#Eval("Rate_Proposed_Committee")%>'></asp:Label>
                            </td>
                            <td style="font-size: 16px; text-align:right; font-family: Poppins;">
                                <asp:Label ID="Label4" runat="server" Text='<%#Eval("Excess")%>'></asp:Label>
                            </td>

                        </ItemTemplate>


                        <ItemStyle HorizontalAlign="Left"></ItemStyle>

                    </asp:TemplateField>

                </Columns>

                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
            </asp:GridView>
            <br />
            <div>
                <h5 style="text-align: left; font-size: 20px; margin-top: 20px;">
                    <u><b>Apportionment:-</b></u>


                </h5>
            </div>
            <br />
            <div id="divApportionment" runat="server" style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; page-break-after: always; overflow: hidden;"></div>
            <br />
            <div>
                <h5 style="text-align: left; font-size: 20px; margin-top: 20px;">
                    <u><b>Attraction of provision of Land Ceiling Act:-</b></u>


                </h5>
            </div>

            <section>
                <p style="font-size: 20px; font-family: Poppins;">
                    The Subject land of Pattadar covered under Acquisition do not attract by the provisions of AP. Land Reforms (COAH) Act, 1975.
                </p>
            </section>
            <div>
                <h5 style="text-align: left; font-size: 20px; margin-top: 20px;">
                    <u><b>Deduction of Income Tax:</b></u>


                </h5>
            </div>

            <section>
                <p style="font-size: 20px; font-family: Poppins;text-align: justify;">
                    As per section 96 of the Right to Fair Compensation and Transparency in Land Acquisition, Rehabilitation and Resettlement Act. 2013, no income Tax or Stamp Duty shall be levied on any Award or agreement made under the said Act. The Ministry of Finance Department of Revenue Central Board of Direct Taxes of Government of India, New Delhi have also clarified in their Circular No. 36/2016, Dt: 25.10.2016 that compensation received in respect of award or agreement has been exempted from levy of income-tax vide section 96 of the RFCTLARR Act shall also not be taxable, under the provisions of Income Tax Act. 1961 even if there is no specific provision of exemption for such compensation in the Income-tax Act, 1961. Hence, it is decided not to deduct TDS amount from the awardees.
                </p>
            </section>

            <section>
                <p style="font-size: 20px; font-family: Poppins;text-align: justify;">
                    The Government has specified that there is no need for Registration of the land acquired, under the said process.
                </p>
            </section>


            <p style="font-size: 20px; float: right; margin-right: 8%; font-family: Poppins;">
                <span>Sub Collector & Sub Divisional   Megistrate,
                             
                    
                            
                  
                </span>
                <br />
                <asp:Label ID="lblDistName" runat="server"></asp:Label>
            </p>

            <div class="clear"></div>
             <br /> <br /> <br />
             <br />
            <p style="font-size: 20px; font-family: Poppins;">
                <span>To,<br />
                    Copy to the Landholder:<br />
                    <asp:Label ID="lblName" runat="server"></asp:Label>
                    <%--<asp:Label ID="lblFname" runat="server"></asp:Label>
                                    <asp:Label ID="lblVillage" runat="server"></asp:Label>

                                    <asp:Label ID="lblMandal" runat="server"></asp:Label>--%><br />
                    Copy to the Tahsildar
                                    <asp:Label ID="lblTMandal" runat="server"></asp:Label>
                </span>
            </p>
            <%--<asp:GridView ID="grdPub" ShowHeaderWhenEmpty="true" ShowHeader="true" runat="server" EmptyDataText="No Records Found" Width="100%"
                                        AutoGenerateColumns="false" EmptyDataRowStyle-Font-Size="12px" Font-Bold="false" HeaderStyle-CssClass="rpo" EmptyDataRowStyle-Font-Bold="false" EmptyDataRowStyle-HorizontalAlign="Center" class="table table-bordered"
                                        HorizontalAlign="Center">
                                  
                                        <Columns>
                                            <asp:TemplateField HeaderText="S.No" HeaderStyle-Width="70px" HeaderStyle-HorizontalAlign="Center"
                                                ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblRowNumber" Text='<%# Container.DataItemIndex + 1 %>' runat="server" />
                                                </ItemTemplate>
                                             
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Gazette No. & Date" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAO_UserID" runat="server" Text='<%# Eval("Gazette_No_Date") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Affixed in the Notice Board of the Village Secretariat/ Ward Secretariat">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblID" runat="server" Text='<%# Eval("Publication_Date_Village_Ward_Secretariat") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Affixed in the Notice board of the Grampanchayat Office" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblprojectID" runat="server" Text='<%# Eval("Publication_Date_Gram_Panchayat_Office") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="Tahsildar Office/ Muncipal Commissioner Office" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblProjectName" runat="server" Text='<%# Eval("Publication_Date_Tahsildar_Municipal_Office") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="News Papers" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lblLAOname" runat="server" Text='<%# Eval("Name_of_the_NewsPaper_1") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField HeaderText="By Beat of Tom-Tom in the Village" ItemStyle-HorizontalAlign="Center">
                                                <ItemTemplate>
                                                    <asp:Label ID="lbldesignation" runat="server" Text='<%# Eval("Publication_Date_Tom_Tom") %>' />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>--%>
        </div>


    </form>
</body>
</html>
