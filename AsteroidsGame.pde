// Variable declarations
private ArrayList<Asteroid> rocks;
private ArrayList<Bullet> shots = new ArrayList<Bullet>();
private Spaceship bob;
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
  
  
  for (int i = 0; i < shots.size(); i++) {
  shots.get(i).move();
  shots.get(i).show();
  }


  for (int i = 0; i < rocks.size(); i++)  {
    rocks.get(i).move();
    rocks.get(i).show();
  float dShip = dist((float)bob.getX(), (float)bob.getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
    if (dShip < 20) {
      rocks.remove(i);
    }
    
    for (int j = 0; j < shots.size(); j++) {
      float dBullet = dist((float)shots.get(j).getX(), (float)shots.get(j).getY(), (float)rocks.get(i).getX(), (float)rocks.get(i).getY());
      if (dBullet < 20) {
        rocks.remove(i);
        shots.remove(j);
        break;
    
    
    }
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
  if(key == ' '){
    shots.add(new Bullet(bob));
  }
}
