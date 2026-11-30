public class Asteroid extends Floater{
  private double rot;
  public Asteroid(){
      corners=5;
      xCorners= new int[corners];
      yCorners= new int[corners];
      for(int i=0; i<corners; i++){
        xCorners[i]=(int)(myCenterX+ Math.random()*10);
        yCorners[i]=(int)(myCenterY+ Math.random()*10);
      }
      myColor=255;
      myCenterX=Math.random()*500;
      myCenterY=Math.random()*500;
      myPointDirection=Math.random()*360;
      myXspeed= Math.random()*7;
      myYspeed=myXspeed;
      rot= Math.random()*20;
  }
  public void move(){
    myCenterX=myCenterX+myXspeed*Math.cos(myPointDirection);
    myCenterY=myCenterY+myXspeed*Math.sin(myPointDirection);
  }
  
}
