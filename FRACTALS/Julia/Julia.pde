//=============================
int n_iteration = 100;
int color_scale = 10;

double conv = 0.2;
double div = 100;
double size = 5.0; 

Complex center = new Complex();
Complex c = new Complex(0.285 , 0.01);

Complex begin = new Complex(-1.0 , 0.2);
Complex end = new Complex(1.0 , 0.2);

//=============================

double xmin = center.real - size / 2.0;
double xmax = center.real + size / 2.0;
double ymin = center.img - size / 2.0;
double ymax = center.img + size / 2.0;

boolean ok = true;

color white = color(255, 255, 255);
color black = color(0, 0, 0);

//========== COLORING MODE ==========//
void set_classic(double mod , double conv , double div , int i , int j, int k){
  
  float bright = map(k, 0, n_iteration, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright *= 1.5f;
  
  if ( mod <= conv ) {
    set(i, j, black);
  }
  else if ( mod >= div ) {
    set(i, j, color(bright));
  } 
  else {
    set(i, j, black);            
  }
}

void set_0(double mod , double conv , double div , int i , int j){ //<>//
  
  if ( mod < conv ) {
    int v = (int)( mod * n_iteration/ 255 );
    v *= 5;
    set (i, j, color(v, v, v));  
  }
  
  else if ( mod > div ) {
    set (i, j, color(255, 255, 255));
  } 
  
  else {
    set (i, j, color(255, 255, 255));
  }
}

void set_1(double mod , double conv , double div , int i , int j){ //<>//
   
   if ( mod < conv ) {
      int v = (int)(mod * n_iteration) * color_scale; 
      set (i , j , color(v, v , v));
   }
   else if ( mod > div ) {
      set (i , j , color(0, 0, 0));
  }
  else{
     int v = (int)(mod * n_iteration) * color_scale / 2;
     set (i , j , color(v, v, v));     
  } 
}

void set_2(double mod , double conv , double div , int i , int j, int k){
  
  float bright = map(k, 0, n_iteration, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright *= 1.5f;
  
  if ( mod <= conv ) {
    set(i, j, color(bright)); 
  }
  else if ( mod >= div ) {
    set(i, j, color(bright)); 
  } 
  else {
    set(i, j, black); 
  }
}

//========== MAIN ==========//
void setup() {
  size(1000, 1000);
  background(255, 255, 255);
  
  println(c.real + " i * " + c.img);
  
  center.real = 0.0;
  center.img = 0.0;
}

void draw() {
  
  if ( ! ok ) {
    return;
  }
  
  else if(ok){
    
    xmin = center.real - size / 2.0;
    xmax = center.real + size / 2.0;
    ymin = center.img - size / 2.0;
    ymax = center.img + size / 2.0;
   
    for (int i = 0 ; i < width ; i++) {
      double z_real = xmin + ( xmax - xmin ) * (double)i / width;
      
      for (int j = 0 ; j < height ; j++ ) {
        double z_img = ymin + ( ymax - ymin ) * (double)j / height;
        
        Complex z = new Complex(z_real,z_img);
       
        int k = 0;
        double mod = -1.;
      
        do {
          
          z = (z.mult(z)).add(c); 
          mod = z.mod();
          k++;
          
        } while ( ( k < n_iteration ) && ( mod > conv ) && ( mod < div ) );
        
        set_1(mod, conv, div, i, j);
        
      }  
    }
    ok = false; //<>//
  }
}

void mousePressed() {
   
  if ( mouseButton == LEFT ) {
    
    center.real = xmin + ( xmax - xmin ) * (double)mouseX / width;
    center.img = ymin + ( ymax - ymin ) * (double)mouseY / height;
    
    size *= 0.9;
    ok = true;
  }
  else if ( mouseButton == RIGHT ) {
     
    center.real = xmin + ( xmax - xmin ) * (double)mouseX / width;
    center.img = ymin + ( ymax - ymin ) * (double)mouseY / height;
    
    size *= 1.1;
    ok = true;
  }
}

void keyReleased() {
  
  if(key == 's' || key == 'S'){
    if(ok){
      ok = false;
    }
    else{
      ok = true;
    }
  }
  
  if((key == 'r')){
      println(c.real + " i * " + c.img);
      c.real += 0.15;
      ok = true;
  }
  
  if((key == 'R')){
      println(c.real + " i * " + c.img);
      c.real -= 0.15;
      ok = true;
  }
  
  if((key == 'i')){
      println(c.real + " i * " + c.img);
      c.img += 0.15;
      ok = true;
  }
  
  if((key == 'I')){
  
      println(c.real + " i * " + c.img);
      c.img -= 0.15;
      ok = true;
  }  
}

void keyPressed(){
  if(key == 's' || key == 'S'){
    
    int month = month();
    int day = day(); 
    int min = minute(); 
    int hour = hour(); 
    int sec = second();  
    
    save(month + "_" + day + "_" + hour + "_" + min + "_" + sec + ".jpg");
    
    println("save");
  }
}
