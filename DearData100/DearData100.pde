
Table waitingData;
int count;// Number of observations in my spreadsheet
WaitingMoment[] moments;

// A method that converts waiting time into circle size
float durationToSize(float minutes) {
return 10 + minutes * 0.5;
}

void setup() {
  size(800, 600);
  waitingData = loadTable("waitingData.csv", "header");

count = waitingData.getRowCount();

println("Total observations: " + count);
moments = new WaitingMoment[count];

for (int i = 0; i < count; i++) {
  moments[i] = new WaitingMoment(waitingData.getRow(i));
}

println("Objects created: " + moments.length);
println(moments[0].waitingFor);
}

void draw() {
  background(245);

  // Project title
  fill(0);
  textSize(30);
  text("100 Moments of Waiting", 50, 70);

  // My six waiting categories
  textSize(20);
  text("Things I wait for", 50, 150);

  textSize(16);
  text("Social", 50, 200);
  text("Food", 50, 235);
  text("Transport", 50, 270);
  text("Digital", 50, 305);
  text("University", 50, 340);
  text("Household", 50, 375);

  // Display the number of observations collected
  textSize(18);
  text("Data collected: " + count + "/100", 50, 450);

  // Explain the visualization
  textSize(14);
  text("Bigger circles = Longer waits", 50, 510);
  text("Different colours = Different categories", 50, 535);
  // Draw the first 6 waiting observations
// Draw all 100 waiting observations in a grid
for (int i = 0; i < count; i++) {
  int col = i % 10;
  int row = i / 10;

  float x = 330 + col * 46;
  float y = 105 + row * 49;

  moments[i].display(x, y);
}
}
