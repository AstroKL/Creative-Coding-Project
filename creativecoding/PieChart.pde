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
 
String mood =
row.getString("Mood");
 
int index =
moods.indexOf(mood);
 
if (index == -1) {
 
moods.add(mood);
moodCounts.add(1);
 
} else {
 
moodCounts.set(
index,
moodCounts.get(index) + 1
);
}
}
}
 
void display() {
 
fill(0);
textSize(24);
 
text("Mood Distribution During Matches",
width/2,
40);
 
int total = 0;
 
for (int count : moodCounts) {
total += count;
}
 
color[] colours = {
color(52,152,219),
color(46,204,113),
color(241,196,15),
color(230,126,34),
color(231,76,60),
color(155,89,182),
color(26,188,156),
color(149,165,166)
};
 
float startAngle = 0;
 
for (int i = 0;
i < moods.size();
i++) {
 
float sliceAngle =
map(
moodCounts.get(i),
0,
total,
0,
TWO_PI
);
 
fill(
colours[
i % colours.length
]
);
 
arc(
width/2 - 100,
height/2,
300,
300,
startAngle,
startAngle + sliceAngle,
PIE
);
 
startAngle += sliceAngle;
}
 
// Legend
 
textSize(16);
 
for (int i = 0;
i < moods.size();
i++) {
 
fill(
colours[
i % colours.length
]
);
 
rect(
700,
120 + i * 35,
20,
20
);
 
fill(0);
 
text(
moods.get(i)
+ " ("
+ moodCounts.get(i)
+ ")",
820,
135 + i * 35
);
}
}
}
Why this version is better

Old version ❌

Java
String[] moods =
{
"Focused",
"Confident",
"Relaxed",
"Tired",
"Nervous",
"Annoyed"
};