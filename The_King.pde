//al the variables for the elements of my game
King king;
DemonMonster demonMonster;
Owl owl;
PImage img;
PImage img2;

//arraylists for the other elelments: fireballs, gems and flares
ArrayList<Fireball> fireballs;
ArrayList<Gem> gems;
ArrayList<Flame> flames = new ArrayList<Flame>();

//deals with the agme states and winning satus of the game
String gameState = "SPLASH";
int score = 0;
int goal = 20;
float victoryGlow = 0;

//initilaize the game and set everythign up
void setup() {
  size(1000, 700);
  rectMode(CENTER);
  textAlign(CENTER);
  //loads the two images, whcih is my card images
  img= loadImage("Kingpic.pdf.png");
  img2 = loadImage("JASS.png");
  
  //creates the character variables
  king = new King();
  demonMonster = new DemonMonster();
  owl = new Owl();
  
  //creates the arraylists for flame,s fireballs and gems
  fireballs = new ArrayList<Fireball>();
  gems = new ArrayList<Gem>();
  flames = new ArrayList<Flame>();
  
  //create 50 backgroudn flames at the bototm fo the screen
  for(int i=0; i<50; i++) {
    flames.add(new Flame(random(width),height -80));
  }
}

//this reall shows what should happen in each game state
void draw() {
  // Draw flames and castle first
  drawBackgroundFlames();
  drawCastle();
  
  //if we are in the spalsh/intro/start game stage
  if(gameState.equals("SPLASH")) {
    //shwos the title, credits, images and instructions to continue
    fill(255, 180, 0);
    textSize(70);
    text("THE KING", width/2, 100);
    textSize(24);
    text("Made by Lavanthi Narasimman", width/2, 150);
    imageMode(CENTER);
    image(img,300,370,240,400);
    image(img2, 600,370,270,400);
    
    text("Press SPACE to Begin", width/2, 600);
  }
  
  //if we are int he preeamble/instruction screen, the owl talks and give u firectiosn and backstory
  else if(gameState.equals("PREAMBLE")) {
    owl.displayNormal("My King, I am your assistant. Our kingdom is in danger. Someone is killing the townspeople, stealing gold and gems, and planning to destroy the kingdom. A dragon guards a scroll. The scroll can defeat the traitor and reveals their name. You must defeat the dragon to get the scroll\n\nUse Arrow keys to move left/right. Avoid Fireballs & collect 20 Gems");
  }
  
  //if we are int he agem screen
  else if(gameState.equals("GAME")) {
    //we create the demon, move it and make it drop fireballs and gems
    demonMonster.move();
    demonMonster.display();
    demonMonster.shootFireball();
    demonMonster.dropGem();
    
    //draws and moves the king
    king.move();
    king.display();
    
    // Fireballs
    for(int i=fireballs.size()-1; i>=0; i--) {
      //updates, and draws the fireball
      Fireball f = fireballs.get(i);
      f.update();
      f.display();
      //if the fireball hits the king, then game over
      if(f.hits(king)){ 
         gameState="LOSE";
      }
      //if the fireball gets off the screne, then rmeove it so we don't get an overflow fo fireballs which may crahs the system
      if(f.offScreen()) {
        fireballs.remove(i);
      }
    }
    
    // Gems
    for(int i=gems.size()-1; i>=0; i--) {
      //updates and draws the gems
      Gem g = gems.get(i);
      g.update();
      g.display();
      
      //if the king gets a gem, then we remove that gem and increase the score by 1
      if(g.collected(king)) { 
        score++; 
        gems.remove(i); 
      }
      
      //we remove the gem if it gets off screen
      else if(g.offScreen()){ 
        gems.remove(i);  
      }
    }
    
    // UI/gem counter
    fill(0,0,0,150);
    rect(width/2, 40, 250, 50, 12);
    fill(0,200,255);
    textSize(22);
    text("GEMS: " + score + " / " + goal, width/2, 47);//shows how much gems were collected
    
    //if the score is equal to or greater than 20, then game over and player wins
    if(score >= goal){
      gameState="WIN_SCROLL";
    }
  }
  //if the player wins, take them to scroll state, opening the scroll revelaing the killer
  else if(gameState.equals("WIN_SCROLL")){
    drawScrollScene();
  }
  //this is the final/lats agme state whcih has the owl thanking th player for winning
  else if(gameState.equals("FINAL_PEACE")){
    drawPeaceScene();
  }
  //this is the gamestate if the player loses
  else if(gameState.equals("LOSE")) {
    drawLoseScreen();
  }
}

