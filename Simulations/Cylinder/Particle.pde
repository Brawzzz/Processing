public class Particle{
  
  PVector acc;
  PVector speed;
  PVector pos;
  
  float r; 
  
  Particle(){
    
    speed = new PVector(0.f, 0.f);
    acc = new PVector(0.f, 0.f);  
    pos= new PVector(0.f, 0.f);
    
    r = 2;
  }
  
  public void set_acc(PVector acc){
    this.acc = acc;  
  }
  
  public void set_speed(PVector speed){
    this.speed = speed;  
  }
  
  public void set_pos(PVector pos){
    this.pos = pos;  
  }
  
  public void update(){
    
    speed.add(acc);
    pos.add(speed); 
  }  
  
  public void show(){
    
    color col = color(0, 0, 255);
    
    stroke(col);
    fill(col);
    ellipse(pos.x, pos.y, r*2, r*2);
  }  
}
