<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Test.aspx.cs" Inherits="APRR.Views.Test" %>

<!DOCTYPE html>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a"
        Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="keywords" content="" />
   
   <link rel="icon" href="/APRR/assets/images/favicon.png" sizes="72x58" type="image/png" />
    <title>Land Acquisition and R&R Management</title>
    <link rel="stylesheet" href="/APRR/assets/css/all.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/flaticon.css" />
    <link rel="stylesheet" href="/APRR/assets/css/animate.min.css" />

    <%--<link rel="stylesheet" href="/APRR/assets/css/bootstrap.min.css" />--%>
    <link href="/APRR/assets/bootstrap/bootstrap.min.css" rel="stylesheet" />

    <link rel="stylesheet" href="/APRR/assets/css/jquery.fancybox.min.css" />
    <link rel="stylesheet" href="/APRR/assets/css/perfect-scrollbar.css" />
    <link rel="stylesheet" href="/APRR/assets/css/slick.css" />
    <link rel="stylesheet" href="/APRR/assets/css/style.css" />
    <link rel="stylesheet" href="/APRR/assets/css/responsive.css" />
    <link rel="stylesheet" href="/APRR/assets/css/color.css" />
    <%--<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.6.2/css/font-awesome.min.css"
        integrity="sha384-aNUYGqSUL9wG/vP7+cWZ5QOM4gsQou3sBfWRr/8S3R1Lv0rysEmnwsRKMbhiQX/O" crossorigin="anonymous" />--%>
    <link href="../assets/bootstrap/font-awesome.min.css" rel="stylesheet" />
    <%--<script src="/APRR/assets/js/jquery.min.js"></script>--%>
    <script src="../assets/bootstrap/jquery.min.js"></script>
    <script src="/APRR/assets/bootstrap/bootstrap.bundle.min.js"></script>

    <style>
        /**//* ===== Scrollbar CSS ===== */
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
                width: 10px;
            }

            *::-webkit-scrollbar-track {
                background: #ffffff;
            }

            *::-webkit-scrollbar-thumb {
                background-color: #8f54a0;
                border-radius: 10px;
                border: 3px solid #ffffff;
                scrollbar-color: #d5ac68 #f1db9d;
                scrollbar-width: thin;
                -ms-overflow-style: none;
            }

#GridView1 th {text-align:center; vertical-align:middle}
#GridView1 td:first-child{display:none;}
#GridView1 tr:first-child{display:none;}
    </style>


    <script type="text/javascript">
        window.onload = function () {

            var options = {
                title: {
                    text: "CRR Dashboard"
                },
                data: [{
                    type: "pie",
                    startAngle: 45,
                    showInLegend: "true",
                    legendText: "{label}",
                    indexLabel: "{label} ({y})",
                    yValueFormatString: "#,##0.#" % "",
                    dataPoints: [
                        { label: "No.of Applications", y: 36 },
                        { label: "Resettlement Applications", y: 31 },
                        { label: "No.of Approved Applications", y: 7 },
                        { label: "No.of Rejected Applications", y: 7 }
                        //{ label: "Facebook", y: 6 },
                        //{ label: "Google", y: 10 },
                        //{ label: "Others", y: 3 }
                    ]
                }]
            };
            $("#chartContainer").CanvasJSChart(options);

        }
    </script>

    <script type="text/javascript"> 
window.onload = function() { 
	$("#chartContainer1").CanvasJSChart({ 
		title: { 
			text: "Worldwide Smartphone sales by brand - 2012",
			fontSize: 24
		}, 
		axisY: { 
			title: "Products in %" 
		}, 
		legend :{ 
			verticalAlign: "center", 
			horizontalAlign: "right" 
		}, 
		data: [ 
		{ 
			type: "pie", 
			showInLegend: true, 
			toolTipContent: "{label} <br/> {y} %", 
			indexLabel: "{y} %", 
			dataPoints: [ 
				{ label: "Samsung",  y: 30.3, legendText: "Samsung"}, 
				{ label: "Apple",    y: 19.1, legendText: "Apple"  }, 
				{ label: "Huawei",   y: 4.0,  legendText: "Huawei" }, 
				{ label: "LG",       y: 3.8,  legendText: "LG Electronics"}, 
				{ label: "Lenovo",   y: 3.2,  legendText: "Lenovo" }, 
				{ label: "Others",   y: 39.6, legendText: "Others" } 
			] 
		} 
		] 
	}); 
} 
</script> 

