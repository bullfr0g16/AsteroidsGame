private Star[] nightSky=new Star[200];
private Spaceship bob = new Spaceship();
private Asteroid[] veronica = new Asteroid [50];
public void setup() 
{
 size(500,500);
 for(int i=0; i<nightSky.length; i++){
    nightSky[i]=new Star();
  }
  for(int i=0; i<veronica.length; i++){
    veronica[i]=new Asteroid();
  }
}
public void draw() 
{
  
  background(0);
  for(int i=0; i<200; i++){
    nightSky[i].show();
  }
  for(int i=0; i<50; i++){
    strokeWeight(1);
    veronica[i].show();
    veronica[i].move();
  }
  strokeWeight(1);
  bob.show();
  bob.move();
}
public void keyPressed(){
  if(key=='h'){
    bob.HyperSpace();
  }
  if(key=='w'){
    bob.accelerate(4.0);
  }
  if(key=='d'){
    bob.turn(-20);
  }
  if(key=='a'){
    bob.turn(20);
  }
}
