import fisica.*;

FWorld world;
GameManager game;

void setup() {
  size(1000, 600);
  smooth();

  Fisica.init(this);
  world = new FWorld();
  world.setGravity(0, 0);
  world.setEdges();
  world.setGrabbable(false);


  game = new GameManager();
}

void draw() {
  background(80, 180, 120);

  world.step();
  world.draw();

  game.updateAndRender();
}

void mousePressed() {
  game.mousePressed();
}

void mouseReleased() {
  game.mouseReleased();
}
