
int count = 21;

void setup() {
  size(800, 600);
}

void draw() {
  background(245);

  fill(0);
  textSize(30);
  text("100 Moments of Waiting", 50, 70);

  textSize(20);
  text("Things I wait for", 50, 150);

  textSize(16);
  text("Girlfriend", 50, 200);
  text("Food", 50, 240);
  text("Bus or train", 50, 280);
  text("Games and software", 50, 320);
  text("University classes", 50, 360);

  textSize(18);
  text("Data collected: " + count + "/100", 50, 450);
}
