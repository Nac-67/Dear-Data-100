Table waitingData;
int count;// Number of observations in my spreadsheet
WaitingMoment[] moments;
PFont myFont;
PFont simpleFont; // font for the hover panel and explanation
// use the waiting time to work out the circle size
float durationToSize(float minutes) {
return 10 + minutes * 0.5;
}

void setup() {
size(1000, 700);
myFont = createFont("Georgia", 18);
simpleFont = createFont("Arial", 14);
waitingData = loadTable("waitingData.csv", "header");

count = waitingData.getRowCount();

println("Total observations: " + count);
// make an array to store all my waiting moments
moments = new WaitingMoment[count];

// turn each row from the csv into an object
for (int i = 0; i < count; i++) {
  moments[i] = new WaitingMoment(waitingData.getRow(i));
}

println("Objects created: " + moments.length);
println(moments[0].waitingFor);
}

void draw() {
background(245);
textFont(myFont);
// Project title
fill(0);
textSize(30);
text("100 Moments of Waiting", 50, 70);
// A short introduction to my project
textSize(14);
text("I tracked the little waits in my day,", 50, 105);
text("from cooking rice to catching trains.", 50, 125);

// My six waiting categories
 fill(40, 42, 46);
 textSize(20);
 text("Things I wait for", 50, 185);

 textSize(16);
 text("Social", 78, 230);
 text("Food", 78, 265);
 text("Transport", 78, 300);
 text("Digital", 78, 335);
 text("University", 78, 370);
 text("Household", 78, 405);

 // Coloured dots to match the categories
 pushStyle();
 noStroke();

 fill(230, 120, 150);  // Social
 circle(58, 224, 12);

 fill(230, 150, 80);   // Food
 circle(58, 259, 12);

 fill(90, 170, 220);   // Transport
 circle(58, 294, 12);

 fill(230, 200, 90);   // Digital
 circle(58, 329, 12);

 fill(100, 190, 140);  // University
 circle(58, 364, 12);

 fill(170, 130, 210);  // Household
 circle(58, 399, 12);

 popStyle();

// Display the number of observations collected
textSize(18);
text("Data collected: " + count + "/100", 50, 450);

// explain what the circles mean
pushStyle(); // save my current text and colour settings
// use a simpler font for the waiting details
textFont(simpleFont);
fill(110);
textSize(13);
textAlign(CENTER);

text("Each circle = one waiting moment", 715, 610);
text("Bigger circle = longer wait", 715, 635);
text("Outline = active, no outline = passive", 715, 660);

popStyle(); // go back to my previous settings
  
// draw all 100 waits in a 10x10 grid
for (int i = 0; i < count; i++) {

    int col = i % 10;
    int row = i / 10;

    // work out where each circle goes
    float x = 465 + col * 50;
    float y = 105 + row * 49;

    moments[i].display(x, y);

    // check if my mouse is on this circle
    if (moments[i].isMouseOver(x, y)) {

      pushStyle();

      // outline the circle im hovering on
      noFill();
      stroke(40, 42, 46);
      strokeWeight(2);
      circle(x, y, durationToSize(moments[i].duration) + 8);

      // box for the waiting details
      fill(250, 249, 246);
      stroke(210);
      strokeWeight(1);
      rect(40, 480, 390, 150, 10);

      noStroke();
      fill(100);
      textSize(12);
      text("WAITING MOMENT", 55, 500);

      // show what i was waiting for
      fill(40, 42, 46);
      textSize(14);
      text(moments[i].waitingFor, 55, 506, 355, 34);

      // date, time and waiting duration
      textSize(13);
      text("Date: " + moments[i].date + "   Time: " + moments[i].time, 55, 552);
      text("Duration: " + moments[i].duration + " min   Type: " + moments[i].waitingType, 55, 571);
    
      // mood bar gets longer depending on my mood
      fill(40, 42, 46);
      text("Mood:", 55, 594);

      // background of the bar
      fill(230);
      rect(120, 584, 150, 12, 3);

      // longer bar means higher mood
      fill(100);
      rect(120, 584, moments[i].mood * 30, 12, 3);
    

      fill(40, 42, 46);
      text(moments[i].mood + "/5", 280, 594);

      // explain what the mood score means
      fill(110);
      textSize(11);
      text("1 = low mood        5 = high mood", 55, 618);

      popStyle();
    }
  }
}
