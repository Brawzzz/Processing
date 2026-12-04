//========== PARAMETERS ============// //<>//
String render_file_path = "./RENDER/";
String render_file = "mandelbrot_fractals";
String render_extension = ".png";

String coloring_mod = "!classic"; 

int order = 3;

int n_iteration = 0;
int iteration_max = 100;
int render_iteration_max = 500;

int mandelbrot_width = 0;
int mandelbrot_height = 0;

double conv = 0.10f;
double div = 40.0f;
double size = 2.0f; 

boolean grow = false;

int v_min = 0;
int v_max = 255;
int color_scale = 10;

Complex center = new Complex();
Complex top_right_corner = new Complex(width/2, height/2);
//=============================//

double xmin; 
double xmax; 
double ymin; 
double ymax;
double zmin; 
double zmax;

boolean launch = true;
boolean run = true;
boolean stop = false;
boolean render = false;

color white = color(255, 255, 255);
color black = color(0, 0, 0);

PGraphics mandelbrot;

//========== COLORING MODE ==========//
void set_classic(double mod , double conv , double div , int i , int j, int k){
  
  float bright = map(k, 0, iteration_max, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright *= 1.5f;
  
  if ( mod <= conv ) {
    set(i, j, color(0));
  }
  else if ( mod >= div ) {
    set(i, j, color(bright, 0, 0));
  } 
  else {
    set(i, j, black);            
  }
}

void Pgraph_set_classic(double mod , double conv , double div , int i , int j, int k, PGraphics mandelbrot){
  
  float bright = map(k, 0, iteration_max, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright *= 1.5f;
  
  if ( mod <= conv ) {
    mandelbrot.set(i, j, color(bright));
  }
  else if ( mod >= div ) {
    mandelbrot.set(i, j, color(bright));
  } 
  else {
    mandelbrot.set(i, j, black);            
  }
}

void set_1(double mod , double conv , double div , int i , int j){
  
  float bright = map((float)(mod * iteration_max), 0 , 100*iteration_max, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright /= (float)mod;
  
  if ( mod < conv ) {
    set (i, j, color(bright, bright, bright));
  }
  else if ( mod > div ) {
      set (i, j, black);
  }
  else{
     set (i, j, color(bright, bright, bright));     
  } 
}

void Pgraph_set_1(double mod , double conv , double div , int i , int j, PGraphics mandelbrot){
  
  float bright = map((float)(mod * iteration_max), 0 , 100*iteration_max, 0, 1);
  bright = map(sqrt(bright), 0, 1, 0, 255);
  bright /= (float)mod;
  
  if ( mod < conv ) {
    mandelbrot.set (i, j, color(bright, bright, bright));
  }
  else if ( mod > div ) {
    mandelbrot.set (i, j, color(bright));
  }
  else{
    mandelbrot.set (i, j, color(bright, bright, bright));     
  } 
}

void set_2(double mod , double conv , double div , int i , int j){
   
   if ( mod < conv ) {
      int v = (int)(mod * iteration_max) * color_scale; 
      set (i , j , color(v, v , v));
   }
   else if ( mod > div ) {
      set (i , j , color(0, 0, 0));
  }
  else{
     int v = (int)(mod * iteration_max) * color_scale / 4;
     set (i , j , color(v, v, v));     
  } 
}

//========== MAIN ==========//
void setup() {
  size(850, 850, P2D);
  background(0);
  
  mandelbrot_width = width;
  mandelbrot_height = height;
  mandelbrot = createGraphics(mandelbrot_width , mandelbrot_height , P2D);
  
  center.real = -1.5;
  center.img = -0.12;
}

void draw() {
  
  if(!render && !stop){
    
    if (!launch) {
      return;
    }
    
    xmin = center.real - size / 2.0;
    xmax = center.real + size / 2.0;
    ymin = center.img - size / 2.0;
    ymax = center.img + size / 2.0;
  
    Complex z = new Complex();
    Complex c = new Complex();
    
    if(grow == true){
      
      if(run == true){
        n_iteration += 1;
      }
    
      for (int i = 0; i < width; i++) {
        double x = xmin + ( xmax - xmin ) * (double)i / width;
    
        for (int j = 0; j < height; j++ ) {
          double y = ymin + ( ymax - ymin ) * (double)j / height;
    
          z.real = 0.0;
          z.img = 0.0;
    
          c.real = x;
          c.img = y;
    
          int k = 0;
          double mod = 1.0;
    
          do {
            z = z.mult(z).add(c);
            mod = z.mod();   
            k++;
          } while (( k < n_iteration ) && ( mod > conv ) && ( mod < div ));
          
          if(coloring_mod == "classic"){
            set_classic(mod, conv, div, i, j, k);
          }
          else{
            set_1(mod, conv, div, i, j);
          }
        }
      }
    
      println(n_iteration + " " + iteration_max );
      
      if (n_iteration > iteration_max) {
        run = false;
        launch = false;
      }
    }
    
    else if(!grow){
    
      for (int i = 0; i < width; i++) {
        double x = xmin + ( xmax - xmin ) * (double)i / width;
    
        for (int j = 0; j < height; j++ ) {
          double y = ymin + ( ymax - ymin ) * (double)j / height;
    
          z.real = 0.0;
          z.img = 0.0;
    
          c.real = x;
          c.img = y;
    
          int k = 0;
          double mod = 1.0;
    
          do {  
            z = (z.mult(z)).add(c);  

            mod = z.mod();  
            k++;
          } while (( k < iteration_max ) && ( mod > conv ) && ( mod < div ));
          
          if(coloring_mod == "classic"){
            set_classic(mod, conv, div, i, j, k);
          }
          else{
            set_2(mod, conv, div, i, j);
          }
        }
      }
    }
  } 
  
  //================ RENDER PART ================//
  else if(render){
    
    print("LAUNCH RENDER ...");
    
    mandelbrot.beginDraw();
    mandelbrot.background(255);
  
    xmin = center.real - size / 2.0;
    xmax = center.real + size / 2.0;
    ymin = center.img - size / 2.0;
    ymax = center.img + size / 2.0;
    
    Complex z = new Complex();
    Complex c = new Complex();
    
    for (int i = 0; i < width; i++) {
      double x = xmin + ( xmax - xmin ) * (double)i / width;
  
      for (int j = 0; j < height; j++ ) {
        double y = ymin + ( ymax - ymin ) * (double)j / height;
  
        z.real = 0.0;
        z.img = 0.0;
  
        c.real = x;
        c.img = y;
  
        int k = 0;
        double mod = 1.0;
  
        do {  
          z = (z.mult(z)).add(c);  
          mod = z.mod();   
          k++;
        } while (( k < iteration_max ) && ( mod > conv ) && ( mod < div ));
        
       if(coloring_mod == "classic"){
          Pgraph_set_classic(mod, conv, div, i, j, k, mandelbrot);
        }
        else{
          Pgraph_set_1(mod, conv, div, i, j, mandelbrot);
        }
      }
    }
    
    mandelbrot.endDraw();
    mandelbrot.save(render_file_path + render_file + "_" + year() + "_" + month() + "_" + day() + "_" + hour() + "_" + minute() + "_" + second() + render_extension);
    
    render = false;
    stop = true;
    println("... FINISH");
  }
}

void mousePressed() {

  if ( mouseButton == LEFT ) {

    center.real = xmin + ( xmax - xmin ) * (double)mouseX / width;
    center.img = ymin + ( ymax - ymin ) * (double)mouseY / height;

    size *= 0.6;
    launch = true;
  } 
  else if ( mouseButton == RIGHT ) {

    center.real = xmin + ( xmax - xmin ) * (double)mouseX / width;
    center.img = ymin + ( ymax - ymin ) * (double)mouseY / height;

    size *= 1.1;
    launch = true;
  }
}

void keyReleased() {
  
  if(key == 'r' || key == 'R'){
    if(render){
      render = false;
    }
    else{
      render = true;
    }
  }
  
  if(key == 's' || key == 'S'){
    if(stop){
      stop = false;
    }
    else{
      stop = true;
    }
  }
  
  if(key == 'z' || key == 'Z'){
    n_iteration = 0;
  }
}