</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <asp:Literal ID="lit1" runat="server"></asp:Literal>
        <div class="container">
          <label>18 ACT</label>
        <asp:DropDownList ID="ddl18acttype" runat="server" CssClass="form-control"  Width="500px">
            <asp:ListItem>Select</asp:ListItem>
            <asp:ListItem Value="1">Voluntary</asp:ListItem>
            <asp:ListItem Value="2">Consent</asp:ListItem>
        </asp:DropDownList>
         <label>Type</label>
        <asp:DropDownList ID="ddlagrinonagri" runat="server" CssClass="form-control"  Width="500px">
            <asp:ListItem>Select</asp:ListItem>
            <asp:ListItem Value="1">Agri</asp:ListItem>
            <asp:ListItem Value="2">Nonagri</asp:ListItem>
        </asp:DropDownList>
          <label>ProjectID</label>
          <asp:TextBox ID="txtProjectID" runat="server" CssClass="form-control" Width="500px"></asp:TextBox>
        <label>Regid</label>
          <asp:TextBox ID="txtreg" runat="server" CssClass="form-control" Width="500px"></asp:TextBox>
        <label>PN ID</label>
              <asp:TextBox ID="txtpn" runat="server" CssClass="form-control" Width="500px"></asp:TextBox>
             <label>DD ID</label>
              <asp:TextBox ID="txtdd" runat="server" CssClass="form-control" Width="500px"></asp:TextBox>
          <asp:Button ID="btnreq" runat="server" Text="Requistion" OnClick="btnreq_Click" class="btn btn-primary"/>
        <asp:Button ID="btnpn" runat="server" Text="PN" OnClick="btnpn_Click" class="btn btn-primary"/>
          <asp:Button ID="btndd" runat="server" Text="DD English" OnClick="btndd_Click" class="btn btn-primary"/>
            <asp:Button ID="bttnddtelugu" runat="server" Text="DD Telugu" OnClick="bttnddtelugu_Click" class="btn btn-primary"/>
          <asp:Button ID="btnformd" runat="server" Text="Form D" OnClick="btnformd_Click" class="btn btn-primary"/>
      
         <asp:Button ID="btnfromcrdlc" runat="server" Text="Form C RDLC" class="btn btn-primary"  OnClick="btnfromcrdlc_Click" />
          <asp:Button ID="btonformdrdlc" runat="server" Text="Form D RDLC" OnClick="btonformdrdlc_Click" class="btn btn-primary"/>
          <asp:Button ID="btnformf" runat="server" Text="Form F" class="btn btn-primary"  OnClick="btnformf_Click1" />
            <div id="divdt" runat="server" visible="true" >
                                    <div style="width: 100%;" align="center">
                                        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Width="100%"
                                            DocumentMapWidth="100%" Font-Names="Verdana" Font-Size="8pt" PromptAreaCollapsed="True"
                                            BackColor="#dbdbdb" ShowParameterPrompts="true">
                                        </rsweb:ReportViewer>
                                    </div>
                                </div>
        <asp:HiddenField ID="pieData1" runat="server"    />
             </div>
        <%--<div>
            <asp:TextBox ID="txtremarks" runat="server" TextMode="MultiLine"></asp:TextBox>
            <asp:Label ID="lblsurvey" runat="server"></asp:Label>
            <asp:Image ID="imgQr" runat="server" Height="150px" Width="150px" />
             <div>
                  <asp:Label ID="lblid" runat="server"></asp:Label>
            <iframe id="iframe1" runat="server" aria-controls="nodownload" width="100%" height="700px"></iframe>
        </div>
            
          <%--  <div id="chartContainer1" style="width: 100%; height: 300px"></div> 
            <div id="pie_chart2" class="apex-charts" dir="ltr"></div>--%>
