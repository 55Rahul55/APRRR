<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DraftFormFinalDynamicTelugu.aspx.cs" Inherits="APRR.Views.DraftFormFinalDynamicTelugu" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <%--, shrink-to-fit=no--%>
    <meta name="description" content="" />
    <meta name="keywords" content="" />
    <link rel="icon" href="assets/images/favicon.png" sizes="35x35" type="image/png" />
    <link href="../assets/css/bootstrap.min.css" rel="stylesheet" />
    <script src="../assets/js/jquery.3.6.0.min.js" type="text/javascript"></script>

    <style>
        .gvRow td:first-child {
            display: none;
        }
         tbody> tr:last-child {
           background-color: #074a86 !important; 
           color: white; 
           font-weight: bold
        }
        #gvNonAgri1 td {
            height: 30px !important;
            font-size: 12px !important;
        }
        #gvAbstract  tbody> tr {
          background-color: #fff !important; 
           color: black; 
           font-weight: bold
        }


        .gvRow td, .gvRow th {
            font-size: 12px !important;
        }

        .gvAltRow td:first-child {
            display: none;
        }
        /*#gvAgri1 td, #gvAgri1 th {
            font-size: 14px !important;
            margin-left: -15px;
        }

        #gvNonAgri td, #gvNonAgri th {
            font-size: 14px !important;
            margin-left: -15px;
        }*/

        .auto-style2 {
            text-decoration: underline;
        }

        /*@media print {
            .container {
                max-width: 100% !important;
                width: 100% !important;
                margin: 0 auto;
            }
        }*/
        .total-border {
            border: 2px solid black;
            height: 1480px !important;
            width: 100% !important;
            overflow: hidden;
            margin-bottom: 10px;
        }
        table thead tr th,
        table thead th,
        table th,
        table tbody tr td,
        table tbody td,
        table td {
            font-size: 12px !important;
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <%--first Doc--%>
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container total-border" style="margin-top: 15px; height: 1440px !important">               
                <div style="background-color: White; padding: 10px;">
                    <div class="row" runat="server">
                        <div class="col-md-12" style="margin: auto; display: none;">
                            <%--<div class="mb-2 float-right">
                                    
                                </div>--%>
                            <div style="position: absolute;right: 22px;top: -10px;">
                               
                            </div>
                            <div class="mb-2">
                                <br />

                                <h5 style="text-align: center; font-size: 30px;">Form No-VII
                                    <br />
                                    </h5>
                                  <h6  style="text-align: center; font-size: 25px;" class="auto-style2">  [Under Section-19 (1) of the Act read with sub Rule (1) of Rule 25]</h6>
                                    <br />
                                    <%--<h5 style="text-align: center; font-size: 25px;">--%>
                                    <h5 style="text-align: center; font-size: 25px;" class="auto-style2"><strong>Declaration</strong></h5>
                            </div>
                        </div>
                    <br /><br />

                        <div style="width: 80%;display: block; margin: 0 auto;">
                                <div style="width: 10%; float: left;">
                                     <img src="../assets/assets/images/logo-l.png" style="width: 100%;"/>
                                </div>
                                <div style="width: 80%; float: left;">
                                    <div class="mb-2">

                                        <%--<div style="text-align: center; font-size: 30px !important;">
                                        <center>
                                            
                                        <table style="justify-content:center">
                                            <tr>
                                                <td style="text-align:center; font-size:25px;">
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
                                    </div>--%>

                                    <h5 style="text-align: center; font-size: 20px;">
                                        ఆంధ్ర ప్రదేశ్ రాష్ట్ర ప్రభుత్వం,<br />
                                        <span style="line-height:40px; height:40px;">
                                        <asp:Label ID="lblprojectname" runat="server"></asp:Label> 

                                        </span>
                                            <br />
                                        జిల్లా కలెక్టర్ మరియు మేజిస్ట్రేట్,<br />
                                         <span style="line-height:40px; height:40px;"><asp:Label ID="lbldistrict" runat="server"></asp:Label> DISTRICT</span>
                                    </h5>
                                    
                                </div>                              
                                </div>
                                <div style="width: 10%; float: left;">
                                    <asp:Image ID="imgqr" runat="server" Height="100px" Width="100px" />
                                </div>
                        </div>
                        <br />
                        <br />
                    </div>
                     <div style="margin-top: 100px;margin-bottom: 50px;">                      
                             <p style="font-size: 20px; font-family: Poppins; font-weight: normal;margin-top: 40px;">
                                   <span style="float: left;">ఆర్.సి.నెం :<b><asp:Label ID="lblddid" runat="server">------------------</asp:Label></b></span>
                                   <span style="float:right">తేది. :<b><asp:Label ID="lblDate" runat="server"></asp:Label></b></span>
                             </p>
                     </div>
                     <br />
                     <br />
                    <div>
                        <h5 style="text-align: center; font-size: 20px; margin-top: 20px;">
                                <b>ఫారం -7</b> <br />
                                <i>[చట్టం నెం.30/2013 లోని సెక్షన్ 19(1) మరియు రూలు 25(1) ప్రకారం]</i> <br />
                                <b><u>రూడీ ప్రకటన</u></b>
                            </h5>
                    </div>
                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">
                            
                           <%-- &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; Whereas it appears to the District Collector-
                            <strong>
                                <asp:Label ID="lblDistrictCol1" runat="server"></asp:Label>
                                &nbsp;</strong>that a total extent of Acs.<strong><asp:Label ID="lblAcres" runat="server"></asp:Label>
                                    &nbsp;</strong>of land is required in the Village  
                            <strong>
                                <asp:Label ID="lblVillage" runat="server"></asp:Label>
                                &nbsp;</strong>Mandal 
                            <strong>
                                <asp:Label ID="lblMandal" runat="server"></asp:Label>&nbsp;</strong>District 
                            <strong>
                                <asp:Label ID="lblDistrict2" runat="server"></asp:Label>&nbsp;</strong>for a public purpose.<strong>
                                    <asp:Label ID="lblPurpose" runat="server" ></asp:Label>
                                </strong>the District Collector, <strong><asp:Label ID="lblDistrictCol3" runat="server"></asp:Label></strong>  
                               having been satisfied that the land / lands specified in the schedule below has / have to be acquired for public purpose, 
                               after having heard the objections of the persons interested and after due enquiry as provided U/s 15 of the Act 30 of 2013 
                               and that the Requiring Body.<strong>
                                         <asp:Label ID="lbldesignation" runat="server"></asp:Label> 
                                        &nbsp;</strong>has deposited the amount in full towards the cost of acquisition of the lands, the 
                               following Declaration is made under section 19 (1) of the Act 30 of 2013 (Central Act 30 of 2013).
                        --%>
                        &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
                            క్రింది షెడ్యూలులో నిర్దిష్ట పరచిన <asp:Label ID="lblDistrictCol1" Font-Bold="true" runat="server"></asp:Label> జిల్లా  
                            <asp:Label ID="lblMandal" Font-Bold="true" runat="server"></asp:Label> మండలము 
                            <asp:Label ID="lblVillage" Font-Bold="true" runat="server"></asp:Label> గ్రామములో గల య.
                            <asp:Label ID="lblAcres" Font-Bold="true" runat="server"></asp:Label> సెంట్లు భూమి ప్రజాహిత 
                            కార్యక్రమాల నిమిత్తం  అనగా  “<asp:Label ID="lblPurpose" Font-Bold="true" runat="server" ></asp:Label>” అవసరమని అనుగుణమైన 
                            ప్రభుత్వముగా అధీకృతులైన <asp:Label ID="lblDistrict2" Font-Bold="true" runat="server"></asp:Label> జిల్లా 
                            కలెక్టరు గారు భావించు చున్నందున, చట్టం 30/2013 లోని  సెక్షన్ 15 ప్రకారము సదరు భూముల యందు ఆసక్తి గల వ్యక్తుల నుండి  ఏ విధమైన  
                            అభ్యంతరములు రానందున మరియు <asp:Label ID="lbldesignation" runat="server" Font-Bold="true"></asp:Label>, వారు  భూసేకరణకు అవసరమగు పైకము మొత్తము జమ చేసి 
                            యున్నందున సంతృప్తి చెందిన వారై <asp:Label ID="lblDistrictCol3" runat="server" Font-Bold="true"></asp:Label>
                             జిల్లా కలెక్టరు గారు చట్టం 30/2013 (కేంద్ర చట్టం 30/2013) లోని సెక్షన్ 19(1) ప్రకారము  ఈ డిక్లరేషను చేయుచున్నారు. 
                        
                        </p>
                    </section>

                    <br />
                    <br />
                    <br />


                    <section>
                        <p style="text-align: center; font-size: 25px; font-family: Poppins; font-weight: normal; line-height: 25px;">
                            <span class="auto-style2"><strong>రూడీ ప్రకటన</strong></span>
                        </p>
                    </section>
                    <br />
                    <br />
                    <br />

                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">


                           <%-- &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp; Under Section 19 (1) of the Act 30 of 2013 (Central Act 30 of 2013), 
                            the District Collector<strong>
                                <asp:Label ID="lblDistrictCol2" runat="server"></asp:Label>
                                &nbsp;</strong>district, hereby, declares that the land / lands specified in the Schedule below and measuring Acs.<strong>
                                    <asp:Label ID="lblAcres2" runat="server"></asp:Label>
                                    &nbsp;</strong>cts be the same a little more or less, is / are needed for a public purpose, to with for<strong>
                                        <asp:Label ID="lblPurpose2" runat="server" ></asp:Label>
                                    </strong>--%>
                            &nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp; &nbsp;&nbsp;
                            దిగువ షెడ్యూలులో  పేర్కొనిన య. <asp:Label ID="lblAcres2" runat="server" Font-Bold="true"></asp:Label> సెంట్లు భూమి, 
                            చట్టం 30/2013 (కేంద్ర చట్టం 30/2013) లోని సెక్షన్ 19(1) ప్రకారము ప్రజాహిత కార్యక్రమాలకు అనగా “<asp:Label ID="lblPurpose2" runat="server" Font-Bold="true" ></asp:Label>” 
                             అవసరమని  <asp:Label ID="lblDistrictCol2" runat="server" Font-Bold="true"></asp:Label> జిల్లా కలక్టరు గారు  ధ్రువీకరించు చున్నారు.            


                        </p>
                    </section>

                    <br />
                    <br />

                    <br />
                    <br />
                </div>
            </div>
        </div>
        <br />
           <div id="divagrihead" runat="server" visible="false">
        <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
             <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />
                       <h4 style="text-align: center; font-size: 20px;"> <b>షెడ్యూలు</b></h4>  
                        <div class="col-md-12">
                    <div class="mb-2 text-center">
                        <br />
                        <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;margin: 0 auto;">వ్యవసాయ భూమి</h5>                                
                    </div>
                </div>                              
                    </div>
                </div>
         <asp:ListView ID="lstagri" runat="server">
            <ItemTemplate>
        <div id="AG1div" runat="server">
            <div id="divAG1" runat="server">
 
                <asp:GridView ID="gvAgri1" runat="server" class="table table-bordered"
                    AutoGenerateColumns="false" HeaderStyle-CssClass="gvHeader" CssClass="gvRow"
                    AlternatingRowStyle-CssClass="gvAltRow" Style="margin: auto !important;">

                    <AlternatingRowStyle CssClass="gvAltRow"></AlternatingRowStyle>
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>

                                    <tr style="width: 100% !important; height: 50px !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins; margin-left: 1px; margin-right: 1px;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">వరుస సంక్య </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px; width: 5%;" rowspan="2">సర్వేనెం / సబ్ డివిజన్</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 5%;" rowspan="2">మొత్తము విస్తీర్ణము(ఎ. లలో)</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 7%;" rowspan="2">సేకరించవలసిన విస్తీర్ణమ (ఎ.లలో)</th>
                                        <th style="background-color: #074a86 !important; width: 25%!important; color: white; font-weight: bold; padding: 5px;width: 20%;" rowspan="2">ఆసక్తిగల వ్యక్తుల పేర్లు మరియు చిరునామా</th>
                                        <th style="background-color: #074a86 !important; color: white; text-align: center; font-weight: bold; padding: 5px; width: 50%;" colspan="4">హద్దులు</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%" rowspan="2" colspan="1">చెట్లు సంక్య </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%" rowspan="2" colspan="1">కట్టడములు సంక్య </th>

                                    </tr>
                                    <tr style="width: 100%;vertical-align: middle !important; height: 50px !important; text-align: center !important; margin-bottom: 1rem !important; border: 1px solid gray; font-size: 12px; font-family: Poppins;">
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold;">ఉత్తరము</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold;">తూర్పు</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold;">పడమర</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold;">దక్షిణము</th>
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="width: 5%;text-align: center; font-size: 12px; font-family: Poppins;">
                                   <asp:Label ID="lblagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                </td>
                                <td style="width: 5%;font-size: 12px; text-align: left; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                </td>
                                <td style="width: 5%;font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="width: 7%;font-size: 12px; text-align: right; height: 50px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                </td>
                                <td style="width: 20%;font-size: 12px; height: 50px; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: left; height: 50px; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: left; height: 50px; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: left; height: 50px; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                
                                <td style="font-size: 12px; text-align: left; height: 50px; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                   <td style="width: 5%; font-size: 12px; font-family: Poppins;text-align: right;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="width: 7%; font-size: 12px; font-family: Poppins;text-align: right;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>



                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>

                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>


            </div>

        </div>
         <%--   <br />

        <div id="AG1" runat="server" style="page-break-after: always !important;"></div>--%>
                </ItemTemplate>
             </asp:ListView>
            </div>
        </div>
             
        <br />
        
        <div id="divnonagrihead" runat="server" visible="false">   
            <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class=""> 
            <div class="col-md-12">
                <div class="mb-2 text-center">
                    <br />
                    <h5 style="text-align: center; font-size: 20px;border-bottom: 1px solid #111;display: inline-block;">వ్యవసాయేతర భూమి</h5>                                
                </div>
            </div>
            <br />
            <%--Non-Agri grid--%>
           <asp:ListView ID="lstnonagri" runat="server">
            <ItemTemplate>
        <div id="NAG1div" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div id="divNonAG1" runat="server">
                <asp:GridView ID="gvNonAgri1" runat="server" HeaderStyle-CssClass="gvHeader" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" Style="width: 100%">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">వరుస సంక్య </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">సర్వేనెం / సబ్ డివిజన్</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2">మొత్తము విస్తీర్ణము(ఎ.లలో)</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 7%;" rowspan="2">సేకరించవలసిన విస్తీర్ణమ (ఎ.లలో)</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">ఆసక్తిగల వ్యక్తుల పేర్లు మరియు చిరునామా</th>
                                         <th style="background-color: #074a86 !important; color: white; font-weight: bold; padding: 5px;width: 10%;" rowspan="2">భూమి యొక్క వర్గీకరణ</th>
                                        <th style="background-color: #074a86 !important; text-align: center; color: white; font-weight: bold !important; padding: 5px; width: 50%;" colspan="4">హద్దులు</th>
   <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2" colspan="1">చెట్లు సంక్య</th>
                                     <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 5%;" rowspan="2" colspan="1">కట్టడములు సంక్య </th>

                                    </tr>
                                    <tr style="width: 100% !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white;">ఉత్తరము</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white;">తూర్పు</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white;">పడమర</th>
                                        
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white;">దక్షిణము</th>
                                      
                                    </tr>
                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="width: 5%;text-align: center">
                                    <asp:Label ID="lblnonagrisno" runat="server" Text='<%#Eval("SNO")%>'></asp:Label>
                                </td>
                                <td style="width: 5%;font-size: 12px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("RSR_SubDivision")%>'></asp:Label>
                                </td>
                                <td style="width: 5%;font-size: 12px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Text='<%#Eval("RSR_SubDivisionExtent")%>'></asp:Label>
                                </td>
                                <td style="width: 7%;font-size: 12px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Text='<%#Eval("AreaUnderRequisition")%>'></asp:Label>
                                </td>
                                <td style="width: 20%;font-size: 12px;font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblNamePerson" runat="server" Text='<%#Eval("NameOfPattadhar")%>'></asp:Label>
                                </td>
                              <td style="width: 10%; font-size: 12px; font-family: Poppins;">
                                                <asp:Label ID="lblClasificationLand" runat="server" Text='<%#Eval("Description")%>'></asp:Label>
                             </td>
                                <td style="font-size: 12px; text-align: left; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblNorth" runat="server" Text='<%#Eval("North")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: left; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblWest" runat="server" Text='<%#Eval("East")%>'></asp:Label>
                                </td>
                                <td style="font-size: 12px; text-align: left; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblEast" runat="server" Text='<%#Eval("West")%>'></asp:Label>
                                </td>

                                
                                <td style="font-size: 12px; text-align: left; font-family: Poppins;word-wrap:break-word">
                                    <asp:Label ID="lblSouth" runat="server" Text='<%#Eval("South")%>'></asp:Label>
                                </td>
                                <td style="width: 5%;font-size: 12px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureType" runat="server" Text='<%#Eval("Structure_Type")%>'></asp:Label>
                                </td>
                                <td style="width: 7%;font-size: 12px; text-align: right; font-family: Poppins;">
                                    <asp:Label ID="lblStructureCount" runat="server" Text='<%#Eval("Structure_Count")%>'></asp:Label>
                                </td>




                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
</ItemTemplate>
               </asp:ListView>
        </div>
              </div>
            </div>
        <%--scheudle grid--%>
        <div id="Abstractdiv" runat="server" style="background-color: White; font-family: Poppins !important;">
            <div style="background-color: White; font-family: Poppins !important; page-break-after: always !important;">
            <div class="container total-border" style="margin-top: 15px; height: 1440px !important">
            <div id="divgvAbstract" runat="server">
                <section>
                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; margin-top: 30px; line-height: 35px">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                       <%-- A plan of the land / lands is kept in the Office of the Collector &nbsp;<asp:Label ID="Label3" runat="server"></asp:Label>
                        and may be inspected on any working day during Office hours.--%>
                        సబ్ కలక్టరు మరియు భూసేకరణ అధికారి, <asp:Label ID="Label3" runat="server" Font-Bold="true"></asp:Label>
                         నందు సదరు భూముల ప్లాను ఉంచినందున  పనిదినములలో కార్యాలయ వేళలందు పరిశీలించు కొనవచ్చును.


                    </p>
                </section>
                <br />
                <section>
                    <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 35px">
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                        <%--The number of families likely to be rehabilitated and resettled due to land acquisition is <asp:Label ID="Label4" runat="server"></asp:Label>
                        for whom the Resettlement Area is identified. The details of the Resettlement Area are as follows--%>

                        భూసేకరణ కారణంగా పునరావాసం మరియు పునరావాసం పొందే అవకాశం ఉన్న కుటుంబాల సంఖ్య పునరావాస ప్రాంతం గుర్తించబడింది

                    </p>
                </section>


                <br />
                <asp:GridView ID="gvAbstract" runat="server" HeaderStyle-CssClass="gvHeader" Style="padding: 0px; width: 100%" CssClass="gvRow" class="table table-bordered"
                    AlternatingRowStyle-CssClass="gvAltRow" AutoGenerateColumns="false" HeaderStyle-Font-Bold="true">
                    <Columns>
                        <asp:TemplateField>
                            <HeaderTemplate>

                                <thead>
                                    <tr style="width: 100% !important; height: 50px !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; width: 5%; color: white; font-weight: bold !important; padding: 5px" rowspan="2">వరుస సంక్య </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%;" rowspan="2">జిల్లా పేరు </th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%" rowspan="2">మండలము పేరు</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px; width: 20%" rowspan="2">గ్రామము పేరు</th>
                                        <th style="background-color: #074a86 !important; color: white; font-weight: bold !important; padding: 5px" colspan="2">మొత్తము విస్తీర్ణము (ఎ.లలో)</th>

                                    </tr>
                                  <%--  <tr style="width: 100% !important; height: 50px !important; font-weight: bold !important; vertical-align: middle !important; text-align: center !important; margin-bottom: 1rem !important;">

                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Agriculture<br />
                                            (In Acres)</th>
                                        <th style="background-color: #074a86 !important; font-weight: bold !important; color: white">Non-Agriculture (In Sq.Yards)</th>
                                    </tr>--%>

                                </thead>
                            </HeaderTemplate>
                            <ItemTemplate>

                                <td style="width: 5%; height: 50px; font-size: 12px; text-align: center; font-family: Poppins;">
                                    <%#Container.DataItemIndex+1 %>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 12px; font-family: Poppins;">
                                    <asp:Label ID="lblSurveryNo" runat="server" Text='<%#Eval("DistName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 12px; font-family: Poppins;">
                                    <asp:Label ID="lblTotalExtent" runat="server" Width="50px" Text='<%#Eval("MandalName")%>'></asp:Label>
                                </td>
                                <td style="width: 10%; height: 50px; font-size: 12px; font-family: Poppins;">
                                    <asp:Label ID="lblExtentAcquisition" runat="server" Width="50px" Text='<%#Eval("VillageName")%>'></asp:Label>
                                </td>

                                <%--   AreaUnderRequisition_Agri	AreaUnderRequisition_NonAgri--%>
                                <td style="width: 20%; text-align: right; height: 50px; font-size: 12px; font-family: Poppins;">
                                    <asp:Label ID="Label1" runat="server" Width="150px" Text='<%#Eval("AreaRequired")%>'></asp:Label>
                                </td>
                            <%--    <td style="width: 20%; text-align: right; height: 50px; font-size: 12px; font-family: Poppins;">
                                    <asp:Label ID="Label2" runat="server" Width="150px" Text='<%#Eval("AreaUnderRequisition_NonAgri")%>'></asp:Label>
                                </td>--%>



                            </ItemTemplate>
                            <ItemStyle Height="70px" />
                        </asp:TemplateField>
                    </Columns>
                    <HeaderStyle CssClass="gvHeader" Font-Bold="True"></HeaderStyle>
                </asp:GridView>
                <br />
                <br />
                <div>
                    <section>
                        <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal; margin-top: 15px;">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                            <%-- A summary of the Rehabilitation and Resettlement Scheme is appended.--%>
                            పునరావాసం మరియు పునరావాస పథకం యొక్క సారాంశం జోడించబడింది.
                        </p>
                    </section>
                    <br />
                    <section>
                        <p style="font-size: 20px; font-family: Poppins; font-weight: normal; text-align: justify; line-height: 45px">
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                            <%--Mines of coal, iron-stone, slate or other minerals lying under the said land or any particular portion of the said land, except 
                            such parts of the mines and minerals which may be required to be dug or removed or used during the construction phase of the 
                            project for the purpose of which the land is being acquired are not needed.--%>
                            బొగ్గు గనులు, యినుపరాయి, పలకరాయి  లేదా యితర ఖనిజ సంపద సదరు భూమిలో గాని లేదా ఒక ప్రత్యేక భాగములో గాని ఉంటే 
                            అటువంటి భూములలో ప్రాజెక్టు నిర్మాణము నకు అవసరమైన భూ భాగమును మాత్రమే త్రవ్వుట గాని తొలగించుట గాని చేయవలెను.

                        </p>
                    </section>

                </div>

                <div style="overflow: hidden; margin-top: 7%;">
                    <div style="overflow: hidden">
                        <span style="float: left; font-size: 20px; font-family: Poppins; width: 50%; height: 25px;">
                            <label><b>స్థలం :</b></label>
                            <strong>
                                <asp:Label ID="lblPlace" runat="server" Font-Bold="true"></asp:Label>
                            </strong>
                        </span>

                        <span style="float: right; font-size: 20px; width: 50%; text-align: right; font-family: Poppins;">
                            <label>
                                <b>జిల్లా కలెక్టర్</b>
                            </label>

                        </span>
                    </div>

                    <div>
                        <span style="float: left; font-size: 20px; font-family: Poppins;">
                            <label><b>తేది :</b></label>
                            <strong>
                                <asp:Label ID="lblDate2" runat="server" Font-Bold="true"></asp:Label>
                            </strong>
                        </span>

                        <span style="float: right; font-size: 20px; font-family: Poppins;">
                            <label>

                                <strong>

                                    <asp:Label ID="lblDistrictColname" runat="server" Font-Bold="true"></asp:Label>
                                </strong>
                                <b> జిల్లా
                            </label>
                        </span>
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
                        Copy to the Tahsildar(s) <asp:Label ID="lblmandal1cons" runat="server"></asp:Label>.
                    </p>
                </div>
                    <div style="clear: both !important;"></div>
                    <br />
                <div>
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Sub Registrar(s), <asp:Label ID="lblmandal2cons" runat="server"></asp:Label>. 
                    </p>
                </div>
                     <div style="clear: both !important;"></div>
                    <br />
                <div>
                    <p style="text-align: left; font-size: 20px; font-family: Poppins; font-weight: normal;">
                        Copy to the Gram Panchayat(s), <asp:Label ID="lblvillage1cons" runat="server"></asp:Label>. 
                    </p>
                </div>
                </div>
            </div>
                </div>

                </div>
        </div>

    </form>
</body>
</html>
