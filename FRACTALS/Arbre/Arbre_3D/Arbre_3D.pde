import peasy.*;
PeasyCam cam;

double K = 0.3;// (double)(1.0 / 2.0);

float angle = PI/6 ;
float theta = 0;

boolean ok = false;

/*//////////////////////////
Click on the left button to see the animation and click
on the right button in order to stop it
You can use the mouse's wheel to increment the angle manualy
*///////////////////////////

void branche(float h){
  
  h *= K;
  
  if(h > 5){
  
    stroke(255);
    
    /************************/
    pushMatrix();
    
    rotateZ(angle);
    
    line(0, 0, 0, -h);
    translate(0, -h);
    branche(h);
     
    popMatrix(); 
    
    /************************/
    
    pushMatrix();
    
    rotateX(-angle);
    rotateZ(-angle);
    
    line(0, 0, 0, -h);
    translate(0, -h);
    branche(h);
    
    popMatrix();
    
    /************************/
    
    pushMatrix();
    
    rotateX(angle);
    rotateY(angle);
    
    line(0, 0, 0, -h);
    translate(0, -h);
    branche(h);
    
    popMatrix();
    /************************/
  }
}

void setup(){
  size(1000, 1000, P3D);
  
  stroke(255);
  strokeWeight(3);
  
  cam = new PeasyCam(this, width/2, height/2, 0, width);
  
  theta = 0;
  
}

void draw(){
  
  background(0);
  //angle = radians((mouseX / float(width)) * 90.0); // l'angle depend de la position de la souris
  
  // The angle get incrmented and wait the delay
  if(ok){
    angle += PI/15;   
    
    translate(width/2 , height/4);
    line(0 , 0 , 0 , -height/4);
    translate(0,-height/4);
    branche(height/4);
    
    delay(150);
  }
  else if(!ok){
    
    translate(width/2 , height);
    line(0 , 0 , 0 , -height/4);
    translate(0,-height/4);
    branche(height/4);   
  }
}

//void mousePressed(){
//  if(mouseButton == LEFT){
//    ok = true;
//  }
  
//  else if(mouseButton == RIGHT){
//    ok = false;
// }
//}

//void mouseWheel(MouseEvent event) {
//  float e = event.getCount();
//  if(e == -1){
//    angle += PI/15; 
//  }
//  else if(e == 1){
//    angle -= PI/15;
//  }
//}

void keyPressed(){
  
  if(key == 'p'){
    angle += PI/15; 
  }
  
  else if(key == 'm'){
    angle -= PI/15;
  }
  
  else if(key == 'k'){
    K -= 0.1;
  }
  
  else if(key == 'K'){
    K += 0.1;
  }
  
  else if(key == 's' || key == 'S'){
    
    int month = month();
    int day = day(); 
    int min = minute(); 
    int hour = hour(); 
    int sec = second();
    
    save(month + "_" + day + "_" + hour + "_" + min + "_" + sec + ".jpg");
    
    println("save");
  }
}
