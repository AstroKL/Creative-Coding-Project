class RankingChart {

  Table data;

  ArrayList<String> opponents = new ArrayList<String>();
  ArrayList<Integer> wins = new ArrayList<Integer>();
  ArrayList<Integer> games = new ArrayList<Integer>();

  RankingChart(Table data) {
    this.data = data;
    processData();
    sortRankings();
  }

  void processData() {
    for (TableRow row : data.rows()) {

      String opponent = trim(row.getString("Opponent"));
      String result = trim(row.getString("Result"));

      int index = opponents.indexOf(opponent);

      if (index == -1) {
        opponents.add(opponent);
        wins.add(0);
        games.add(0);
        index = opponents.size() - 1;
      }

      games.set(index, games.get(index) + 1);

      if (result.equalsIgnoreCase("Win")) {
        wins.set(index, wins.get(index) + 1);
      }
    }
  }

  float getPercentage(int index) {
    return wins.get(index) * 100.0 / games.get(index);
  }

  void sortRankings() {
    for (int i = 0; i < opponents.size() - 1; i++) {
      for (int j = i + 1; j < opponents.size(); j++) {

        if (getPercentage(j) > getPercentage(i)) {
          swap(opponents, i, j);
          swap(wins, i, j);
          swap(games, i, j);
        }
      }
    }
  }

  void swap(ArrayList list, int first, int second) {
    Object temporary = list.get(first);
    list.set(first, list.get(second));
    list.set(second, temporary);
  }

  void display() {
    int left = 160;
    int right = width - 150;
    int top = 100;
    int bottom = height - 80;

    fill(0);
    textAlign(CENTER);
    textSize(24);

    text(
      "Opponent Ranking by Win Percentage",
      width / 2,
      40
    );

    stroke(0);
    line(left, top, left, bottom);
    line(left, bottom, right, bottom);

    for (int value = 0; value <= 100; value += 20) {
      float x = map(value, 0, 100, left, right);

      stroke(220);
      line(x, top, x, bottom);

      fill(0);
      textSize(12);
      text(value + "%", x, bottom + 20);
    }

    float rowHeight =
      (bottom - top) / (float) opponents.size();

    for (int i = 0; i < opponents.size(); i++) {

      float percentage = getPercentage(i);
      float y = top + i * rowHeight + 8;
      float barWidth = map(percentage, 0, 100, 0, right - left);

      noStroke();
      fill(52, 152, 219);

      rect(left, y, barWidth, rowHeight - 16);

      fill(0);
      textSize(14);
      textAlign(RIGHT);

      text(
        (i + 1) + ". " + opponents.get(i),
        left - 10,
        y + rowHeight / 2
      );

      textAlign(LEFT);

      text(
        nf(percentage, 0, 1) + "%",
        left + barWidth + 8,
        y + rowHeight / 2
      );
    }

    textAlign(CENTER);
  }
}