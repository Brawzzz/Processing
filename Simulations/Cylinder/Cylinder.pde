//========================= CONSTANT =========================//
float g = 9.81f;

public float r_cylinder = 50.f;
public float x_cylinder = 0.f;
public float y_cylinder = 0.f;

PVector V0 = new PVector(10, 0);

//========================= VARIABLES =========================//

float v0 = V0.x;
float nb_particles = 5000.f;

int nb_row = int(v0) * 16;
float step_row = 1.0f;

PVector acc = new PVector(1, 0);

 ArrayList <Particle> particles = new ArrayList();
//========================= CALCULUS VARIABLES =========================//

//========================= MAIN =========================//
void setup(){
  
  size(1200, 850, P3D);
  
}

void draw(){
  
  background(0);
  
  rotateX(PI);
  translate(width/2, -height/2);
  
  fill(255);
  circle(x_cylinder, y_cylinder, 2*r_cylinder);
  
  for(int i = nb_row/2 ; i > -nb_row/2 ; i--){
    
      Particle p = new Particle();
      p.pos = new PVector(-width/2, i * step_row);
      
      particles.add(p);
  }
    
  float x = 0.f;
  float y = 0.f;
  float r = 0.f;
  float theta = 0.f;
  
  float rand_x_offset = 0.f;
  float rand_y_offset = 0.f;
  float k_r = 0.f;
  
  PVector speed = new PVector();

  for(Particle p : particles){
    
      
    rand_x_offset = random(-2, 0.5);
    rand_y_offset = random(-3.5, 3.5);
    
    p.pos.x += rand_x_offset;
    p.pos.y += rand_y_offset;
    
    x = p.pos.x;
    y = p.pos.y;
    
    r = sqrt(x*x + y*y);
    theta = atan(y/x);
      
    if(r >= 2 * r_cylinder){
      p.set_speed(V0);
      p.update();
    }
    else{
      
      k_r = (r_cylinder * r_cylinder) / (r * r);
      
      speed.x = v0 * (1 - k_r);
      speed.y = v0 * (1 - k_r) * sin(-2*theta);
      
      p.set_speed(speed);
      p.update();
    }
    p.show(); 
  }
}
