public class Bullet extends Floater {
  
  public Bullet(Spaceship theShip) {
    myColor = 255;
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getspeedX();
    myYspeed = theShip.getspeedY();
    myPointDirection = theShip.getPointDirection();
    accelerate(.6);
  }
  
  
   public double getX() {
    return myCenterX;
  }


  public double getY() {
    return myCenterY;
  }
  
  public void show(){
    ellipse((float)myCenterX-5, (float)myCenterY, 5, 5);
}
}








