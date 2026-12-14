class Bank {

  boolean openDoor = false;

void display() {

//Backdrop
   background(150, 190, 220);
   noStroke();
   fill(100, 150, 100);
   rect(0, 340, 400, 60);

//Building
   fill(190, 180, 160);
   stroke(60);
   strokeWeight(3);
   rect(40, 110, 320, 240);

//Roof
   fill(90);
   triangle(25, 110, 200, 30, 375, 110);

//Sign
   fill(240);
   rect(140, 120, 120, 35);

   fill(0);
   textAlign(CENTER);
   textSize(20);
   text("BANK", 200, 143);

//Windows
   fill(130, 190, 220);
   rect(60, 190, 75, 85);
   rect(265, 190, 75, 85);
   stroke(60);
   line(97, 190, 97, 275);
   line(302, 190, 302, 275);

//Doors
   if (openDoor == false) {
     fill(90, 55, 35);
     rect(160, 195, 40, 155);
     rect(200, 195, 40, 155);

    fill(130, 190, 210);
    rect(165, 205, 30, 55);
    rect(205, 205, 30, 55);

    fill(230, 190, 50);
    ellipse(195, 285, 6, 6);
    ellipse(205, 285, 6, 6);
    }else {
      
//Doorway Opened
    fill(40);
    rect(160, 195, 80, 155);

    fill(90, 55, 35);
    quad(160, 195, 180, 205, 180, 350, 160, 350);
    quad(240, 195, 220, 205, 220, 350, 240, 350);
    }

//Steps
   fill(130);
   rect(145, 350, 110, 10);
   rect(130, 360, 140, 10);

//Instructions
   fill(0);
   textSize(12);
   if (openDoor == false) {
     text("CLICK THE DOOR TO ENTER", 200, 390);
   
    }
  }

//Door Click
  void checkDoor(int x, int y) {

   if (x > 160 && x < 240 &&
        y > 195 && y < 350) {

     openDoor = true;
    }
  }
}
