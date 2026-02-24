//class for fireballs which are sued as a threat in agme, cause if king touches it , ame over
class Fireball {
  //x and y coordinates, speed and size of the fireballs , I made them faster than the gems for it to be harder
  float x, y;
  float speed = 7;
  float size = 22;

  //constructor for fireball class, this way firebalsl just like gems will be throw at vertain x ranges
  Fireball(float startX, float startY) {
    x = startX;
    y = startY;
  }

  //moves the fireballs down
  void update() {
    y += speed; 
  }

  //draws the firbeall
  void display() {
    float flicker = random(-3, 3);//makes the fireball flict to give a firey vibe

    //outer layer
    noStroke();
    fill(255, 140, 0, 180);
    ellipse(x, y, size + 20 + flicker, size + 20 + flicker);

    //middle layer
    fill(255, 200, 50);
    ellipse(x, y, size + 10, size + 10);

    //inner layer
    fill(255, 240, 100);
    ellipse(x, y, size, size);
  }

  //chekcs if fireball hits hte king
  boolean hits(King k) {
    return dist(x, y, k.x, k.y) < 45;
  }

  //checks if the fireblal left the screen aka if it fell fully and did not get caugth by the king
  boolean offScreen() { 
    return y > height; 
  }
}
