//your variable declarations here
private Spaceship bob;


private Star[] nightSky = new Star[200];
  public void setup() {
  //your code here
  bob = new Spaceship();
  size(500, 500);
  for (int i = 0; i<nightSky.length; i++) {
    nightSky[i] = new Star();
  }
}


public void draw() {
  //your code here
  background(0);
  for (int i = 0; i < nightSky.length; i++) 
  {
    nightSky[i].show();
  }
  bob.move();
  bob.show();
}


public void keyPressed(){
   if (key =='w'){
    bob.accelerate(0.5);
  }
  if (key=='a') {
    bob.turn(-10);
  }
  if (key=='d') {
    bob.turn(10);
  }
  if (key== 'e'){
      bob.hyperspace();
  }
}
