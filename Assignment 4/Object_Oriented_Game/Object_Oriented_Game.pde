

Bank bank;
Interior interior;

void setup() {
  size(400, 400);

  bank = new Bank();
  interior = new Interior();
}

void draw() {

  if (bank.openDoor == false) {
    bank.display();
  } else {
    interior.display();
  }
}

void mousePressed() {
  bank.checkDoor(mouseX, mouseY);
}
