class ScatterPlot {

  Table data;

  ArrayList<Integer> cumulativeWon;
  ArrayList<Integer> cumulativeLost;

  int maxValue = 0;

  ScatterPlot(Table data) {

    this.data = data;

    cumulativeWon =
      new ArrayList<Integer>();

    cumulativeLost =
      new ArrayList<Integer>();

    calculateTotals();
  }

  void calculateTotals() {

    int runningWon = 0;
    int runningLost = 0;

    for (TableRow row : data.rows()) {

      runningWon +=
        row.getInt("KrishScore");

      runningLost +=
        row.getInt("OpponentScore");

      cumulativeWon.add(runningWon);
      cumulativeLost.add(runningLost);

      if (runningWon > maxValue) {
        maxValue = runningWon;
      }

      if (runningLost > maxValue) {
        maxValue = runningLost;
      }
    }
  }

  void display() {

    fill(0);
    textSize(24);

    text("Cumulative Points Won vs Lost",
         width/2,
         40);

    int left = 80;
    int right = 900;
    int top = 100;
    int bottom = 500;

    // Axes

    stroke(0);

    line(left,
         bottom,
         right,
         bottom);

    line(left,
         top,
         left,
         bottom);

    // Grid

    for (int i = 0;
         i <= 10;
         i++) {

      float y =
        map(i,
            0,
            10,
            bottom,
            top);

      stroke(220);

      line(left,
           y,
           right,
           y);

      fill(0);

      int label =
        round(
          map(i,
              0,
              10,
              0,
              maxValue)
        );

      text(label,
           50,
           y + 5);
    }

    // Green line = points won

    stroke(0, 180, 0);
    fill(0, 180, 0);

    for (int i = 0;
         i < cumulativeWon.size();
         i++) {

      float x =
        map(i,
            0,
            cumulativeWon.size() - 1,
            left,
            right);

      float y =
        map(cumulativeWon.get(i),
            0,
            maxValue,
            bottom,
            top);

      ellipse(x,
              y,
              8,
              8);

      if (i > 0) {

        float prevX =
          map(i - 1,
              0,
              cumulativeWon.size() - 1,
              left,
              right);

        float prevY =
          map(cumulativeWon.get(i - 1),
              0,
              maxValue,
              bottom,
              top);

        line(prevX,
             prevY,
             x,
             y);
      }
    }

    // Red line = points lost

    stroke(220, 50, 50);
    fill(220, 50, 50);

    for (int i = 0;
         i < cumulativeLost.size();
         i++) {

      float x =
        map(i,
            0,
            cumulativeLost.size() - 1,
            left,
            right);

      float y =
        map(cumulativeLost.get(i),
            0,
            maxValue,
            bottom,
            top);

      ellipse(x,
              y,
              8,
              8);

      if (i > 0) {

        float prevX =
          map(i - 1,
              0,
              cumulativeLost.size() - 1,
              left,
              right);

        float prevY =
          map(cumulativeLost.get(i - 1),
              0,
              maxValue,
              bottom,
              top);

        line(prevX,
             prevY,
             x,
             y);
      }
    }

    // Legend

    fill(0, 180, 0);
    ellipse(750, 70, 12, 12);

    fill(0);
    text("Points Won",
         840,
         75);

    fill(220, 50, 50);
    ellipse(750, 100, 12, 12);

    fill(0);
    text("Points Lost",
         840,
         105);

    // Labels

    textSize(16);

    text("Match Number",
         width/2,
         550);

    pushMatrix();

    translate(25,
              height/2);

    rotate(-HALF_PI);

    text("Cumulative Points",
         0,
         0);

    popMatrix();
  }
}