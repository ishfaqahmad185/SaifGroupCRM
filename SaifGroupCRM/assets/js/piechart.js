// Bar chart
//new Chart(document.getElementById("bar-chart"), {
//    type: 'bar',
//    data: {
//      labels: ["Total Admin", "Total HOD", "Total Normal User"],
//      datasets: [
//        {
//          label: "Projects",
//          backgroundColor: ["#fe7096", "#9a55ff","#e8c3b9"],
//              data: [parseInt($(".totaladmins").text()), parseInt($(".totalhods").text()), parseInt($(".totalusers").text())]
//        }
//      ]
//    },
//    options: {
//      legend: { display: false },
//      title: {
//        display: true,
//        text: '99 Marketing Teams Detail'
//      }
//    }
//});

/*pie chart*/

new Chart(document.getElementById("pie-chart"), {
    type: 'pie',
    data: {
        labels: ["Total Leads", "New Leads", "Lost Leads", "Success Leads"],
      datasets: [{
        label: "Leads Pie Chart",
          backgroundColor: ["#fe7096", "#9a55ff", "#3cba9f", "#e8c3b9"],
          data: [parseInt($(".mytotalLeads").text()),parseInt($(".mytotalnotcontacted").text()),parseInt($(".mytotalLostcontacted").text()),parseInt($(".mytotalLeadSuccess").text()),]
      }]
    },
    options: {
      title: {
        display: true,
        text: ''
      }
    }
});
new Chart(document.getElementById("bar-chart-horizontal"), {
    type: 'horizontalBar',
    data: {
        labels: ["Total Leads", "New Leads", "Lost Leads", "Success Leads"],
        datasets: [{
            label: "Leads Pie Chart",
            backgroundColor: ["#fe7096", "#9a55ff", "#3cba9f", "#e8c3b9"],
            data: [parseInt($(".mytotalLeads").text()), parseInt($(".mytotalnotcontacted").text()), parseInt($(".mytotalLostcontacted").text()), parseInt($(".mytotalLeadSuccess").text()), 0]
        }]
    },
    options: {
        legend: { display: true },
        title: {
            display: true,
            text: ''
        }
    }
});

new Chart(document.getElementById("pie-chart-activity"), {
    type: 'pie',
    data: {
        labels: ["Total Activity", "Today Activity", "Past Activity", "Upcomming Activity","Overdue Activity"],
        datasets: [{
            label: "Activity Pie Chart",
            backgroundColor: ["#fe7096", "#9a55ff", "#3cba9f", "#e8c3b9","#fea096"],
            data: [parseInt($(".totalActivity").text()), parseInt($(".totalTodayActivity").text()), parseInt($(".totalPastActivity").text()), parseInt($(".totalUpCommingActivity").text()), parseInt($(".totalOverDueActivity").text()), 0]
        }]
    },
    options: {
        title: {
            display: true,
            text: ''
        }
    }
});
new Chart(document.getElementById("bar-chart-horizontal-activity"), {
    type: 'horizontalBar',
    data: {
        labels: ["Total Activity", "Today Activity", "Past Activity", "Upcomming Activity", "Overdue Activity"],
        datasets: [{
            label: "Activity Pie Chart",
            backgroundColor: ["#fe7096", "#9a55ff", "#3cba9f", "#e8c3b9", "#fea096"],
            data: [parseInt($(".totalActivity").text()), parseInt($(".totalTodayActivity").text()), parseInt($(".totalPastActivity").text()), parseInt($(".totalUpCommingActivity").text()), parseInt($(".totalOverDueActivity").text()), 0]
        }]
    },
    options: {
        legend: { display: true },
        title: {
            display: true,
            text: ''
        }
    }
});

var c = $(".hdnTotalLeadsByMonth").val();

var d = c.split('-').map(function (item) {
    return parseInt(item, 10);
});

var e = $(".hdnTotalLeadsSuccessByMonth").val();

var f = e.split('-').map(function (item) {
    return parseInt(item, 10);
});
/*grouped bar chart*/
new Chart(document.getElementById("bar-chart-grouped"), {
    type: 'bar',
    data: {
      labels: ["Jan", "Feb", "Mar", "Apr","May","Jun","July","Aug","Sep","Oct","Nov","Dec"],
      datasets: [
        {
          label: "Total Leads In The Month",
          backgroundColor: "#fe7096",
              data: d
        }, {
          label: "Successfully Converted Leads",
          backgroundColor: "#9a55ff",
          data: f
        }
      ]
    },
    options: {
      title: {
        display: true,
        text: ''
      }
    }
});

/*mixed chart*/
new Chart(document.getElementById("mixed-chart"), {
    type: 'bar',
    data: {
      labels: ["Task 1", "Task 2", "Task 3", "Task 4"],
      datasets: [{
          label: "Completed",
          type: "line",
          borderColor: "#8e5ea2",
          data: [408,547,675,734],
          fill: false
        }, {
          label: "In progress",
          type: "line",
          borderColor: "#fe7096",
          data: [133,221,783,2478],
          fill: false
        }, {
          label: "completed",
          type: "bar",
          backgroundColor: "rgba(0,0,0,0.2)",
          data: [408,547,675,734],
        }, {
          label: "Started",
          type: "bar",
          backgroundColor: "rgba(0,0,0,0.2)",
          backgroundColorHover: "#fe7096",
          data: [133,221,783,2478]
        }
      ]
    },
    options: {
      title: {
        display: true,
        text: ''
      },
      legend: { display: false }
    }
});