public class Asteroid extends Floater{
  private double rot;
  private double myMove;
  public Asteroid(){
      corners=5;
      xCorners= new int[corners];
      yCorners= new int[corners];
      for(int i=0; i<corners; i++){
        yCorners[i] = (int)(Math.random()*30)-15;
        xCorners[i] = (int)(Math.random()*30)-15;
      }
      myColor = 170;
      myCenterX=Math.random()*500;
      myCenterY=Math.random()*500;
      myPointDirection=0;
      myXspeed=0;
      myYspeed=0;
      myPointDirection=Math.random()*2*Math.PI;
      myMove=Math.random()*2*Math.PI;
      myXspeed= Math.random()*10;
      myYspeed=myXspeed;
      rot= Math.random()*5;
  }
  public void move(){
    myPointDirection= myPointDirection + rot;
    myCenterX=myCenterX+myXspeed*Math.cos(myMove);
    myCenterY=myCenterY+myYspeed*Math.sin(myMove);
    if(myCenterX >500)
    {     
      myCenterX = 0;    
    }    
    else if (myCenterX<0)
    {     
      myCenterX = 500;    
    }    
    if(myCenterY >500)
    {    
      myCenterY = 0;    
    } 
    
    else if (myCenterY < 0)
    {     
      myCenterY = 500;
  }

}
public double getCenterX(){return myCenterX;}
public double getCenterY(){return myCenterY;}
}
