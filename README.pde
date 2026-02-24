/*
TITLE: The King
AUTHOR/PROGRAMMER: Lavanthi Narasimman
DATE DUE:2/23/2026
DATE SUBMITTED: 2/26/2026
COURSE TITLE: Game Design Class
MEETING TIME(S): 10:30-12:00
DESCRIPTION: In this game, the king's kingdom is in danger. Gem are stolen, towns people are dying
and someone is behind it all. The owl, who si the assistant, of the king knows and tells the king that
the scroll, which the dragon has. The King needs to fight the dragon. If the king gets hit by a fireball,
then the game is over. To win the game, the king needs to collect/touch 20 gems which are the blue things.

HONOR CODE: [Lavanthi Narasimman] digitally signed
HOWTO: [download the files,upload onto canvas and gitbucket] how to execute the file
INPUT FILE: [N/A]
OUTPUT FILE: [N/A]
BIBLIOGRAPHY: 
Below are all the websites I used when wokring on this game:
  -https://processing.org/reference/triangle_.html
  -https://processing.org/reference/pushMatrix_.html
  -https://processing.org/reference/frameCount.html
  -https://processing.org/reference/popMatrix_.html
  -https://processing.org/reference/dist_.html
  -https://processing.org/reference/translate_.html
  -https://processing.org/reference/
  

RESOURCES: N/A
TUTORS: N/A
COMMENTS: N/A,

REFLECTION: 
So this game is called The King. I got The King card. The card asks, whats the message on the scroll, who is the owl and what does he know and what were great adventures of the king. The king has fought a 
demonMonster before. The owl is the king's assistant, and he knows that the kingdom is danger, and the  dragon guard the scroll. The scroll has the name of the traitor behind it all and the power 
to defeat the traitor. As for thr other card, I chose the Card: 82 Lens of Collusion. The question is What do I want the player to experience? How can the characters help fulfill this experience, 
without compromising their goals in the game world? Basically, here is I what I planned. In the directions screen, intro screen and actual game play, I wnat the character to feel like an intense vibe, like an
all or nothign, end of the world crisis. That they have to win. I want it to feel intense and dramamtic. Thats why the background is dark, and there are flames aroudn the screen. That why the demonMonster is 
purple and looks all big evil and scary. So it makes the reader feels they are in the climax scene of an intense action fantasy story. IF the player gets to the lose screen, I want them to feel like they lost/failed
, like ruined it al did make it right, like feeling of defeat and pain. Thats why I change the color of the owls eyes and make ti say a whoel dialogue where it is super dramatic(that I made chatgpt write, cause it is good
with dramatic dialogue). But if the player wins, then I want it to seem calm , like you know the peace you get after you finish an insanely hard tetst, like yes its over. Thats why there is big swith-up in the background color
, and the owl's eyes are normal, and cute castle showing. Same thign for the text boxes. Ihas to do constnat editing so that the text was actually inside the textbox, whcih wa honestly a lot of work. 

This game took 5 days to make. I did face some struggles with some parts when working on the game. Firstly, it was with adding the images. The images of the cards on the start screen. I stuggled a bit when 
I did that. I scearch up on chatgpt on how to do it. It says thta i should add a seperate folder and call it data. The put my downloaded images int eh folder, then call it and add it in the code. At first, 
when I did it , it showed  agrey screen and just did not show the image of the card. SI realized tht the image was a pdf, and the image woudl only show it was a png or jpeg, pdf. SO I tried to converter websites 
but they didn't worked, so I used canva instead. I uploaded the image, downloaded it as a png, and then used that and it worked which was good. I also remember I had so much struggle with demonMonster. Originally, I 
plannned on doing a dragon. I tried making shapes to make the dragon, but anytim i tried, it looked more like a chicken than a dragon. Looking back, I should have tried puttign an image of a cartoon dragon rather than
trying to code one on my own. I swithced to a Demonmonster, cause then I knew I didn't habe to work about it having a specififc space, cause its a monster, I cna be creative with how it looked. Making the castle was also 
a huge struggle. I remmeeber, havign to cosntantly change the numbers so the rectnagles and triangles actually touhed so it actually looked like a castle. I also had lots of struggle with moving the demonMonster. As you can see, 
the dragon Monster has so much shapes used to create it. So before when I tried runnign it , the objects did not move together properly and it was hard to make sure the shapes were int he same spot at all tiem and keep in trakc of it.
With the help of the processing website, I used pushMatrix(), translate(), popMatrix(). To kee in track fo monster coordinate points, so that it can move properly and neatly. Another problem I had was with the fireball and gem class.
So how I wanted them tow ork is that if they touched the king, the game wither ended or gempoints increase. But I needed the game to be able to tell that they were in contact. I though writing like if the y= 600(which is the y locaiton 
of the king and then the fireball's x rnage, was king's rnage -10, + 10, somehtign liek that btu that itself was a lot. I then checked the processing website and decided to use the dist metod isntead, which returns the ditance between 
two objects/things. I decided if the distance between the two was less than 45, then it counts as touching and the game end sof end increases. So the dist method helped a lot and made it way easier for me. 
*/
