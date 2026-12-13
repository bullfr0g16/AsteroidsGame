private Star[] nightSky=new Star[200];
private Spaceship bob = new Spaceship();
private ArrayList<Asteroid> veronica= new ArrayList<Asteroid>();
private ArrayList<Bullet> laser = new ArrayList<Bullet>();
public void setup() 
{
 size(500,500);
 for(int i=0; i<nightSky.length; i++){
    nightSky[i]=new Star();
  }
  for(int i=0; i<51; i++){
    veronica.add(new Asteroid());
  }
}
public void draw() 
{
  
  background(0);
  for(int i=0; i<200; i++){
    nightSky[i].show();
  }
  for(int i=veronica.size()-1; i>=0; i--){
    strokeWeight(1);
    veronica.get(i).show();
    veronica.get(i).move();
    if(dist((float)veronica.get(i).getCenterX(),(float)veronica.get(i).getCenterY(), (float)bob.myCenterX, (float)bob.myCenterY)<20)
      veronica.remove(i);
  }
  strokeWeight(1);
  bob.show();
  bob.move();
  stroke(0);
  fill(255);
  for(int i=laser.size()-1; i>=0; i--){
    laser.get(i).show();
    laser.get(i).move();
    for(int j=veronica.size()-1; j>=0; j--){
      if(dist((float)laser.get(i).getCenterX(),(float)laser.get(i).getCenterY(), (float)veronica.get(j).myCenterX, (float)veronica.get(j).myCenterY)<20){
        laser.remove(i);
        veronica.remove(j);
        break;
      }
    }
  }
  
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
  if(key=='s'){
    laser.add(new Bullet(bob));
  }
  
}
