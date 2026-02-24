class Flame {
  float x, y; //position of the flame
  float size;//size of the flame
  float flicker;//random multiplier to make the flame flicter, to help it look more aesthetical

  //contructor for the flame, i made the size and flicker, random so that it looks more natural
  //that the different flames are different sizes and flcikers
  Flame(float x_, float y_) {
    x = x_;
    y = y_;
    size = random(30, 60);
    flicker = random(0.8, 1.2);
  }

  //every frame, flciker changes randoml, to make it look more natural
  void update() {
    flicker = random(0.8, 1.2);
  }

  //draws the flames
  void display() {
    //moves origin to (x,y) so the flame is drawn at its position
    pushMatrix();
    translate(x, y);

    // Outer flame (red)
    fill(255, 100, 0, 200);
    noStroke();
    ellipse(0, -size*0.5*flicker, size*0.6*flicker, size*flicker);

    // Middle flame (orange)
    fill(255, 160, 0, 200);
    ellipse(0, -size*0.4*flicker, size*0.4*flicker, size*0.8*flicker);

    // Inner flame (yellow)
    fill(255, 220, 0, 200);
    ellipse(0, -size*0.2*flicker, size*0.2*flicker, size*0.5*flicker);

    popMatrix();//restores original drawing coordinates
  }
}
