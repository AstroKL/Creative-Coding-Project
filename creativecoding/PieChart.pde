class PieChart {

  Table data;

  ArrayList<String> moods;
  ArrayList<Integer> moodCounts;

  PieChart(Table data) {
    this.data = data;

    moods = new ArrayList<String>();
    moodCounts = new ArrayList<Integer>();

    countMoods();
  }

  void countMoods() {
    for (TableRow row : data.rows()) {

      String mood = trim(row.getString("Mood"));

      int index = moods.indexOf(mood);

      if (index == -1) {
        moods.add(mood);
        moodCounts.add(1);
      } else {
        int newCount = moodCounts.get(index) + 1;
        moodCounts.set(index, newCount);
      }
    }
  }

  void display() {
    fill(0);
    textAlign(CENTER);
    textSize(24);

    text(
      "Mood Distribution During Matches",
      width / 2,
      40
    );

    int total = 0;

    for (int i = 0; i < moodCounts.size(); i++) {
      total = total + moodCounts.get(i);
    }

    if (total == 0) {
      textSize(20);
      text("No mood data found", width / 2, height / 2);
      return;
    }

    color[] colours = {
      color(52, 152, 219),
      color(46, 204, 113),
      color(241, 196, 15),
      color(230, 126, 34),
      color(231, 76, 60),
      color(155, 89, 182),
      color(26, 188, 156),
      color(149, 165, 166)
    };

    float startAngle = 0;

    for (int i = 0; i < moods.size(); i++) {

      float proportion =
        (float) moodCounts.get(i) / total;

      float sliceAngle =
        proportion * TWO_PI;

      fill(colours[i % colours.length]);
      stroke(255);
      strokeWeight(2);

      arc(
        width / 2 - 120,
        height / 2,
        330,
        330,
        startAngle,
        startAngle + sliceAngle,
        PIE
      );

      startAngle = startAngle + sliceAngle;
    }

    strokeWeight(1);

    drawLegend(colours, total);
  }

  void drawLegend(color[] colours, int total) {
    int legendX = 680;
    int legendY = 130;

    textAlign(LEFT);
    textSize(15);

    for (int i = 0; i < moods.size(); i++) {

      fill(colours[i % colours.length]);
      noStroke();

      rect(
        legendX,
        legendY + i * 42,
        20,
        20
      );

      float percentage =
        ((float) moodCounts.get(i) / total) * 100;

      fill(0);

      text(
        moods.get(i)
        + ": "
        + moodCounts.get(i)
        + " ("
        + nf(percentage, 0, 1)
        + "%)",
        legendX + 30,
        legendY + 15 + i * 42
      );
    }

    textAlign(CENTER);
  }
}