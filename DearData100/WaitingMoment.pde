
class WaitingMoment {

  String date;
  String time;
  String waitingFor;
  String category;
  float duration;
  String waitingType;
  int mood;

  WaitingMoment(TableRow row) {
    date = row.getString("Date");
    time = row.getString("Time");
    waitingFor = row.getString("Waiting For");
    category = row.getString("Category");
    duration = row.getFloat("Duration (min)");
    waitingType = row.getString("Waiting Type");
    mood = row.getInt("Mood (1-5)");
  }
void display(float x, float y) {
  noStroke();
if (category.equals("Food")) {
  fill(230, 150, 80);
} else if (category.equals("Household")) {
  fill(170, 130, 210);
} else if (category.equals("Social")) {
  fill(230, 120, 150);
} else if (category.equals("Transport")) {
  fill(90, 170, 220);
} else if (category.equals("Digital")) {
  fill(230, 200, 90);
} else if (category.equals("University")) {
  fill(100, 190, 140);
}

    // active waits have a border, passive ones dont
    if (waitingType.equals("active")) {
      stroke(60);
      strokeWeight(1.5);
    } else {
      noStroke();
    }

    circle(x, y, durationToSize(duration));
    noStroke();
  }
  
boolean isMouseOver(float x, float y) {
  float radius = durationToSize(duration) / 2;
  return dist(mouseX, mouseY, x, y) < radius;
}

}
