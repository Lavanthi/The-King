//this class is for the demon monster, he is the one who drops the fireball and has the scroll
class DemonMonster {
  float x, y; //position of the demon
  float sway = 0;
  float direction =1;//direction of demon
  float speed = 5;//speed of demon

  //constructor for demon, thsi is the set psoiton at the start of gaem for the mosnter
  DemonMonster() {
    x = width/2;
    y = 150;
  }

  //moves the demon
  void move() {
    x+= speed * direction;
    //this is to prevent the demon from leavign the screem
    if(x> width-120||x<120){
      direction*= -1;
    }
  }

  //draws the demon
  void display() {
    //moves origin to dmeon's position
    pushMatrix();
    translate(x, y);

    // Shadowy body
    noStroke();
    fill(40, 0, 40); // dark purple
    ellipse(0, 20, 200, 300); // torso

    // Spikes along back
    fill(60, 0, 80);
    for(int i=-80; i<=80; i+=20){
      triangle(i, -50, i+10, -90, i+20, -50);
    }

    // Arms & claws
    fill(50,0,50);
    rect(-100, 50, 30, 120, 10); // left arm
    rect(100, 50, 30, 120, 10); // right arm

    // Claws
    fill(200,0,0);
    triangle(-110, 110, -95, 110, -100, 130);
    triangle(110, 110, 125, 110, 120, 130);

    // Head / horns
    fill(60,0,60);
    ellipse(0, -80, 90, 80); // head
    fill(100,0,100);
    triangle(-30, -90, -50, -120, -10, -90);
    triangle(30, -90, 50, -120, 10, -90);

    // Eyes
    fill(255, 0, 0);
    ellipse(-15, -85, 20, 10);
    ellipse(15, -85, 20, 10);

    // Glowing aura
    for(int i=0;i<6;i++){
      noFill();
      stroke(100,0,100,50-i*8);
      strokeWeight(6-i);
      ellipse(0,20, 200 + i*20, 300 + i*20);
    }
    popMatrix();//restores drawing state
  }

  //every 60 frames spawns a fireball
  void shootFireball() {
    if(frameCount % 60 == 0) fireballs.add(new Fireball(x, y + 50));
  }

  //every 90 frames, the demon drops a gem
  void dropGem() {
    if(frameCount % 90 == 0) gems.add(new Gem(random(100, width-100), y));
  }
}
