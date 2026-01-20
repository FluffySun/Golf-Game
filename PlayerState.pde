class PlayState implements GameState {
  GameManager gm; 
  LevelPreset curLevel;
  boolean aiming;
  PVector startDrag;

  PlayState(GameManager gm) {
    this.gm = gm;
  }

  public void enter() {
    clearWorld();
    curLevel = new LevelPreset(gm.level);
    aiming = false;
  }

  public void exit() {}

public void update() {

  curLevel.ball.updateStopLogic();

  if (curLevel.hole.inHole(curLevel.ball)) {

    if (gm.turn == 0) {
      gm.turn = 1;
    } else {
      gm.turn = 0;
      gm.level++;
    }

    if (gm.level > 2) {
      gm.switchTo(gm.endState); 
    } else {
      enter();
    }
  }
}


  public void render() {

    fill(255);
    textSize(18);
    textAlign(LEFT);
    Player cp = (gm.turn == 0 ? gm.p1 : gm.p2);
    text(cp.name + " L" + (gm.level+1) + " Strokes: " + cp.strokes[gm.level], 20, 24);

    if (aiming) {
      stroke(255, 255, 0);
      strokeWeight(2);
      line(curLevel.ball.x(), curLevel.ball.y(), mouseX, mouseY);

      pushMatrix();
      translate(curLevel.ball.x(), curLevel.ball.y());
      float a = atan2(mouseY - curLevel.ball.y(), mouseX - curLevel.ball.x());
      rotate(a);
      line(-10, -5, 0, 0);
      line(-10, +5, 0, 0);
      popMatrix();
    }
  }

  public void mousePressed() {
    if (curLevel.ball.isStopped()) {
      float d = dist(mouseX, mouseY, curLevel.ball.x(), curLevel.ball.y());
      if (d < 30) {
        aiming = true;
        startDrag = new PVector(mouseX, mouseY);
      }
    }
  }

  public void mouseReleased() {
    if (!aiming) return;
    aiming = false;

    PVector endDrag = new PVector(mouseX, mouseY);
    PVector diff     = PVector.sub(startDrag, endDrag);

    float pullDist   = diff.mag(); 
    float powerScale = 0.50;  

    if (pullDist > 5) {
      PVector force = diff.copy().normalize().mult(pullDist * powerScale); 
      curLevel.ball.applyImpulse(force.x, force.y);

      Player cp = (gm.turn == 0 ? gm.p1 : gm.p2);
      cp.addStroke(gm.level); 
    }
  }
}
