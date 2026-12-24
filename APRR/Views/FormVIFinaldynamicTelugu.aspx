<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FormVIFinaldynamicTelugu.aspx.cs" Inherits="APRR.Views.FormVIFinaldynamicTelugu" %>

<!DOCTYPE html>


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <%--, shrink-to-fit=no--%>
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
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

        tbody > tr:last-child {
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
        <%-- new code starts --%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container-fluid total-border" style="min-height: 1440px !important;">
                <div id="divPrints" style="width: 100% !important; display: flex !important; float: none !important;">
                    <div class="container" runat="server">
                        <div style="position: relative; display: none;">
                            <div>
                                <img src="../assets/assets/images/logo-l.png" />
                            </div>
                            <div style="position: absolute; right: 0px; top: -10px;">
                            </div>
                            <div class="mb-2">
                                <h5 style="text-align: center; font-size: 30px;">Form No-VI (A) 
                                    <br />
                                    [Under Section 11 (1) of the Act,
                                                 <br />

                                    30 of 2013 read with Sub Rule (1) of Rule 19]
                                   <%-- </p>--%>


                                    <br />

                                    <%--<h5 style="text-align: center; font-size: 25px;">--%>
                                    <u>PRELIMINARY NOTIFICATION</u>
                                </h5>

                            </div>
                        </div>
                        <div style="width: 80%; display: block; margin: 0 auto;">
                            <div style="width: 10%; float: left;">
                                <img src="../assets/assets/images/logo-l.png" style="width: 100%;" />
                            </div>
                            <div style="width: 80%; float: left;">
                                <div class="mb-2">

                                    <div style="text-align: center; font-size: 25px;">
                                        <center>
                                        <table style="justify-content:center">
                                            <tr>
                                                <td style="text-align:center">
                                                    ఆంధ్ర ప్రదేశ్ ప్రభుత్వం,
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="text-align:center">
                                                   <asp:Label ID="lblprojectname" runat="server" ></asp:Label>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td style="text-align:center">
                                                    జిల్లా కలెక్టర్ మరియు మేజిస్ట్రేట్,
                                                </td>
                                            </tr>
            
                                            <tr style="background-color: white !important; color: black; font-weight: normal;">
                                                <td style="background-color: white !important; color: black; font-weight: normal; text-align:center;">
                                                    <asp:Label ID="lbldistrict" style="background-color: white !important; color: black; font-weight: normal;" runat="server"></asp:Label> DISTRICT
                                                </td>
                                            </tr>
                                        </table>
                                        </center>
                                    </div>

                                    <%--<h5 style="text-align: center; font-size: 20px;"><span style="margin-bottom:20px;"> ఆంధ్ర ప్రదేశ్ ప్రభుత్వం,</span><br />
                                        <asp:Label ID="lblprojectname" runat="server" ></asp:Label>
                                        <br />
                                         <span style=" margin-top:20px; margin-bottom:20px;">జిల్లా కలెక్టర్ మరియు మేజిస్ట్రేట్,</span><br />
                                        <asp:Label ID="lbldistrict" runat="server"></asp:Label>
                                        DISTRICT
                                    </h5>--%>

                                </div>
                            </div>
                            <div style="width: 10%; float: left;">
                                <asp:Image ID="imgqr" runat="server" Height="100px" Width="100px" />
                            </div>
                        </div>
                        <br />
                        <br />
                    </div>
                    <div style="margin-top: 100px; margin-bottom: 50px;">
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; margin-top: 40px;">
                            <span style="float: left;">ఆర్.సి.నెం :<b><asp:Label ID="lblpnid" runat="server">------------------</asp:Label></b></span>
                            <span style="float: right">తేది.<b><asp:Label ID="lblDate" runat="server">--------------</asp:Label></b></span>
                        </p>
                    </div>
                    <br />
                    <br />
                    <div>
                        <h5 style="text-align: center; font-size: 20px; margin-top: 20px;">
                            <b>ఫారం – 6(ఎ)</b>
                            <br />
                            <i>[చట్టంనెం. ౩౦/2013 లోనిసెక్షన్ 11(1) మరియు రూలు 19 (1) క్రింద]</i>
                            <br />
                            <b><u>ప్రాధమిక ప్రకటన</u></b>
                        </h5>
                    </div>
                    <div>
                        <br />
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal">
                                ఈక్రిందిషెడ్యూలులో నిర్దిష్టపరిచిన
                                <asp:Label ID="lblMandName" Font-Bold="true" runat="server"></asp:Label>
                                మండలము 
                                <asp:Label ID="lblVillName" Font-Bold="true" runat="server"></asp:Label>
                                గ్రామములో ఉన్నభూములను 
                                ప్రజాహిత కార్యక్రమములనిమిత్తము, 
                                అనగా <%--బుడమేరు ఆధునికీకరణ పనులకు--%>
                                <asp:Label ID="lblpurpose" runat="server"></asp:Label>
                                గాను అవసరమైనట్లుగా 
                                <asp:Label ID="lblAcquire" Font-Bold="true" runat="server"></asp:Label>
                                జిల్లా, కలెక్టరు గారు చట్టములోని విభాగము 3(ఇ) ప్రొవిజన్ మరియు ఆంధ్రప్రదేశ్ భూసేకరణ పునరావాస మరియు పునర్నిర్మాణము రూల్స్ 2014 లోని నిబంధన 2 (1) (బి) క్రింద అనుగుణమైన ప్రభుత్వముగా 
                                అధీకృతులైన కలెక్టరువారు భావించి నందున భూసేకరణ పునరావాస మరియు పునర్నిర్మాణములోన్యాయమైన పరిహారం మరియు పారదర్సకత 
                                హక్కు చట్టం 2013 లోని విభాగం 11(1) లో ఉన్ననిబంధనల మేరకు ఈ విషయము గురించి అందుకు సంబందించిన వారందరికీ ఎరుక నిమిత్తం 
                                ఇందుమూలముగా నోటీసు ఇవ్వడమైనది.
                               
                            </p>

                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                అనుగుణమైన ప్రభుత్వము ప్రజాహిత కార్యాలకు చట్టములోని సెక్షన్ 10(ఎ) లో తెలుపబడిన సెక్షన్ 3(ఓ)మరియు సెక్షన్ 2(1)(బి)(1) 
                                లో ఇన్ఫ్రా స్ట్రక్చర్  ప్రాజెక్టు అయినందున ప్రభుత్వ మిస్సిలేనియస్ ఉత్తర్వులు 16  రెవిన్యూ (భూసేకరణ) శాఖ తేది. 29.01.2015 ద్వారా 
                                చట్టములోని చాప్టరునెం.II మరియు చాప్టరు నెం. IIIలోని అంశములు ఈ భూసేకరణకు వర్తించ కుండా మినహాయించడమైనది.


                            </p>

                            <%-- <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                <strong>
                                    <asp:Label ID="lblsocialimpactreport" runat="server"></asp:Label></strong>
                            </p>--%>


                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                <%--A total number of <strong>
                                    <asp:Label ID="lblfamilycount" runat="server"></asp:Label></strong> families are likely to be 
                                displaced due to land acquisition.--%>

                                సదరు భూసేకరణ కారణంగా మొత్తం <strong>
                                    <asp:Label ID="lblfamilycount" runat="server"></asp:Label></strong> కుటుంబాలు నిర్వాసితులయ్యే అవకాశం ఉంది. ప్రభావితము అగుటకుగల కారణములు దిగువ ఇవ్వడమైనవి


                            </p>

                            <%--<p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                The Reasons necessitating such displacement are given below:



                            </p>--%>

                            <strong>
                                <asp:Label ID="lbldisplacementreason" runat="server"></asp:Label></strong>
                            <br />

                        </div>
                        <br />
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                <%--The Joint Collector is appointed as Administrator vide Notification issued in G.O.Ms.No.<strong>
                                    <asp:Label ID="lblgono" runat="server"></asp:Label></strong> dt. <strong>
                                        <asp:Label ID="lblsec43date" runat="server"></asp:Label></strong> 
                                under Section-43(1) of the Act for the purpose of rehabilitation and resettlement of the affected families.--%>

                                చట్టం లోని సెక్షన్ 43(1) మేరకు ప్రభావిత వ్యక్తుల సహాయ పునరావాస చర్యలు చేపట్టుట కొరకు ప్రభుత్వ ఉత్తర్వునెం. 
                                <strong><asp:Label ID="lblgono" runat="server"></asp:Label></strong> రెవిన్యూ(భూ.సే) 
                                శాఖతేది.  <strong><asp:Label ID="lblsec43date" runat="server"></asp:Label></strong>
                                నందు ఇవ్వబడిన ప్రకటన ద్వారా సంయుక్త కలెక్టరుగారు ప్రాజెక్టు అడ్మినిస్ట్రేటర్ గా  నియమించబడినారు.




                            </p>
                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                చట్టములోని సెక్షన్ లోని 3(ఇ) మరియు రూల్స్ 2014  లోని రూలు 2 (1) (బి) ద్వారా లభ్యమైన అధికారముల మేరకు 
                                <%--కృష్ణా--%>
                                <asp:Label ID="lblcol3" Font-Bold="true" runat="server"></asp:Label>
                                జిల్లాకలెక్టరు ఇందుమూలముగా సబ్ కలెక్టరు, విజయవాడ మరియు భూసేకరణ అధికారి,  వారికి, వారిసిబ్బందికి, పని వారికి కలెక్టరు యొక్క విధులు 
                                నిర్వహించుటకు అధికారము ఇస్తున్నారు.


                            </p>

                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                <%--Now, therefore, in exercise of the powers conferred under Section-12 of the Act, the District Collector
                                <asp:Label ID="lblcol3" runat="server"></asp:Label>
                                hereby, designates the Sub-Collector / Revenue Divisional Officer/ Spl. Dy. Collector, his staff and 
                                workmen to exercise the powers conferred under the above said section.--%>
                                చట్టములోని సెక్షన్ 12 మరియు 20 కి లోబడి సర్వే నిర్వహించుటకు భూసేకరణ అధికారిని అనుమతించుచూ సదరు సర్వే నందు భూయజమానులు
                                 ప్రత్యక్షంగా గానీ, అధీకృత ప్రతినిధి ద్వారాగానీ ఈ ప్రకటన జారీ చేయబడిన 60 దినములలో హాజరుకావాలని తెలియచేయడమైనది. 
                                లేని యెడల వారి పరోక్షమున సర్వే నిర్వహించబడును. 


                            </p>
                        </div>
                        <div>


                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <%-- <b>[Under Sub section (4) of Section 40 of the said Act, the District Collector
                                            <asp:Label ID="lblcol2" runat="server"></asp:Label>, Andhra Pradesh State hereby directs 
                                            that the Social Impact Assessment Study under section 4 of the Act shall be exempted 
                                           as per Proceedings/Memo/ordersNo.
                                            <asp:Label ID="lblsocialimpactsection4" runat="server"></asp:Label>].</b>--%>
                                  


                            </p>

                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                                <%--Under section 11(4) of the Act, no person shall make any transaction or cause any transaction of land ie, 
                                sale / purchase etc. or create any encumbrances on such land from the date of this notification without the 
                                prior approval of the Collector.--%>

                                భూసేకరణ చట్టం 2013 లోని విభాగం 11(4) ప్రకారం జిల్లాకలెక్టర్ గారి ముందస్తు అనుమతి లేకుండా ఈ భూములపై ఎటువంటి లావాదేవీలు అనగా అమ్మకం,  
                                కొనుగోలు చేయుట లేక ఋణములు తీసుకొనుట ఈ నోటీసు ప్రచురించిన తేది నుండి ఎవ్వరు చెయకూడదని తెలియచేయడమైనది.

                            </p>
                        </div>
                        <div>

                            <p style="text-align: justify; font-size: 20px; font-family: Poppins; font-weight: normal;">
                               <%-- Objections to the acquisition, if any, may be filed by the person(s) interested within 60 (sixty) days 
                                from the date of publication of this Notification as provided under Section-15 of the Act before the Collector.--%>


                                విభాగము 15(1) ననుసరించి ఈ భూసేకరణపై ఎటువంటి అభ్యంతరములు ఉన్నఆసక్తిగల వ్యక్తి / వ్యక్తులు ఈ ప్రకటన ప్రచురించిన 60 దినములలోగా 
                                భూసేకరణ అధికారి వద్ద భూమి విషయములలో, భూమి ఉపయుక్తము మరియు ప్రజహిత ప్రయోజనముల పై అభ్యంతరములు దాఖలు చేసుకొనవచ్చును.


                            </p>

                        </div>
                        <%--<div>
                            <b style="text-align: justify; font-size: 20px; font-family: Poppins;">* 
                                Strike off when urgency clause is not going to be invoked u/s 40.</b>
                        </div>--%>
                    </div>
                    <br />
                    <br />
                </div>
            </div>
        </div>
        <div style="clear: both"></div>
        <br />
        <div class="mb-2 text-center">
            <br />
            <h4 style="text-align: center; font-size: 20px;"><b><%--SCHEDULE--%>షెడ్యూలు</b></h4>

        </div>
        <div id="divagri" runat="server" visible="false">
            <div style="background-color: White; font-family: Poppins !important;">
                <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />

                        <div class="col-md-12">
                            <div class="mb-2 text-center">
                                <br />
                                <h5 style="text-align: center; font-size: 20px; border-bottom: 1px solid #111; display: inline-block; margin: 0 auto;">వ్యవసాయ భూమి</h5>
                            </div>
                        </div>
                    </div>
                </div>
                <p>
                    <span style="float: left; margin-right: 20px;">
                        <label><b>మండలము:</b></label>
                        <asp:Label ID="lblmandalag" runat="server"></asp:Label>
                    </span>
                    <span style="float: right;">
                        <label><b>గ్రామము:</b></label>
                        <asp:Label ID="lblvillageag" runat="server"></asp:Label>
                    </span>
                </p>


                <br />
                <div style="clear: both"></div>
                <asp:ListView ID="lstagri" runat="server">
                    <ItemTemplate>
                        <div class="" style="min-height: 1280px;">
                            <br />
                            <div id="divAG1" runat="server">
                                <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                                    AlternatingRowStyle-CssClass="gvAltRow">

                                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                                    <FooterStyle CssClass="gvfooter" />
                                    <Columns>
                                        <asp:TemplateField>
                                            <HeaderTemplate>

                                                <thead>

                                                    <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">వరుస సంక్య </th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">సర్వేనెం / సబ్ డివిజన్</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">మొత్తము విస్తీర్ణము(ఎ.లలో)</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 7%;" rowspan="2">సేకరించవలసిన విస్తీర్ణమ (ఎ.లలో)</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 20%;" rowspan="2">ఆసక్తిగల వ్యక్తుల పేర్లు మరియు చిరునామా </th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 10%;" rowspan="2">భూమి యొక్క వర్గీకరణ</th>
                                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 40%;" colspan="4">హద్దులు</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2" colspan="1">చెట్లు సంక్య </th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2" colspan="1">కట్టడములు సంక్య</th>

                                                    </tr>
                                                    <tr style="width: 100%; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">ఉత్తరము</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">తూర్పు</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">పడమర</th>

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">దక్షిణము</th>

                                                    </tr>

                                                </thead>
                                            </HeaderTemplate>
                                            <ItemTemplate>

                                                <td style="width: 5%; text-align: center; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                                </td>

                                                <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                                </td>
                                                <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                                </td>
                                                <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                                </td>
                                                <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                                </td>
                                                <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblClasificationLand" runat="server" Text='<%#Eval("ClasificationLand")%>'></asp:Label>
                                                </td>
                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                                </td>
                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                                </td>
                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                                </td>


                                                <td style="font-size: 12px; font-family: Poppins;">
                                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                                </td>
                                                <td style="width: 5%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                    <asp:Label ID="Label1" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                                </td>
                                                <td style="width: 7%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                    <asp:Label ID="Label2" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                                </td>

                                            </ItemTemplate>


                                            <ItemStyle HorizontalAlign="Left"></ItemStyle>

                                        </asp:TemplateField>

                                    </Columns>

                                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                                </asp:GridView>

                                <br />
                            </div>
                            <br />
                        </div>
                        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>
                    </ItemTemplate>
                </asp:ListView>

            </div>
        </div>
        <br />
        <div id="divnonagri" runat="server" visible="false">
            <div style="background-color: White; font-family: Poppins !important;">
                <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />
                        <h5 style="text-align: center; font-size: 20px; border-bottom: 1px solid #111; display: inline-block;">వ్యవసాయేతర భూమి</h5>
                    </div>
                </div>
                <p>
                    <span style="float: left; margin-right: 20px;">
                        <label><b>మండలము:</b></label>
                        <asp:Label ID="lblmandalnonag" runat="server"></asp:Label>
                    </span>
                    <span style="float: right;">
                        <label><b>గ్రామము:</b></label>
                        <asp:Label ID="lblvillagenonag" runat="server"></asp:Label>
                    </span>
                </p>
                <br />
                <asp:ListView ID="lstnonagri" runat="server">
                    <ItemTemplate>
                        <div class="" id="divNonAG1" runat="server">
                            <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                                AlternatingRowStyle-CssClass="gvAltRow" Width="100%" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>

                                            <thead>
                                                <tr style="width: 100% !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">వరుస సంక్య </th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">సర్వేనెం / సబ్ డివిజన్</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">మొత్తము విస్తీర్ణము(ఎ.లలో)</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 7%;" rowspan="2">సేకరించవలసిన విస్తీర్ణమ (ఎ.లలో)</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 20%;" rowspan="2">ఆసక్తిగల వ్యక్తుల పేర్లు మరియు చిరునామా </th>

                                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 40%;" colspan="4">హద్దులు</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2" colspan="1">చెట్లు సంక్య </th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2" colspan="1">కట్టడములు సంక్య</th>

                                                    </tr>
                                                    <tr style="width: 100%; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">ఉత్తరము</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">తూర్పు</th>
                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">పడమర</th>

                                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold">దక్షిణము</th>

                                                    </tr>
                                                <%--<tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2">S.No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Survey No</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">Total Extent A.Cs</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2">Extent Under Acquisition A.Cs</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">Name Of the Address Person Interested</th>
                                                    <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 50%;" colspan="4">Boundaries of the area to be acquired</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 3%;" rowspan="2" colspan="1">No. of Trees</th>
                                                    <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2" colspan="1">No. of Structures </th>

                                                </tr>
                                                <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">
                                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">North</th>
                                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">East</th>
                                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">West</th>

                                                    <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">South</th>

                                                </tr>--%>
                                            </thead>
                                        </HeaderTemplate>
                                        <ItemTemplate>

                                            <%--,D.MandalID,D.MandalName,E.VillageID,E.VillageName--%>

                                            <td style="width: 5%; text-align: center">
                                                <asp:Label ID="lblnonagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                            </td>

                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                            </td>
                                            <td style="width: 7%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                            </td>
                                            <td style="width: 20%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                            </td>
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                            </td>
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblWest" runat="server" Width="120px" Text='<%#Eval("East")%>'></asp:Label>
                                            </td>
                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                            </td>


                                            <td style="font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                            </td>
                                            <td style="width: 5%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                            </td>
                                            <td style="width: 7%; font-size: 12px; font-family: Poppins; text-align: right;">
                                                <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                            </td>




                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                                <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                            </asp:GridView>
                            <br />
                        </div>
                        <br />

                        <div id="NAG1" runat="server" style="page-break-after: always;"></div>
                    </ItemTemplate>
                </asp:ListView>
            </div>
        </div>
        <br />
        <div style="background-color: White; font-family: Poppins !important;">
            <div class="container-fluid total-border" style="min-height: 1340px !important;">
                <div>
                    <section style="text-align: center;">
                        <%--<h5><b>SCHEDULE </b></h5>--%>
                    </section>
                    <div class="row">
                        <p>
                            <span style="float: left; font-size: 20px; font-family: Poppins; font-weight: normal">స్థలం : <b>
                                <asp:Label ID="lblPlace" runat="server">------------------</asp:Label></b></span>
                            <span style="float: right; font-size: 20px; font-family: Poppins; font-weight: normal"><b>జిల్లా కలెక్టర్</b><asp:Label ID="lbldistcol" runat="server"></asp:Label></span>
                        </p>
                    </div>
                    <br />
                    <div class="row">
                        <p>
                            <span style="float: left; font-size: 20px; font-family: Poppins; font-weight: normal">తేది : <b>
                                <asp:Label ID="lblcdate" runat="server"></asp:Label></b></span>
                            <span style="float: right; font-size: 20px; font-family: Poppins; font-weight: normal">జిల్లా :  <b>
                                <asp:Label ID="lblDistrictName" runat="server">------------------</asp:Label></b></span>
                        </p>
                    </div>
                    <br />
                    <div style="clear: both !important;"></div>
                    <br />
                    <br />
                    <br />
                    <p>నకలు : </p>
                    <br />
                    <div>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                            Copy to the Tahsildar(s),
                            <asp:Label ID="lblmandal1cons" runat="server"></asp:Label>.
                        </p>
                    </div>
                    <div style="clear: both !important;"></div>
                    <br />
                    <div>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                            Copy to the Sub Registrar(s),
                            <asp:Label ID="lblmandal2cons" runat="server"></asp:Label>.
                        </p>
                    </div>
                    <div style="clear: both !important;"></div>
                    <br />
                    <div>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                            Copy to the Gram Panchayat(s),
                            <asp:Label ID="lblvillage1cons" runat="server"></asp:Label>. 
                        </p>
                    </div>
                </div>
            </div>
        </div>
        <%-- new code ends --%>
    </form>
</body>
</html>
