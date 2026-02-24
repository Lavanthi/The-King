//this is the owl class which controls the owl's actuons whcih are tlaking and then its yes turning color
class Owl {
  float x, y; //x and y coordinates of the owl
  
  //constructor of owl, the owl will always be in that specific position
  Owl() { 
    x=150; 
    y=500; 
  }
  
  //thsi si the "normal" owl, which will eb shown, if the player is in the direction/presemble screen or win game screen
  void displayNormal(String msg) {
    drawOwl(color(0,0,0));//eyes are whiet
    drawTextBox(msg);
  }
  
  //this si shown if th player loses the game, to show a sense on anger and defeat liek the owl is made at the player
  //this owl's eye color is red
  void displayRed(String msg) {
    drawOwl(color(255,0,0));
    drawTextBox(msg);
  }
  
  //draws out our owl
  void drawOwl(color pupilColor) {
    pushMatrix();
    translate(x,y);
    fill(200,150,100); ellipse(0,0,80,100); // body
    fill(220,180,120); ellipse(0,-50,70,70); // head
    fill(255); ellipse(-15,-55,20,20); ellipse(15,-55,20,20);
    fill(pupilColor); ellipse(-15,-55,10,10); ellipse(15,-55,10,10);
    fill(222,111,0); triangle(0,-45,-7,-35,7,-35); // beak
    fill(180,120,80); ellipse(-30,10,20,50); ellipse(30,10,20,50); // wings
    popMatrix();//restores the previos drawing position
  }
  
  //draws the text msg of our owl to talk, the draws of the text box, and what ever is int the parameter msg will be the text written
  void drawTextBox(String msg) {
    float bx = width/2 + 100; float by=500;
    float bw =700; float bh=180;
    fill(255); stroke(0); strokeWeight(2);
    rect(bx,by,bw,bh+60,15);
    fill(0); textSize(18); textAlign(LEFT,TOP); textLeading(24);
    text(msg,bx,by,bw-20,bh);
  }
}
