
class Interior {

  boolean aimingAtCashier = false;

  void display() {

 // Background
  background(185, 180, 165);
    
//Floor
  noStroke();
  fill(125, 85, 55);
  rect(0, 320, 400, 80);

//Details for Floor
  stroke(75, 45, 25);
  strokeWeight(2);
  line(0, 340, 400, 340);
  line(0, 360, 400, 360);
  line(0, 380, 400, 380);
  line(80, 320, 80, 340);
  line(200, 340, 200, 360);
  line(120, 360, 120, 380);
  line(300, 380, 300, 400);



//Checking aim for mouse
    aimingAtCashier = false;

    if (mouseX > 155 && mouseX < 245 &&
        mouseY > 110 && mouseY < 205) {

      aimingAtCashier = true;
    }

//Cashier guy
    fill(190, 165, 140);
    stroke(60);
    ellipse(200, 145, 35, 40);

    fill(255);
    ellipse(200, 190, 45, 65);

    stroke(190, 165, 140);
    strokeWeight(8);

    if (aimingAtCashier == false) {

      line(180, 175, 175, 215);
      line(220, 175, 225, 215);

    } else {

      line(180, 175, 160, 125);
      line(220, 175, 240, 125);
    }

//Cash register
  stroke(50);
  strokeWeight(2);
  fill(65);
  rect(135, 190, 45, 20);
  fill(40, 100, 70);
  rect(140, 175, 35, 15);
 

//Desk
  stroke(60);
  strokeWeight(3);
  fill(140, 110, 85);
  rect(0, 215, 400, 105);
  fill(100, 75, 55);
  rect(0, 210, 400, 10);

//Gun movement
    float gunX = 200 + (mouseX - 200) / 4;

//Gun
  stroke(40);
  strokeWeight(3);
  fill(65);
  rect(gunX - 22, 305, 45, 45);


  fill(45);
  rect(gunX - 15, 285, 30, 20);
  
  fill(190, 150, 120);
  ellipse(gunX, 365, 40, 40);
  
//Aim indicator
  noFill();
  stroke(200, 30, 30);
  strokeWeight(2);
  ellipse(mouseX, mouseY, 15, 15);

  }
}
