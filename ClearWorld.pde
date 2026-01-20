void clearWorld() {
  ArrayList<FBody> bodies = world.getBodies();
  for (int i = bodies.size()-1; 
  i >= 0; i--) {
    FBody b = bodies.get(i);
    world.remove(b);
  }
}
