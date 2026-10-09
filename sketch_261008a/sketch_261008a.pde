float x, y;
float a, b;
int diameter;

void setup()
{
  size(500, 500);

  x = width/2;
  y = height/2;

  a = width/2;
  b = height/2;

  diameter = 50;
}

void draw()
{
  background(150);

  circle(x, y, diameter);
  circle(a, b, diameter);

  x = x + 1;
  y = y - 1;

  a = a + 1;
  b = b - 1;
}
