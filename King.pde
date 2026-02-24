//this is the king class, which involves helping the king move to win the ragon
class King {

  float x, y;//x and y coordinates of the king
  //size and speed of the king
  float size = 60;
  float speed = 8;

  //the constructor for the king, this si where he sis at when the game starts
  King() {
    x = width/2;
    y = height - 100;
  }

  //this controls the kind's movement using the arrow kes
  void move() {
    if (keyPressed) {
      if (keyCode == LEFT) x -= speed;
      if (keyCode == RIGHT) x += speed;
    }
    x = constrain(x, size/2, width - size/2);//this prevents the king from leaving the screen
  }

  //draws out the screen
  void display() {
    pushMatrix();//saves current drawing setting
    translate(x, y);//moves drawing origin to the king's position

    // Shadow
    fill(0, 0, 0, 100);
    ellipse(0, 35, 50, 15);

    // Body
    fill(40, 70, 180);
    rect(0, 0, size/1.5, size*1.2);

    // Arms
    fill(40, 70, 180);
    rect(-size/1.5, -5, size/4, size*0.8);
    rect(size/1.5, -5, size/4, size*0.8);

    // Crown
    fill(255, 215, 0);
    triangle(-20, -60, 0, -85, 20, -60);
    triangle(-10, -65, 0, -90, 10, -65);

    popMatrix();//restores original drawing seetings
  }
}
