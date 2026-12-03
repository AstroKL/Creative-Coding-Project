class BarChart {

  Table data;

  ArrayList<String> opponents;

  ArrayList<Integer> wins;

  ArrayList<Integer> losses;

  int maxValue = 0;

  BarChart(Table data) {

    this.data = data;

    opponents = new ArrayList<String>();
    wins = new ArrayList<Integer>();
    losses = new ArrayList<Integer>();

    countResults();
  }

  void countResults() {

    for (TableRow row : data.rows()) {

      String opponent =
        row.getString("Opponent");

      String result =
        row.getString("Result");

      int index =
        opponents.indexOf(opponent);

      if (index == -1) {

        opponents.add(opponent);

        wins.add(0);
        losses.add(0);

        index =
          opponents.size() - 1;
      }

      if (result.equals("Win")) {

        wins.set(index,
                 wins.get(index) + 1);

      } else {

        losses.set(index,
                   losses.get(index) + 1);
      }
    }

    for (int i = 0;
         i < opponents.size();
         i++) {

      if (wins.get(i) > maxValue) {
        maxValue = wins.get(i);
      }

      if (losses.get(i) > maxValue) {
        maxValue = losses.get(i);
      }
    }
  }

  void display() {

    fill(0);
    textSize(24);

    text("Wins vs Losses by Opponent",
         width/2,
         40);

    int chartBottom = 500;
    int chartTop = 100;

    stroke(0);

    line(80, chartBottom,
         900, chartBottom);

    line(80, chartTop,
         80, chartBottom);

    for (int i = 0;
         i <= maxValue;
         i++) {

      float y =
        map(i,
            0,
            maxValue,
            chartBottom,
            chartTop);

      stroke(220);

      line(80,
           y,
           900,
           y);

      fill(0);

      text(i,
           60,
           y + 5);
    }

    int groupWidth =
      (width - 200) /
      opponents.size();

    int barWidth = 25;

    for (int i = 0;
         i < opponents.size();
         i++) {

      int x =
        120 + i * groupWidth;

      float winHeight =
        map(
          wins.get(i),
          0,
          maxValue,
          0,
          chartBottom-chartTop
        );

      fill(0, 180, 0);

      rect(
        x,
        chartBottom-winHeight,
        barWidth,
        winHeight
      );

      float lossHeight =
        map(
          losses.get(i),
          0,
          maxValue,
          0,
          chartBottom-chartTop
        );

      fill(220, 50, 50);

      rect(
        x + 30,
        chartBottom-lossHeight,
        barWidth,
        lossHeight
      );

      fill(0);

      text(
        opponents.get(i),
        x + 15,
        chartBottom + 25
      );
    }

    fill(0, 180, 0);
    rect(700, 60, 20, 20);

    fill(0);
    text("Wins", 770, 75);

    fill(220, 50, 50);
    rect(700, 100, 20, 20);

    fill(0);
    text("Losses", 780, 115);
  }
}