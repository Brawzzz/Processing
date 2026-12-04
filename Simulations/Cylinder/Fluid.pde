class Fluid{
  
    float Re;
    float Kn;
    float viscosity;
    
    PVector constraints;
    
    ArrayList <Particle> fluid;
    
      
  Fluid(){
    
    Re = 10000;
    Kn = 0.001;
    viscosity = 0.f;
    
    fluid = new ArrayList();
    
  }
  
  public void set_fluid(float nb_particle, float x0, float y0){
    
    Particle p = null;
    PVector pos = null;
    
    for(int i = 0 ; i < nb_particle ; i++){
      
      pos = new PVector(x0, y0);
      p = new Particle();
      
      p.set_pos(pos);
      this.fluid.add(p);
    }
  }
  
   public void update_fluid(PVector V0){ //<>//
    
    float x = 0.f;
    float y = 0.f;
    float r = 0.f;
    float theta = 0.f;
    
    float v0 = V0.x;
    
    PVector speed = new PVector();

    for(Particle p : this.fluid){
      
      x = p.pos.x;
      y = p.pos.y;
      
      r = sqrt(x*x + y*y);
      theta = atan(y/x);
        
      if(r >= 3 * r_cylinder){
        p.set_speed(V0);
        p.update();
      }
      else{
        
        float k_r = (r_cylinder * r_cylinder) / (r * r);
        
        speed.x = v0 * (1 - k_r);
        speed.y = v0 * (1 - k_r) * sin(-2*theta);
        
        p.set_speed(speed);
        p.update();
      }
    }
  }
  
  public void show(){
    
    for(Particle p : this.fluid){
      p.show();
    }
  }
  
}