<%--                                        </div>--%>

            <!-- Button trigger modal -->
            <%--<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal">
                Launch demo modal
            </button>--%>

        <%--    <asp:RadioButtonList ID="RadioButtonList1" runat="server" OnSelectedIndexChanged="RadioButtonList1_SelectedIndexChanged"></asp:RadioButtonList>

            <asp:CheckBox ID="chk" runat="server" Text="Checkbox" OnCheckedChanged="chk_CheckedChanged" />--%>


            <!-- Modal -->
            



             <%--<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="false" GridLines="None" class="table table-bordered table-striped"
                                    Width="100%" EmptyDataText="No Records Found" ShowFooter="true"  >

                                    <Columns>
                                        
                                        <asp:TemplateField HeaderText="RSR Survey No">
                                            <HeaderTemplate>
                                               
                                                <tr >
                                                    <th rowspan="2"></th>
                                                    <th rowspan="2">RSR Survey No</th>
                                                    <th rowspan="2">RSR Total Extent in Acres</th>
                                                    <th rowspan="2">Classification of Land</th>
                                                    
                                                    <th colspan="4">Boundaries of the area to be acquired</th>
                                                    <th colspan="2" style="width:500px">Details of Structures(Tanks,Tree,Wells,Buildings ect.)</th>
                                                   
                                                </tr>
                                                <tr>
                                                    <th>East</th>
                                                    <th>West</th>
                                                    <th>North</th>
                                                    <th>South</th>
                                                    <th>Type & Sub Type</th>
                                                    <th>Count</th>

                                                </tr>
                                            
                                            </HeaderTemplate>
                                            <ItemTemplate>
                                                <td>
                                                    <asp:Button ID="btn" runat="server" Text="Add Row" />
                                                </td>
                                                 <td>
                                                        <asp:Label ID="Label6" Width="50" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:Label>
                                                    </td>
                                                 <td>
                                                        <asp:Label ID="Label7" Width="50" runat="server" Text='<%# Eval("RSRExtent")%>'></asp:Label>
                                                    </td>
                                               <td>
                                                        <asp:DropDownList ID="ddlLand" Width="50" runat="server" ></asp:DropDownList>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="lblSno" Width="50" runat="server" Text='<%# Eval("East")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label1" Width="50" runat="server" Text='<%# Eval("West")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label2" Width="50" runat="server" Text='<%# Eval("North")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label3" Width="50" runat="server" Text='<%# Eval("South")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label4" Width="100" runat="server" Text='<%# Eval("Type")%>'></asp:Label>
                                                    </td>
                                                    <td>
                                                        <asp:Label ID="Label5" Width="100" runat="server" Text='<%# Eval("Count")%>'></asp:Label>
                                                    </td>
                                               
                                            </ItemTemplate>
                                            <FooterTemplate>
                                                <td>
                                                    <asp:Button ID="btnF" runat="server" Text="Add Row" />
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="txtRSRSurveyNo" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox1" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                 <td>
                                                    <asp:TextBox ID="TextBox8" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox2" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox3" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox4" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox5" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox6" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>
                                                <td>
                                                    <asp:TextBox ID="TextBox7" CssClass="form-control" Width="120" MaxLength="15" runat="server" Text='<%# Eval("RSRSurveyNo")%>'></asp:TextBox>
                                                </td>

                                            </FooterTemplate>
                                        </asp:TemplateField>
                                       
                                        
                                    </Columns>
                                </asp:GridView>--%>



            <%--<div id="chartContainer" style="height: 300px; width: 100%;"></div>--%>
            <%--<script type="text/javascript" src="https://canvasjs.com/assets/script/jquery-1.11.1.min.js"></script>
            <script type="text/javascript" src="https://canvasjs.com/assets/script/jquery.canvasjs.min.js"></script>--%>
            <script src="../assets/canvas/jquery.canvasjs.min.js"></script>
            <script src="../assets/assets/libs/apexcharts/apexcharts.min.js"></script>
            <script>
        // pie chart
        var pievalues1 = document.getElementById("<%=pieData1.ClientID%>").value;
        var pisdata1 = pievalues1.split(',').map(Number);
        debugger;

        var options = {
            chart: {
                height: 320,
                type: 'pie',
            },
            //series: pisdata1,//[60, 40],
            series: [30, 20,10,20,20],
            labels: ["No.of Projects", "Approved", "No.of Requisitions", "Preliminary Notifications Generated", "Resettlement of Projects"],
            colors: ["#34c38f", "#074a78", "#074a12", "#074a56", "#074a41"],
            legend: {
                show: true,
                position: 'bottom',
                horizontalAlign: 'left',
                verticalAlign: 'middle',
                floating: false,
                fontSize: '14px',
                offsetX: 0,
            },
            responsive: [{
                breakpoint: 600,
                options: {
                    chart: {
                        height: 240
                    },
                    legend: {
                        show: false
                    },
                }
            }]

        }

        var chart = new ApexCharts(
          document.querySelector("#pie_chart2"),
          options
        );

        chart.render();
    </script>



       
    </form>
</body>
</html>
