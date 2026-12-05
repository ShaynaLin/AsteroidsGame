public class Spaceship extends Floater {
  
  
  public Spaceship() {
    corners = 3;
    xCorners = new int[]{-8, 16, -8, -2};
    yCorners = new int[]{-8, 0, 8, 0};
    myColor = color(255);
    myCenterX = 250;
    myCenterY = 250;
    myXspeed = 0;
    myYspeed = 0;
    myPointDirection = 0;
  }


  public void hyperspace() {
    myXspeed = 0;
    myYspeed = 0;
    myCenterX = Math.random()*400;
    myCenterY = Math.random()*400;
    myPointDirection = Math.random()*360;
  }


  public double getX() {return myCenterX; }
  public double getY() {return myCenterY; }
  public double getspeedX() {return myXspeed; }
  public double getspeedY() {return myYspeed; }
  public double getPointDirection() {return myPointDirection; }
}
