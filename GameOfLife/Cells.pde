int IX(int x, int y){
  x = constrain(x, 0, N-1);
  y = constrain(y, 0, N-1);
  return (x) + (y) * N ;
}

class Cells{
  
  int size;
  int alive; // 1 : alive ; 0 : dead
  PVector pos;
  
  Cells(){
    this.size = SIZE;
    this.alive = 0;
    this.pos = new PVector();
  }
  
  public void setPos(PVector pos){
    this.pos = pos;
  }
  
  public void setState(int state){
    this.alive = state;
  }
  
  public Cells cellsCopy(){
    
    Cells newCells = new Cells();
    
    newCells.size = this.size;
    newCells.alive = this.alive;
    newCells.pos = this.pos;
    
    return newCells;
  }
  
  public void showCells(){
    stroke((1 - alive) * 255);
    fill(this.alive * 255);
    square(this.pos.x, this.pos.y, this.size);
  }
}
