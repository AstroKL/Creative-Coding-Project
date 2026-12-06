class ScatterPlot {

  Table data;
  int[] pointsWon;
  int[] pointsLost;
  int maximumPoints = 1;

  ScatterPlot(Table data) {
    this.data = data;

    int matches = data.getRowCount();
    pointsWon = new int[matches];
    pointsLost = new int[matches];

    calculateTotals();
  }

  void calculateTotals() {
    int wonTotal = 0;
    int lostTotal = 0;
    int index = 0;

    for (TableRow row : data.rows()) {
      wonTotal += row.getInt("KrishScore");
      lostTotal += row.getInt("OpponentScore");

      pointsWon[index] = wonTotal;
      pointsLost[index] = lostTotal;

      maximumPoints = max(maximumPoints, wonTotal);
      maximumPoints = max(maximumPoints, lostTotal);

      index++;
    }
  }

  void display() {
    int left = 90;
    int right = width - 60;
    int top = 100;
    int bottom = height - 90;

    fill(0);
    textAlign(CENTER);
    textSize(24);
    text("Change in Total Points Won vs Lost", width / 2, 40);

    stroke(0);
    line(left, bottom, right, bottom);
    line(left, top, left, bottom);

    drawScales(left, right, top, bottom);
    drawPoints(pointsWon, color(40, 170, 80), left, right, top, bottom);
    drawPoints(pointsLost, color(220, 65, 65), left, right, top, bottom);
    drawLabels(left, right, top, bottom);
    drawLegend();
  }

  void drawScales(int left, int right, int top, int bottom) {

    for (int i = 0; i <= 10; i++) {
      float y = map(i, 0, 10, bottom, top);
      int value = round(map(i, 0, 10, 0, maximumPoints));

      stroke(220);
      line(left, y, right, y);

      fill(0);
      textSize(12);
      textAlign(RIGHT);
      text(value, left - 10, y + 4);
    }

    textAlign(CENTER);

    int matches = pointsWon.length;
    int interval = 5;

    for (int i = 0; i < matches; i += interval) {
      float x = map(i, 0, matches - 1, left, right);

      stroke(0);
      line(x, bottom, x, bottom + 5);

      fill(0);
      text(i + 1, x, bottom + 20);
    }

    if (matches > 0 && (matches - 1) % interval != 0) {
      text(matches, right, bottom + 20);
    }
  }

  void drawPoints(
    int[] values,
    color pointColour,
    int left,
    int right,
    int top,
    int bottom
  ) {
    stroke(pointColour);
    strokeWeight(2);
    fill(pointColour);

    for (int i = 0; i < values.length; i++) {
      float x = map(i, 0, values.length - 1, left, right);
      float y = map(values[i], 0, maximumPoints, bottom, top);

      ellipse(x, y, 8, 8);

      if (i > 0) {
        float oldX = map(i - 1, 0, values.length - 1, left, right);
        float oldY = map(values[i - 1], 0, maximumPoints, bottom, top);

        line(oldX, oldY, x, y);
      }
    }

    strokeWeight(1);
  }

  void drawLabels(int left, int right, int top, int bottom) {
    fill(0);
    textAlign(CENTER);
    textSize(15);

    text("Match Number", (left + right) / 2, height - 25);

    pushMatrix();
    translate(25, (top + bottom) / 2);
    rotate(-HALF_PI);
    text("Total Points", 0, 0);
    popMatrix();
  }

  void drawLegend() {
    noStroke();

    fill(40, 170, 80);
    ellipse(width - 285, 70, 12, 12);

    fill(0);
    textAlign(LEFT);
    textSize(14);
    text("Points won", width - 270, 75);

    fill(220, 65, 65);
    ellipse(width - 155, 70, 12, 12);

    fill(0);
    text("Points lost", width - 140, 75);

    textAlign(CENTER);
  }
}
