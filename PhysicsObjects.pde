class GolfBall {
  FCircle body;

  float stop = 1.2;          
  float move = 0.6;          
  int continueStop = 12;     

  float bouncy = 0.3;        
  float rabbit = 0.6;        

  PVector lastPos = new PVector();
  int stillFrames = 0; 

  GolfBall(float x, float y) {
    body = new FCircle(18);
    body.setPosition(x, y);

    body.setRestitution(bouncy);
    body.setFriction(0.2);
    body.setDamping(rabbit);

    lastPos.set(x, y);  
  }

  float x() { return body.getX(); }
  float y() { return body.getY(); }

  void applyImpulse(float fx, float fy) {
    body.addImpulse(fx, fy);

    stillFrames = 0;
    lastPos.set(x(), y());
  }

  void updateStopLogic() {
    float vx = body.getVelocityX();
    float vy = body.getVelocityY();
    float speed = sqrt(vx*vx + vy*vy);

    float dx = x() - lastPos.x;
    float dy = y() - lastPos.y;
    float moved = sqrt(dx*dx + dy*dy);

    if (speed < stop && moved < move) {
      stillFrames++; 
      if (stillFrames >= continueStop) {
        body.setVelocity(0, 0);
        body.setAngularVelocity(0);
        stillFrames = continueStop;
      }
    } else {
      stillFrames = 0;
    }

    lastPos.set(x(), y());
  }

  boolean isStopped() {
    return abs(body.getVelocityX()) < 5 && abs(body.getVelocityY()) < 5;
  }
}

class Hole {
  float hx, hy;
  float r = 28;

  Hole(float x, float y) {
    hx = x;
    hy = y;
  }

  boolean inHole(GolfBall b) {
    float d = dist(b.x(), b.y(), hx, hy);
    return d < r;
  }

  FCircle debugBody() {
    FCircle c = new FCircle(r*0.8);
    c.setStatic(true);
    c.setPosition(hx, hy);
    c.setFill(0);

    c.setSensor(true);

    return c;
  }
}

class Obstacle {
  FBox body;
  Obstacle(float x, float y, float w, float h) {
    body = new FBox(w, h);
    body.setStatic(true);
    body.setPosition(x, y);
  }
}
