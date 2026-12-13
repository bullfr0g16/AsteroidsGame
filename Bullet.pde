public class Bullet extends Floater{
  public Bullet(Spaceship theShip){
   myCenterX= theShip.getCenterX();
   myCenterY= theShip.getCenterY();
   myXspeed= theShip.getXspeed();
   myYspeed= theShip.getYspeed();
   myPointDirection= theShip.getPointDirection();
  }
  public void accelerate(){
    myXspeed+=6;
    myYspeed+=6;
  }
  public void show(){
    ellipse((float)myCenterX, (float)myCenterY, 5,5);
  }
  public double getCenterX(){return myCenterX;}
  public double getCenterY(){return myCenterY;}
}
