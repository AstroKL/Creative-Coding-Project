Table matchData;

BarChart barChart;
PieChart pieChart;
ScatterPlot scatterPlot;
RankingChart rankingChart;
MoodPerformanceChart moodPerformanceChart;

int currentScreen = 1;

void setup() {
  size(1000, 600);

  matchData = loadTable(
    "Table_Tennis_Win_Loss.csv",
    "header"
  );

  if (matchData == null) {
    println("ERROR: CSV could not be loaded.");
    exit();
    return;
  }

  barChart = new BarChart(matchData);
  pieChart = new PieChart(matchData);
  scatterPlot = new ScatterPlot(matchData);
  rankingChart = new RankingChart(matchData);
  moodPerformanceChart = new MoodPerformanceChart(matchData);

  textAlign(CENTER);
}

void draw() {
  background(255);

  if (currentScreen == 1) {
    barChart.display();
  }

  if (currentScreen == 2) {
    pieChart.display();
  }

  if (currentScreen == 3) {
    scatterPlot.display();
  }

  if (currentScreen == 4) {
    rankingChart.display();
  }

  if (currentScreen == 5) {
    moodPerformanceChart.display();
  }

  fill(0);
  textAlign(CENTER);
  textSize(12);

  text(
    "1 = Bar | 2 = Pie | 3 = Scatter | 4 = Ranking | 5 = Mood Performance | ESC = Exit",
    width / 2,
    height - 8
  );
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

  if (key == '4') {
    currentScreen = 4;
  }

  if (key == '5') {
    currentScreen = 5;
  }
}