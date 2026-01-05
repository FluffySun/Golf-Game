class Player {
  String name;
  int[] strokes = {0, 0, 0};

  Player(String name) {
    this.name = name;
  }

  void addStroke(int lvl) {
    strokes[lvl]++;
  }

  int totalStrokes() {
    return strokes[0] + strokes[1] + strokes[2];
  }

  void reset() {
    strokes[0] = strokes[1] = strokes[2] = 0;
  }
}

class LevelPreset {
  GolfBall ball;
  Hole hole;
  ArrayList<Obstacle> obstacles;

  float wallT = 30;        
  float margin = 20;        

  LevelPreset(int idx) {
    obstacles = new ArrayList<Obstacle>();

    addBoundaryWalls();

    if (idx == 0) {
      ball = new GolfBall(120, height/2);
      hole = new Hole(880, height/2);
      obstacles.add(new Obstacle(450, 300, 200, 20));
    }
    if (idx == 1) {
      ball = new GolfBall(150, height*0.3);
      hole = new Hole(820, height*0.7);
      obstacles.add(new Obstacle(450, 350, 180, 30));
      obstacles.add(new Obstacle(650, 280, 120, 20));
    }
    if (idx == 2) {
      ball = new GolfBall(110, height*0.7);
      hole = new Hole(900, height*0.3);
      obstacles.add(new Obstacle(400, 280, 180, 20));
      obstacles.add(new Obstacle(700, 280, 180, 20));
    }

    //world
    world.add(ball.body);


    world.add(hole.debugBody());

    for (Obstacle o : obstacles) world.add(o.body);
  }

  void addBoundaryWalls() {
    float leftX   = margin + wallT/2.0;
    float rightX  = width - margin - wallT/2.0;
    float topY    = margin + wallT/2.0;
    float bottomY = height - margin - wallT/2.0;

    float innerW = width - 2*margin;
    float innerH = height - 2*margin;
    
    obstacles.add(new Obstacle(leftX,  height/2.0, wallT, innerH));
    obstacles.add(new Obstacle(rightX, height/2.0, wallT, innerH));
 
    obstacles.add(new Obstacle(width/2.0, topY,    innerW, wallT));
    obstacles.add(new Obstacle(width/2.0, bottomY, innerW, wallT));
  }
}