//deald with controling the game states and move the player properly to each agem state
void keyPressed(){
  //players goes from intro to directuons if they click the space bar
  if(gameState.equals("SPLASH") && key==' '){
    gameState = "PREAMBLE";
  }
  //they go fromt he directiosn to the actual game if they click the space bar
  else if(gameState.equals("PREAMBLE") && key==' '){
    gameState = "GAME";
  }
  //they go from gettignt eh scroll to the final stage of they click the space bar
  else if(gameState.equals("WIN_SCROLL") && key==' '){
    gameState = "FINAL_PEACE";
  }
}

// Flames behind castle
void drawBackgroundFlames() {
  background(50,0,0);
  for(Flame f : flames) {
    f.update();
    f.display();
  }
}

// draws the dark castle
void drawCastle() {
  noStroke();
  fill(30,15,10);
  rect(width/2, height-40, width, 80);
  rect(200, height-200, 120, 300);
  rect(800, height-200, 120, 300);
  rect(width/2, height-250, 260, 350);
  triangle(140, height-350, 260, height-350, 200, height-420);
  triangle(740, height-350, 860, height-350, 800, height-420);
  triangle(width/2-100, height-425, width/2+100, height-425, width/2, height-500);
}

//the is the screne player goes to if they get 20 gems and it reveals the traitor
void drawScrollScene(){
  background(20,0,0); // dark dramatic background

  // Glow behind scroll
  fill(255,200,0,60);
  ellipse(width/2, height/2, 500, 500);

  // Scroll body
  fill(245, 222, 179); // parchment color
  rectMode(CENTER);
  rect(width/2, height/2, 600, 350, 40);

  // Rolled ends
  fill(220,200,150);
  ellipse(width/2 - 300, height/2, 80, 350);
  ellipse(width/2 + 300, height/2, 80, 350);

  // Scroll text
  fill(80,40,0);
  textAlign(CENTER, CENTER);
  textSize(26);
  text("THE TRAITOR IS YOUR WIFE,\nTHE QUEEN OF THE KINGDOM.\n\nPress SPACE to battle her\nwith the power of the scroll.",
       width/2, height/2);

  textSize(18);
  text("The truth has been revealed...", width/2, height/2 - 140);//dramatic effect
}

//this is if the fireball hits the player an dplayer loses
void drawLoseScreen() {
  for(Flame f: flames) { f.display(); } // red flames
  //i change the owl's eyes red to show anger, and make it say this long dramamtic dialogue to make the player feel defeat
  owl.displayRed("All is lost. The kingdom has fallen. The sky is black with smoke, and the streets are nothing but ash. Your townspeople are dead—every last one. The markets are silent. The castle is in ruins. Your gold and gems are gone, stolen from empty vaults that now echo with failure. The dragon was our final hope. It guarded the ancient scroll—the one thing that could have saved us, the one thing that revealed the traitor’s name. But you lost. Its flames consumed the battlefield… and with it, our future.The throne is shattered. The crown is buried in dust. You failed your people. You failed the kingdom. I believed in you, my King. I trusted you.");
}

//this is the final game stage, if the player wins
void drawPeaceScene(){

  // Ssnny sky
  background(135,206,235); // bright blue sky

  // sun
  fill(255,204,0);
  ellipse(850,100,120,120);

  // green ground at bottom
  fill(34,139,34);
  rect(0,height-200,width,200);

  // castle
  fill(200,180,160); // stone color
  stroke(100,80,60);
  strokeWeight(2);
  
  // three towers 
  rect(width/2 - 200, 350, 80, 150);
  rect(width/2 - 50, 320, 100, 180);
  rect(width/2 + 120, 350, 80, 150);
  
  // triangle on top of the middle tower
  triangle(width/2 - 100, 230, width/2-50, 150, width/2, 230);   
  
  // Right tower
  // Rectangle from x=width/2+120 to width/2+200 (width 80)
  // Rectangle top at y=350, bottom at y=500
  rect(width/2 + 120, 350, 80, 150);

  // flag of the castle
  fill(255,0,0);
  triangle(width/2, 130, width/2 - 50, 150, width/2 -100, 130); // middle flag

  // soft golden glow
  noStroke();
  fill(255,255,200,60);
  ellipse(width/2, height/2, 600, 600);

  // normal owl
  owl.drawOwl(color(0,0,0));
  
  // makes the owl thank user for winnign the game
  owl.drawTextBox("Thank you for saving our kingdom.\nThe Queen has been defeated.\nOur people are safe.\nHope has returned to the land.");
}
