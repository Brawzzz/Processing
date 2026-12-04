//======================================
ArrayList <PVector> points = new ArrayList();
ArrayList <Point> mona_lisa = new ArrayList();

Point this_point = new Point();

PImage Mona_Lisa = new PImage();

int nmb_points           = 100;
int circle_size          = 10;
int dimensions_Mona_Lisa = Mona_Lisa.width * Mona_Lisa.height;

int month = 0;
int day   = 0; 
int min   = 0; 
int hour  = 0;

float k         = 50;

float dist_min  = 0;
float dist_max  = 0;

float c_min     = 0;
float c_max     = 255;

color white   = color(255,255,255);
color red     = color(255,0,0);
color green   = color(0,255,0);
color blue    = color(0,0,255);
color black   = color(0,0,0);

boolean ok         = true;
boolean save       = false;
boolean over_point = false;
boolean locked     = false;

StringList art_list = new StringList();
String image;

String art_file = "./ART/";

//======================================
void errase_points(PVector p , color c){
  fill(-c);
}

//======================================
float compute_distance(PVector p1, PVector p2){
  float distance = sqrt((p1.x - p2.x) * (p1.x  - p2.x) + (p1.y - p2.y) * (p1.y - p2.y));
  return distance;
}

//======================================
ArrayList <Point> place_random_points(){
  
  for(int i = 0 ; i < nmb_points ; i++){
    
    PVector p_ = new PVector();
    
    p_.x = random(0 , width);
    p_.y = random(0 , height);
    
    int index = (int)p_.x + (int)p_.y * width;
    color c = color(Mona_Lisa.pixels[index]);
    
    Point p = new Point(p_ , c);
    mona_lisa.add(p);
    
  }
  return mona_lisa;
}

//======================================
void make_voronoi(){
  
  dist_max = sqrt(width*width + height*height);
  // dist_max /= 2;
  
  for(int i = 0 ; i < width ; i++){
    
    for(int j = 0 ; j < height ; j++){
      
      Point this_point = new Point();
      
      PVector p_ij = new PVector(i , j);
      dist_min = dist_max;
 
      for(Point p : mona_lisa){
        
        float distance = compute_distance(p_ij , p.pvector);
        
        if(distance < dist_min){
          dist_min = distance;
          this_point = p;
        }
      }
      set(i , j , this_point.c);
    }
  } 
}

//======================================
void setup(){
  background(255);
}

//============================================================================//
void settings() {
  
  art_list.append("./images/Mona_Lisa.jpg"); // 0
  art_list.append("./images/Grande_Vague.jpg"); // 1
  art_list.append("./images/Le_Voyageur.jpg"); // 2
  art_list.append("./images/La_Liberté_guidant_le_peuple.jpg"); // 3
  art_list.append("./images/croco.jpg"); // 4
  art_list.append("./images/Daft_Punk_RAM.jpg"); // 5
  art_list.append("./images/Daft_Punk_Discovery.png"); // 6
  art_list.append("./images/lascaux_bull.jpg"); // 7
  art_list.append("./images/Lascaux_Cheval.jpg"); // 8
  art_list.append("./images/Mona_Lisa.png"); // 9
  art_list.append("./images/laura-lambda.jpg"); // 10
  
  Mona_Lisa = loadImage(art_list.get(10));
  Mona_Lisa.loadPixels();
  
  size(Mona_Lisa.width , Mona_Lisa.height);
}

void draw(){   //<>//
  
  if(ok){
    
    mona_lisa = place_random_points();
    
    save = true;
    
    month = month();
    day = day(); 
    min = minute(); 
    hour = hour();
  }
  
  long start = millis();
  make_voronoi();
  long end = millis();
  
  float time_stamp = (end - start)/1000.0;
    
  println(time_stamp + "seconds");
  // println("Iterations Done !");
  
  if(save){ 
    save(art_file + month + "_" + day + "_" + hour + "_" + min + ".jpg");
    save = false;
  }
  
  ok = false;

  for(Point p : mona_lisa){
    
    int index = (int)p.pvector.x + (int)p.pvector.y * width;
    color c   = color(Mona_Lisa.pixels[index]);
    p.set_color(c);
    
    p.show();
  }
  
}

//======================================
void mousePressed(){
  
  if(mouseButton == LEFT){
    
    PVector p_ = new PVector(mouseX , mouseY);
    
    int index = mouseX + mouseY * width;
    color c = color(Mona_Lisa.pixels[index]);
    
    Point p = new Point(p_ , c);
    mona_lisa.add(p);
    save = true;
  }
  
  else if(mouseButton == RIGHT){
    
    for(Point p : mona_lisa){
      
      float p_x = p.pvector.x;
      float p_y = p.pvector.y;

      if(mouseX > p_x - circle_size && mouseX < p_x + circle_size && mouseY > p_y - circle_size && mouseY < p_y + circle_size){
        
        over_point = true;  
        p.show();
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
}

//======================================
void mouseDragged() {
  if(locked){
    this_point.pvector.x = mouseX; 
    this_point.pvector.y = mouseY; 
  }
}

//======================================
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
  
  if(key == 'd' || key == 'D'){
    
    for(Point p : mona_lisa){
      errase_points(p.pvector , white);
    }
  }
}
