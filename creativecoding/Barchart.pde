class BarChart {

  Table data;

  ArrayList<String> opponents;
  ArrayList<Integer> wins;
  ArrayList<Integer> losses;

  int maxValue = 1;

  BarChart(Table data) {
    this.data = data;

    opponents = new ArrayList<String>();
    wins = new ArrayList<Integer>();
    losses = new ArrayList<Integer>();

    countResults();
  }

  void countResults() {
    for (TableRow row : data.rows()) {

      String opponent = trim(row.getString("Opponent"));
      String result = trim(row.getString("Result"));

      int index = opponents.indexOf(opponent);

      if (index == -1) {
        opponents.add(opponent);
        wins.add(0);
        losses.add(0);

        index = opponents.size() - 1;
      }

      if (result.equalsIgnoreCase("Win")) {
        int newTotal = wins.get(index) + 1;
        wins.set(index, newTotal);

        if (newTotal > maxValue) {
          maxValue = newTotal;
        }
      } else if (result.equalsIgnoreCase("Loss")) {
        int newTotal = losses.get(index) + 1;
        losses.set(index, newTotal);

        if (newTotal > maxValue) {
          maxValue = newTotal;
        }
      }
    }
  }

  void display() {
    int chartLeft = 90;
    int chartRight = width - 50;
    int chartTop = 110;
    int chartBottom = height - 90;

    drawTitle();
    drawAxes(chartLeft, chartRight, chartTop, chartBottom);
    drawYAxis(chartLeft, chartRight, chartTop, chartBottom);
    drawBars(chartLeft, chartRight, chartTop, chartBottom);
    drawLegend();
  }

  void drawTitle() {
    fill(0);
    textAlign(CENTER);
    textSize(24);

    text(
      "Wins and Losses by Opponent",
      width / 2,
      40
    );
  }

  void drawAxes(
    int left,
    int right,
    int top,
    int bottom
  ) {
    stroke(0);
    strokeWeight(2);

    line(left, bottom, right, bottom);
    line(left, top, left, bottom);

    strokeWeight(1);

    fill(0);
    textAlign(CENTER);
    textSize(15);

    text(
      "Opponent",
      (left + right) / 2,
      height - 25
    );

    pushMatrix();

    translate(25, (top + bottom) / 2);
    rotate(-HALF_PI);

    text("Number of matches", 0, 0);

    popMatrix();
  }

  void drawYAxis(
    int left,
    int right,
    int top,
    int bottom
  ) {
    textSize(12);

    for (int value = 0; value <= maxValue; value++) {
      float y = map(
        value,
        0,
        maxValue,
        bottom,
        top
      );

      stroke(220);
      line(left, y, right, y);

      fill(0);
      text(value, left - 20, y + 4);
    }
  }

  void drawBars(
    int left,
    int right,
    int top,
    int bottom
  ) {
    if (opponents.size() == 0) {
      fill(0);
      textSize(20);
      text("No match data found", width / 2, height / 2);
      return;
    }

    float chartWidth = right - left;
    float groupWidth = chartWidth / opponents.size();
    float barWidth = groupWidth * 0.28;

    barWidth = constrain(barWidth, 8, 35);

    for (int i = 0; i < opponents.size(); i++) {

      float centre =
        left + groupWidth * i + groupWidth / 2;

      float winX = centre - barWidth - 3;
      float lossX = centre + 3;

      float winHeight = map(
        wins.get(i),
        0,
        maxValue,
        0,
        bottom - top
      );

      float lossHeight = map(
        losses.get(i),
        0,
        maxValue,
        0,
        bottom - top
      );

      noStroke();

      fill(40, 170, 80);

      rect(
        winX,
        bottom - winHeight,
        barWidth,
        winHeight
      );

      fill(220, 65, 65);

      rect(
        lossX,
        bottom - lossHeight,
        barWidth,
        lossHeight
      );

      fill(0);
      textAlign(CENTER);
      textSize(12);

      text(
        wins.get(i),
        winX + barWidth / 2,
        bottom - winHeight - 8
      );

      text(
        losses.get(i),
        lossX + barWidth / 2,
        bottom - lossHeight - 8
      );

      textSize(14);

      text(
        opponents.get(i),
        centre,
        bottom + 22
      );
    }
  }

  void drawLegend() {
    int legendY = 62;

    noStroke();

    fill(40, 170, 80);
    rect(width - 260, legendY, 18, 18);

    fill(0);
    textAlign(LEFT);
    textSize(14);
    text("Wins", width - 235, legendY + 14);

    fill(220, 65, 65);
    rect(width - 160, legendY, 18, 18);

    fill(0);
    text("Losses", width - 135, legendY + 14);

    textAlign(CENTER);
  }
}