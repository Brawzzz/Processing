class Point{
  
  PVector pvector;
  color c;
  
  public Point(){
   this.pvector = new PVector(0 , 0);
   this.c = 0;
  }
  
  public Point(PVector p , color c){
   this.pvector = p;
   this.c = c;
  }
  
  public void set_color(color c){
    this.c = c;
  }
  
  //======================================
  void show(){
    fill(c);
    circle(pvector.x , pvector.y , 5);
  }
}
