public class Asteroid extends Floater{
  private double rot;
  public Asteroid(){
      corners=5;
      xCorners= new int[corners];
      yCorners= new int[corners];
      for(int i=0; i<corners; i++){
        yCorners[i] = (int)((Math.random()*30)-15+myCenterY);
        xCorners[i] = (int)((Math.random()*30)-15+myCenterX);
      }
      myColor = 255;
      myCenterX=Math.random()*500;
      myCenterY=Math.random()*500;
      myPointDirection=0;
      myXspeed=0;
      myYspeed=0;
      myPointDirection=Math.random()*360;
      myXspeed= Math.random()*10;
      myYspeed=myXspeed;
      rot= Math.random()*5;
  }
  public void move(){
    
    myCenterX=myCenterX+myXspeed*Math.cos(myPointDirection);
    myCenterY=myCenterY+myYspeed*Math.sin(myPointDirection);
    myPointDirection= myPointDirection + rot;
  }

}
