
int count = 86;  // Number of observations in my spreadsheet

void setup() {
  size(800, 600);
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

  // Two waiting durations from my spreadsheet
  float foodWait = 18;
  float householdWait = 36;

  // Food waiting moment
  noStroke();
  fill(230, 150, 80);
  circle(540, 250, durationToSize(foodWait));

  // Household waiting moment
  fill(170, 130, 210);
  circle(680, 250, durationToSize(householdWait));

  // Labels for the circles
  fill(0);
  textSize(14);
  text("Food: 18 min", 495, 320);
  text("Household: 36 min", 615, 330);

  // Explain the visualization
  textSize(14);
  text("Bigger circles = Longer waits", 450, 390);
  text("Different colours = Different categories", 450, 415);
}

// A method that converts waiting time into circle size
float durationToSize(float minutes) {
  return 15 + minutes * 2;
}
