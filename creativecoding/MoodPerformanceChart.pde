class MoodPerformanceChart {

  Table data;

  ArrayList<String> moods = new ArrayList<String>();
  ArrayList<Integer> wins = new ArrayList<Integer>();
  ArrayList<Integer> games = new ArrayList<Integer>();

  MoodPerformanceChart(Table data) {
    this.data = data;
    processData();
  }

  void processData() {
    for (TableRow row : data.rows()) {

      String mood = trim(row.getString("Mood"));
      String result = trim(row.getString("Result"));

      int index = moods.indexOf(mood);

      if (index == -1) {
        moods.add(mood);
        wins.add(0);
        games.add(0);
        index = moods.size() - 1;
      }

      games.set(index, games.get(index) + 1);

      if (result.equalsIgnoreCase("Win")) {
        wins.set(index, wins.get(index) + 1);
      }
    }
  }

  float winPercentage(int index) {
    return wins.get(index) * 100.0 / games.get(index);
  }

  void display() {
    int left = 90;
    int right = width - 50;
    int top = 100;
    int bottom = height - 90;

    fill(0);
    textAlign(CENTER);
    textSize(24);

    text(
      "Win Percentage by Mood",
      width / 2,
      40
    );

    stroke(0);
    line(left, bottom, right, bottom);
    line(left, top, left, bottom);

    drawScale(left, right, top, bottom);
    drawBars(left, right, top, bottom);
  }

  void drawScale(int left, int right, int top, int bottom) {
    for (int percentage = 0; percentage <= 100; percentage += 20) {

      float y = map(
        percentage,
        0,
        100,
        bottom,
        top
      );

      stroke(220);
      line(left, y, right, y);

      fill(0);
      textSize(12);
      textAlign(RIGHT);
      text(percentage + "%", left - 10, y + 4);
    }

    textAlign(CENTER);
  }

  void drawBars(int left, int right, int top, int bottom) {
    float groupWidth = (right - left) / (float) moods.size();
    float barWidth = groupWidth * 0.55;

    for (int i = 0; i < moods.size(); i++) {

      float percentage = winPercentage(i);
      float barHeight = map(
        percentage,
        0,
        100,
        0,
        bottom - top
      );

      float x =
        left + i * groupWidth + (groupWidth - barWidth) / 2;

      fill(52, 152, 219);
      noStroke();

      rect(
        x,
        bottom - barHeight,
        barWidth,
        barHeight
      );

      fill(0);
      textAlign(CENTER);
      textSize(13);

      text(
        nf(percentage, 0, 1) + "%",
        x + barWidth / 2,
        bottom - barHeight - 8
      );

      text(
        moods.get(i),
        x + barWidth / 2,
        bottom + 20
      );

      textSize(11);

      text(
        wins.get(i) + "/" + games.get(i) + " wins",
        x + barWidth / 2,
        bottom + 38
      );
    }
  }
}