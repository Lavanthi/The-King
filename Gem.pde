//this si the gem class which is used to help the player. 
//if the player get 20 gems, they win the game, this classes makes sure all the gems work
class Gem {

  float x, y;//x and y coordinates
  float speed = 4;//y coordinate speed of gem
  float size = 20;//size of the gem

  //gem controctor, I wnat it like this, cause I want them gem to fall from a rnage of x values
  Gem(float startX, float startY) {
    x = startX;
    y = startY;
  }

  //gems falling down
  void update() {
    y += speed; 
  }

  //draws the gem
  void display() {
    pushMatrix();
    translate(x, y);

    float pulse = sin(frameCount * 0.2) * 6;//makes the gem glow/breathe sorta

    fill(0, 200, 255, 150);
    ellipse(0, 0, size + 25 + pulse, size + 25 + pulse);

    rotate(frameCount * 0.05);//makes the gem spin slowly, to giev the illusion of falling
    //draws the square which spins, aka our gem
    fill(0, 150, 255);
    rect(0, 0, size, size);

    popMatrix();
  }

  //checks if the king "touched " the gem
  boolean collected(King k) {
    return dist(x, y, k.x, k.y) < 45;
  }

  //checks if the gem as left the screne, aka fallen down but got tocuhed by the king
  boolean offScreen() { 
  return y > height; 
}
}
