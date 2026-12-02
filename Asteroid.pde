public class Asteroid extends Floater {
  private double rotSpeed;


  public Asteroid() {
    corners = 6;
    xCorners = new int[]{-11,7,13, 6, -11, -5};
    yCorners = new int[]{-8, -8, 0, 10, 8, 0};
    myColor = color(150);
    myCenterX = Math.random()*500;
    myCenterY = Math.random()*500;
    myXspeed = (Math.random()*4) - 2;
    myYspeed = (Math.random()*4) - 2;
    rotSpeed = (Math.random()*6) - 3;
    myPointDirection = Math.random() * 360;
    rotSpeed = (Math.random() * 6) - 3;
  }


  public void move() {
    turn(rotSpeed);
    super.move();
  }


  public double getX() {
    return myCenterX;
  }


  public double getY() {
    return myCenterY;
  }
}
