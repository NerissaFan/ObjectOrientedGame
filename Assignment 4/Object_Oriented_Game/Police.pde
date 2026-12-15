class Police{

  float x;
  float y;
  float speed;

  boolean active;
  int Spawn;

  Police() {
    active = false;
    Spawn = frameCount + int(random(180, 420));
  }

  void update() {

    // Check if it is time to spawn
    if (active == false && frameCount >= Spawn) {

      // Randomly choose left or right
      if (random(1) < 0.5) {
        x = -50;
        speed = random(2, 4);
      } else {
        x = width + 50;
        speed = -random(2, 4);
      }

      y = height - 220;
      active = true;
    }

    // Move officer
    if (active) {
      x = x + speed;

      // Remove officer when off screen
      if (x > width + 60 || x < -60) {
        active = false;

        // Random time until next spawn
        Spawn = frameCount + int(random(180, 420));
      }
    }
  }

  void display() {

  if (active) {

    // Legs
    fill(20, 30, 70);
    rect(x - 20, y + 155, 17, 65);
    rect(x + 5, y + 155, 17, 65);

    // Body / police uniform
    fill(20, 35, 90);
    rect(x - 30, y + 65, 60, 95);

    // Head
    fill(230, 180, 140);
    ellipse(x, y + 35, 50, 50);

    // Police hat
    fill(20, 30, 70);
    rect(x - 28, y + 7, 56, 15);
    rect(x - 20, y - 10, 40, 20);

    // Arms
    fill(20, 35, 90);
    rect(x - 48, y + 70, 18, 75);
    rect(x + 30, y + 70, 18, 75);

    // Badge
    fill(255, 220, 0);
    ellipse(x + 12, y + 85, 13, 13);
  }
}
}
