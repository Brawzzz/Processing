//========================= INI =========================//
float theta = PI;
float phi = PI;

//========================= CONSTANT =========================//
float g = 9.81f;

//========================= VARIABLES =========================//
float r0 = 10;
float r1 = 200.f;
float r2 = 250.f;

float m1 = 15.f;
float m2 = 25.f;
float m = m1 + m2;

float x0 = 0.f;
float y0 = 0.f;

float x1 = 0.f;
float y1 = 0.f;

float x2 = 0.f;
float y2 = 0.f;

float v0 = 0.0f;
float f = 0.001f;

float theta_v = 0.f;
float phi_v = 0.f;

float theta_a = 0.f;
float phi_a = 0.f;

float theta_v2 = 0.f;
float phi_v2 = 0.f;

PGraphics canvas;

//========================= CALCULUS VARIABLES =========================//
float A = 0.F;
float B = 0.F;
float C = 0.F;
float D = 0.F;
float E = 0.F;

//========================= MAIN =========================//
void setup(){
  size(1000, 1000, P3D);
  
  x0 = 0;
  y0 = 0;
  
  canvas = createGraphics(width, height);
  canvas.beginDraw();
  canvas.background(255);
  canvas.endDraw();
}

void draw(){
  
  background(255);
  image(canvas, 0, 0); //<>//
  
  strokeWeight(1);
  stroke(0);
  fill(0);
  
  translate(width/2 , 500);
    
  circle(x1, y1, 2 * m1);
  circle(x2, y2, 2 * m2);
  
  line(x0, y0, x1, y1); 
  line(x1, y1, x2, y2); //<>//
  
  //-------------------------------------//
  theta_v += theta_a;
  phi_v += phi_a;
  
  theta += theta_v;
  phi += phi_v;
  
  x1 = r1 * sin(theta);
  y1 = r1 * cos(theta);
  
  x2 = x1 + r2 * sin(phi);
  y2 = y1 + r2 * cos(phi);
  
  theta_v2 = theta_v * theta_v;
  phi_v2 = phi_v * phi_v;
  
  A = -g * (m + m1) * sin(theta);
  B = -m2 * g * sin(theta - 2 * phi);
  C = - 2 * sin(theta - phi) * m2 * (phi_v2 * r2 + theta_v2 * r1 * cos(theta - phi)) ;
  E = m + m1 - m2 * cos(2 * theta - 2 * phi);
  
  theta_a =  (A + B + C) / (r1 * E);
  
  A = 2 * sin(theta - phi);
  B = theta_v2 * r1 * m;
  C = m * g * cos(theta) ;
  D = phi_v2 * r2 * m2 * cos(theta - phi);
  
  phi_a = (A * (B + C + D)) / (r2 * E) ;
  
  theta_a -= f * theta_v;
  phi_a -= f * phi_v;
  
  canvas.beginDraw();
  canvas.translate(width/2 , 500);
  canvas.strokeWeight(4);
  canvas.point(x2, y2);
  canvas.endDraw();
    
  delay(50);
}
