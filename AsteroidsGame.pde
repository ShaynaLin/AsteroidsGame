// Variable declarations
private Spaceship bob;
private ArrayList<Asteroid> rocks;
private Star[] nightSky = new Star[200];


public void setup() {
  size(500, 500);
  bob = new Spaceship();
  rocks = new ArrayList<Asteroid>();
  for (int i = 0; i < 15; i++) {
    rocks.add(new Asteroid());
  }
  for (int i = 0; i < nightSky.length; i++) {
    nightSky[i] = new Star();
  }
}


public void draw() {
  background(0);
  for (int i = 0; i < nightSky.length; i++) {
  nightSky[i].show();
  }
  bob.move();
  bob.show();
  

  for (int i = 0; i < rocks.size(); i++)  {
    rocks.get(i).move();
    rocks.get(i).show();
    float d = dist((float)bob.getX(),(float)bob.getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
    if (d < 20) {
    rocks.remove(i);
    }
  }
}


public void keyPressed() {
  if (key == 'w') {
    bob.accelerate(0.5);
  }
  if (key == 'a') {
    bob.turn(-10);
  }
  if (key == 'd') {
    bob.turn(10);
  }
  if (key == 'e') {
    bob.hyperspace();
  }
}
