class Gun {

  float gunX;

  Gun() {
    gunX = width / 2;
  }

  void display() {

    gunX = mouseX;

    //Gun
    fill(40);
    rect(gunX - 22, 305, 45, 35);

    fill(70);
    rect(gunX - 15, 285, 30, 20);

    fill(35);
    rect(gunX - 12, 340, 25, 35);

    fill(190, 140, 110);
    ellipse(gunX, 365, 40, 40);

    // Aim indicator
    noFill();
    stroke(255, 0, 0);
    ellipse(mouseX, mouseY, 15, 15);
    noStroke();
  }

  boolean aimingAt(float targetX, float targetY,
                   float targetW, float targetH) {

    if (mouseX > targetX - targetW/2 &&
        mouseX < targetX + targetW/2 &&
        mouseY > targetY - targetH/2 &&
        mouseY < targetY + targetH/2) {

      return true;
    }

    return false;
  }
}
