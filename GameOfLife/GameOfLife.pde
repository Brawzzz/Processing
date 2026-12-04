final int SIZE = 10;
final int WIDTH = 850;
final int HEIGHT = 850;
final int N = WIDTH/SIZE;
final int nmbRandomCells = 1000;

boolean timeStop = false;

ArrayList <Cells> cells = new ArrayList();
ArrayList <Cells> previousCells = new ArrayList();

void updateCells(ArrayList <Cells> cells, ArrayList <Cells> previousCells){
  
  for(int i = 0 ; i < cells.size() ; i++){
    previousCells.get(i).alive = cells.get(i).alive;
  }
}

int spyCells(ArrayList <Cells> previousCells, int i, int j){
  
  int countAliveCells = 0; //<>//
  
  Cells Cij = null;
  
  //------- COINS -------//
  if(i == N-1 && j == N-1){
    
    for(int m = -1 ; m <= 0 ; m++){
      for(int n = -1 ; n <= 0 ; n++){
        
        if(m != 0 || n != 0){

          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else if(i == 0 && j == 0){
    
    for(int m = 0 ; m <= 1 ; m++){
      for(int n = 0 ; n <= 1 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }    
  }
  else if(i == 0 && j == N-1){
    
    for(int m = 0 ; m <= 1 ; m++){
      for(int n = -1 ; n <= 0 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else if(i == N-1 && j == 0){
    
    for(int m = 0 ; m <= 1 ; m++){
      for(int n = -1 ; n <= 0 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  
  //------- BORDS -------//
  else if(i == 0 && j > 0){
    
    for(int m = 0 ; m <= 1 ; m++){
      for(int n = -1 ; n <= 1 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else if(i == N-1 && j > 0){
    
    for(int m = -1 ; m <= 0 ; m++){
      for(int n = -1 ; n <= 1 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else if(i > 0 && j == 0){
    
    for(int m = -1 ; m <= 1 ; m++){
      for(int n = 0 ; n <= 1 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else if(i > 0 && j == N-1){
    
    for(int m = -1 ; m <= 1 ; m++){
      for(int n = -1 ; n <= 0 ; n++){
      
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  else{
    
    for(int m = -1 ; m <= 1 ; m++){
      for(int n = -1 ; n <= 1 ; n++){
        
        if(m != 0 || n != 0){
          Cij = previousCells.get(IX(i+m, j+n));
        
          if(Cij.alive == 1){
            countAliveCells++;
          }
        }
      }
    }
  }
  return countAliveCells;
}

void spreadCells(ArrayList <Cells> cells, ArrayList <Cells> previousCells){
  
  int decision = 0; //<>//
  int index = 0;
  
  Cells Cij = null;
  
  for(int i = 0 ; i < N ; i++){
    for(int j = 0 ; j < N ; j++){
      
      index = IX(i, j);
      Cij = cells.get(index);
      decision = spyCells(previousCells, i, j);
      
      if(decision == 3){
        Cij.alive = 1;
      }
      else if(decision < 2 || decision > 3){
        Cij.alive = 0;
      }
      
      decision = 0;
    }
  }
  updateCells(cells, previousCells);
}

//------------------ STRUCTURE ------------------//
void setRandomStruct(ArrayList <Cells> cells, int nmbCells){
  
  int i = 0;
  int j = 0;

  for(int k = 0 ; k < nmbCells ; k++){
    i = (int)random(0, N-1);
    j = (int)random(0, N-1);
    cells.get(IX(i, j)).alive = 1;
  }
}

void setBlikerStruct(ArrayList <Cells> cells, int i, int j){

  for(int k = 0 ; k <= 2 ; k++){
    cells.get(IX(i, j+k)).alive = 1;
  }
}

void setAntsStruct(ArrayList <Cells> cells, int i, int j){
  
  cells.get(IX(i, j+1)).alive = 1;
  cells.get(IX(i-1, j)).alive = 1;
  
  for(int k = -1 ; k <= 1 ; k++){
    cells.get(IX(i+1, j+k)).alive = 1;
  }
}

void setLwssStruct(ArrayList <Cells> cells, int i, int j){
  
  cells.get(IX(i, j)).alive = 1;
  cells.get(IX(i, j+3)).alive = 1;
  cells.get(IX(i+2, j)).alive = 1;
  
  for(int k = 1 ; k <= 4 ; k++){
    cells.get(IX(i+3, j+k)).alive = 1;
  }
  for(int k = 1 ; k <= 2 ; k++){
    cells.get(IX(i+k, j+4)).alive = 1;
  }
}


void settings(){
  size(WIDTH, HEIGHT);
}

void setup(){
 
  PVector pos = null;
  Cells c = null;
  Cells previousC = null;

  
  for(int i = 0 ; i < N ; i++){
    for(int j = 0 ; j < N ; j++){

      pos = new PVector(i * SIZE, j * SIZE);
      c = new Cells();
      
      c.setPos(pos);
      c.setState(0);
      cells.add(c);
    }
  }
  
  // setBlikerStruct(cells, 1, 0);
  // setAntsStruct(cells, N/2, N/2);
  // setLwssStruct(cells, N/2, N/2);
  setRandomStruct(cells, nmbRandomCells);
  
  for(int i = 0 ; i < cells.size() ; i++){
    previousC = (cells.get(i)).cellsCopy();
    previousCells.add(previousC);
  }
}

void draw(){
  
  background(0);
  
  for(Cells c : cells){
    c.showCells();
  }
  
  if(!timeStop){
    spreadCells(cells, previousCells); //<>//
  }
  
  delay(100);
}

void keyPressed(){
 
  if(key == 's' || key == 'S'){
    if(timeStop == false){
      timeStop = true;
    }
    else{
      timeStop = false; 
    }
  }
  
  if(key == 'p' || key == 'P'){
    setRandomStruct(cells, nmbRandomCells);
  }
}
