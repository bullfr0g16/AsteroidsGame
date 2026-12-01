public class Asteroid extends Floater{
  private double rot;
  public Asteroid(){
      corners=5;
      xCorners= new int[corners];
      myColor = 255;
      myCenterX=Math.random()*500;
      myCenterY=Math.random()*500;
      myPointDirection=0;
      myXspeed=0;
      myYspeed=0;
      myPointDirection=Math.random()*360;
      myXspeed= Math.random()*7;
      myYspeed=myXspeed;
      rot= Math.random()*80;
  }
  public void move(){
    
    myCenterX=myCenterX+myXspeed*Math.cos(myPointDirection);
    myCenterY=myCenterY+myYspeed*Math.sin(myPointDirection);
    myPointDirection= myPointDirection + rot;
  }

}
