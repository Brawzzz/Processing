int cX = 0;
int cY = 0;
int offset = 0;

float timeStep = 0.05;

float diffusion = 0.f;
float viscosity = 0.00001f;

float t = 0.f;
float offsetT = 100.f;

float densityMin = 1500;
float densityMax = 5000;

float angle = 0.f;
PVector v = new PVector();

Fluid fluid;

void settings(){
    size(N * Scale, N * Scale);  
}

void setup(){
  fluid = new Fluid(timeStep, diffusion, viscosity);
}

void draw(){
  background(0);
 
  cX = int(0.5 * width/Scale);
  cY = int(0.5 * height/Scale);
  offset = 2;
  
  fluid.AddDensity(cX, cY, random(densityMin, densityMax));
  
  fluid.AddDensity(cX-offset, cY, random(densityMin, densityMax));
  fluid.AddDensity(cX+offset, cY, random(densityMin, densityMax));
  fluid.AddDensity(cX, cY-offset, random(densityMin, densityMax));
  fluid.AddDensity(cX, cY+offset, random(densityMin, densityMax));
  
  angle = noise(t) * TWO_PI;
  v = PVector.fromAngle(angle);
  v.mult(0.5);
  t += 1/offsetT;

  fluid.AddVelocity(cX, cY, v.x, v.y);
  
  fluid.Step(); //<>//
  fluid.render();
  fluid.fade();
}

void mouseDragged(){ 
  
  if( mouseButton == LEFT){
      
    fluid.AddDensity(mouseX/Scale, mouseY/Scale, 300);

    float amountX = (mouseX - pmouseX)/Scale;
    float amountY = (mouseY - pmouseY)/Scale;

    fluid.AddVelocity(mouseX/Scale, mouseY/Scale, amountX, amountY);
  }
  else if( mouseButton == RIGHT){
    
    float amountX = (mouseX - pmouseX)/Scale;
    float amountY = (mouseY - pmouseY)/Scale;

    fluid.AddVelocity(mouseX/Scale, mouseY/Scale, amountX, amountY);
  }
}
