Table matchData;

BarChart barChart;
ScatterPlot scatterPlot;
PieChart pieChart;

int currentScreen = 1;

void setup() {

  size(1000, 600);

  matchData = loadTable(
    "Table_Tennis_Win_Loss.csv",
    "header"
  );

  barChart = new BarChart(matchData);
  scatterPlot = new ScatterPlot(matchData);
  pieChart = new PieChart(matchData);
} 

void draw() {

  background(255);

  if (currentScreen == 1) {
    barChart.display();
  }

  if (currentScreen == 2) {
    scatterPlot.display();
  }

  if (currentScreen == 3) {
    pieChart.display();
  }
}

void keyPressed() {

  if (key == '1') {
    currentScreen = 1;
  }

  if (key == '2') {
    currentScreen = 2;
  }

  if (key == '3') {
    currentScreen = 3;
  }
}

