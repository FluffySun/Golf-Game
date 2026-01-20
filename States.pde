class StartState implements GameState {
  GameManager gm;
  StartState(GameManager gm) { this.gm = gm; } 

  public void enter() {}
  public void exit() {}

  public void update() {}
  public void render() {
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(48);
    text("GOLF BATTLE!", width/2, height/2 - 30);
    textSize(22);
    text("Click to Start", width/2, height/2 + 30);
  }

  public void mousePressed() {
    gm.switchTo(gm.playState);
  }
  public void mouseReleased() {}
}

class EndState implements GameState { 
  GameManager gm;
  EndState(GameManager gm) { this.gm = gm; }

  public void enter() {} 
  public void exit() {}
  
  public void update() {}
  public void render() {
    fill(255);
    textAlign(CENTER, CENTER);

    int total1 = gm.p1.totalStrokes();
    int total2 = gm.p2.totalStrokes();

    String result = 
      (total1 < total2) ? "Player 1 Wins!" :
      (total2 < total1) ? "Player 2 Wins!" : "It's a Tie!";

    textSize(40);
    text(result, width/2, height/2 - 40);
    textSize(22);
    text("P1: " + total1 + "   P2: " + total2, width/2, height/2);
    textSize(20);
    text("Click to Restart", width/2, height/2 + 60);
  }

  public void mousePressed() {
    gm.p1.reset();
    gm.p2.reset();
    gm.turn = 0;
    gm.level = 0;
    clearWorld();
    gm.switchTo(gm.startState);
  }

  public void mouseReleased() {}
}
