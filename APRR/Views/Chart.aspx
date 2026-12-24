<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Chart.aspx.cs" Inherits="APRR.Views.Chart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <script src="../assets/js/jquery.min.js"></script>
    <script src="../assets/js/canvaschart.js"></script>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
    <div class="row">
            <div class="col-md-4">
                   <div id="chartContainer1" style="height: 300px; width: 20%;"></div>
                  <div id="chartContainer2" style="height: 300px; width: 20%;"></div>
            </div>
     <div class="col-md-4">
        
           </div>
    </div>
    </form>
    <script>
        $(document).ready(function () {
            
            chart1(20,80);
            chart2(50,50);
        });

     function chart1(a,b) {

var chart = new CanvasJS.Chart("chartContainer1", {
	//theme: "dark2",
	exportFileName: "Doughnut Chart",
	exportEnabled: true,
	animationEnabled: true,
	title:{
		text: "Land Acquisiton Physical"
	},
	legend:{
		cursor: "pointer",
		itemclick: explodePie
	},
	data: [{
		type: "doughnut",
		innerRadius: 50,
		showInLegend: true,
		toolTipContent: "<b>{name}</b>: {y} (#percent%)",
		//indexLabel: "{name} - #percent%",
		dataPoints: [
			{ y: a, name: "Food" },
			{ y: b, name: "Insurance" },
			//{ y: 300, name: "Travelling" },
			//{ y: 800, name: "Housing" },
			//{ y: 150, name: "Education" },
			//{ y: 150, name: "Shopping"},
			//{ y: 250, name: "Others" }
		]
	}]
});
chart.render();

function explodePie (e) {
	if(typeof (e.dataSeries.dataPoints[e.dataPointIndex].exploded) === "undefined" || !e.dataSeries.dataPoints[e.dataPointIndex].exploded) {
		e.dataSeries.dataPoints[e.dataPointIndex].exploded = true;
	} else {
		e.dataSeries.dataPoints[e.dataPointIndex].exploded = false;
	}
	e.chart.render();
}

     }

     function chart2(c, d) {

         var chart = new CanvasJS.Chart("chartContainer2", {
             //theme: "dark2",
             exportFileName: "Doughnut Chart",
             exportEnabled: true,
             animationEnabled: true,
             title: {
                 text: "Land Acquisiton Financial"
             },
             legend: {
                 cursor: "pointer",
                 itemclick: explodePie
             },
             data: [{
                 type: "doughnut",
                 innerRadius: 50,
                 showInLegend: true,
                 toolTipContent: "<b>{name}</b>: {y} (#percent%)",
                 //indexLabel: "{name} - #percent%",
                 dataPoints: [
                     { y: c, name: "Food" },
                     { y: d, name: "Insurance" },
                     //{ y: 300, name: "Travelling" },
                     //{ y: 800, name: "Housing" },
                     //{ y: 150, name: "Education" },
                     //{ y: 150, name: "Shopping"},
                     //{ y: 250, name: "Others" }
                 ]
             }]
         });
         chart.render();

         function explodePie(e) {
             if (typeof (e.dataSeries.dataPoints[e.dataPointIndex].exploded) === "undefined" || !e.dataSeries.dataPoints[e.dataPointIndex].exploded) {
                 e.dataSeries.dataPoints[e.dataPointIndex].exploded = true;
             } else {
                 e.dataSeries.dataPoints[e.dataPointIndex].exploded = false;
             }
             e.chart.render();
         }

     }
    </script>
</body>
</html>
