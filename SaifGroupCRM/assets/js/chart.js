$(document).ready(function() {

	// Bar Chart
	
	Morris.Bar({
		element: 'bar-charts',
		data: [
			{ y: '2006', a: 100, b: 90 },
			{ y: '2007', a: 75,  b: 65 },
			{ y: '2008', a: 50,  b: 40 },
			{ y: '2009', a: 75,  b: 65 },
			{ y: '2010', a: 50,  b: 40 },
			{ y: '2011', a: 75,  b: 65 },
			{ y: '2012', a: 100, b: 90 }
		],
		xkey: 'y',
		ykeys: ['a', 'b'],
		labels: ['Total Income', 'Total Outcome'],
		lineColors: ['#9a55ff','#da8cff'],
		lineWidth: '3px',
		barColors: ['#9a55ff','#da8cff'],
		resize: true,
		redraw: true
	});
	
	// Line Chart

	const monthNames = ["", "Jan", "Feb", "Mar", "Apr", "May", "Jun",
		"Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
	];

	var k = $(".hdnTotalLeadsByMonth").val();

	var l = k.split('-').map(function (item) {
		return parseInt(item, 10);
	});

	var m = $(".hdnTotalLeadsSuccessByMonth").val();

	var n = m.split('-').map(function (item) {
		return parseInt(item, 10);
	});
	var w = $(".hdnTotalLeadsNewByMonth").val();

	var x = w.split('-').map(function (item) {
		return parseInt(item, 10);
	});
	var y = $(".hdnTotalLeadsLostByMonth").val();

	var z = y.split('-').map(function (item) {
		return parseInt(item, 10);
	});
	Morris.Line({
		element: 'line-charts',
		data: [
			{ y: 1, a: l[0],b:x[0],c:n[0],d:z[0] },
			{ y: 2, a: l[1], b: x[1], c: n[1], d: z[1] },
			{ y: 3, a: l[2], b: x[2], c: n[2], d: z[2]},
			{ y: 4, a: l[3], b: x[3], c: n[3], d: z[3]},
			{ y: 5, a: l[4], b: x[4], c: n[4], d: z[4]},
			{ y: 6, a: l[5], b: x[5], c: n[5], d: z[5]},
			{ y: 7, a: l[6], b: x[6], c: n[6], d: z[6]},
			{ y: 8, a: l[7], b: x[7], c: n[7], d: z[7]},
			{ y: 9, a: l[8], b: x[8], c: n[8], d: z[8]},
			{ y: 10, a: l[9], b: x[9], c: n[9], d: z[9]},
			{ y: 11, a: l[10], b: x[10], c: n[10], d: z[10]},
			{ y: 12, a: l[11], b: x[11], c: n[11], d: z[11]}
		],
		xkey: 'y',
		parseTime: false,
		ykeys: ['a','b','c','d'],
		xLabelFormat: function (x) {
			var index = parseInt(x.src.y);
			return monthNames[index];
		},
		xLabels: "month",
		
		labels: ['Total Leads', 'New Leads','SuccessFully Converted','Close/Lose'],
		lineColors: ["#fe7096", "#9a55ff", "#3cba9f", "#e8c3b9"],
		lineWidth: '3px',
		resize: true,
		redraw: true,

	});
});



 