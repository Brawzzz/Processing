//======================================
// The closer the pixels are to a point, 
// the darker they are
//======================================
int[] sign_table = new int[2];

ArrayList <PVector> points = new ArrayList();

PVector this_point = new PVector();

int nmb_points = 10;
int circle_size = 10;
int sign = 0;

int index1 = 0;
int index2 = 0;

float k = 50;

float dist_min = 0.f;
float dist_max = 0f;

float c_min = 0.f;
float c_max = 255.f;

float t = 0.f;
float offsetT = 100.f;

float angle = 0.f;
PVector v = new PVector();

color c = color(255,255,255);

boolean ok = true;
boolean over_point = false;
boolean locked = false;

//======================================
int one_m_one() {
  return random(1) < 0.5 ? 1 : -1;
}

//======================================
void show_points(PVector p , color c1 , color c2 ){
  stroke(c2);
  fill(c1);
  circle(p.x , p.y , circle_size);
}

//======================================
float compute_distance(PVector p1, PVector p2){
  float distance = sqrt((p1.x - p2.x) * (p1.x  - p2.x) + (p1.y - p2.y) * (p1.y - p2.y));
  return distance;
}

//======================================
ArrayList <PVector> place_random_points(){
  
  for(int i = 0 ; i < nmb_points ; i++){
    
    PVector p = new PVector();
    
    p.x = random(0 , width);
    p.y = random(0 , height);
   
    points.add(p);
    
  }
  return points;
}

//======================================
void make_voronoi(){
  
  dist_max = sqrt(width * width + height * height);
  dist_max /= 2;
  
  for(int i = 0 ; i < width ; i++){
    for(int j = 0 ; j < height ; j++){
      
      PVector p_ij = new PVector(i , j);
      dist_min = dist_max;
 
      for(PVector p : points){
        float distance = compute_distance(p_ij , p);
        if(distance < dist_min){
          dist_min = distance;
        }
      }
      
      float r = dist_min / dist_max;
      float level = c_min + ((c_max - c_min) * (r)); 
  
      set(i, j, color(level));
    
    }
  }

  for(PVector p : points){
    show_points(p, c, c); 
  } 
}

//======================================
void move_voronoi(int index, float time){
  
  angle = noise(time) * TWO_PI;
  v = PVector.fromAngle(angle);
  v.mult(1.5);
  
  points.get(index).x += v.x;
  points.get(index).y += v.y;
  
  points.get(index).x = constrain(points.get(index).x, 0, width);
  points.get(index).y = constrain(points.get(index).y, 0, height);
}

//======================================
void setup(){
  
  size(800,800);
  background(255);
  
  points = place_random_points();
  sign_table[0] = 1;
  sign_table [1] = -1;

  index1 = (int)random(0, points.size()-1); 
  index2 = (int)random(0, points.size()-1); 
  
  if(index1 == index2 && index2 < points.size()-1){
    index2++;
  }
  else if(index1 == index2 && index2 == points.size()-1){
    index2--;
  }

}

//======================================
void draw(){
  background(255);
 
  make_voronoi();
  
  // move_voronoi(index1, t);
  // t += 1/offsetT;
  // move_voronoi(index2, t);
  // t += 1/offsetT;
}

//============================================================================
void mousePressed(){
  
  if(mouseButton == LEFT){
    
    for(PVector p : points){
      if(mouseX > p.x - circle_size && mouseX < p.x + circle_size && mouseY > p.y - circle_size && mouseY < p.y + circle_size){
        over_point = true;  
        show_points(p, color(255), color(255, 0, 0));
        this_point = p; 
      } 
    }
    
    if(over_point){ 
      locked = true; 
    } 
    else{
      locked = false;
    }
  }
  
  else if(mouseButton == RIGHT){
   PVector p = new PVector(mouseX , mouseY);
   points.add(p);
  }
}

void mouseDragged() {
  if(locked){
    this_point.x = mouseX; 
    this_point.y = mouseY; 
  }
}

void mouseReleased() {
  locked = false;
}

//======================================
void keyPressed(){
  if(key == 's' || key == 'S'){
    
    int month = month();
    int day = day(); 
    int min = minute(); 
    int hour = hour(); 
    
    save(month + "_" + day + "_" + hour + "_" + min + ".jpg");
    
    println("save");
  }
}
