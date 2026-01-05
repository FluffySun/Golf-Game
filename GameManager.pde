class GameManager {
  GameState startState;
  GameState playState;
  GameState endState;
  GameState currentState;

  Player p1, p2;
  int turn;   //0=player 1, 1=player 2
  int level;  //0-2

  GameManager() {
    p1 = new Player("Player 1");
    p2 = new Player("Player 2");
    turn = 0;
    level = 0;

    startState = new StartState(this);
    playState  = new PlayState(this);
    endState   = new EndState(this);

    currentState = startState;
    currentState.enter();
  }

  void switchTo(GameState next) {
    currentState.exit();
    currentState = next;
    currentState.enter();
  }

  void updateAndRender() {
    currentState.update();
    currentState.render();
  }

  void mousePressed() {
    currentState.mousePressed();
  }

  void mouseReleased() {
    currentState.mouseReleased();
  }
}
