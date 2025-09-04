boolean escaped;
int numberOfKittens;
int kittenScore;
int treasureScore;
int numberOfTreasures;
int timeScore;
int timeRemaining;
int totalScore;


void setup() {

  if (escaped && timeRemaining > 0) {
    if (timeRemaining >= 121) {
      timeScore = 100;
    } else if (timeRemaining >= 91) {
      timeScore = 80;
    } else if (timeRemaining >= 61) {
      timeScore = 50;
    } else if (timeRemaining >= 31) {
      timeScore = 10;
    } else if (timeRemaining >= 1) {
      timeScore = 0;
    }
    scoreIfWin();
  } else {
    scoreIfLose();
  }
}


void scoreIfWin()
{
  totalScore = timeScore + (numberOfKittens * kittenScore) + (numberOfTreasures * treasureScore);
  println("You've won! Final score = " + totalScore);
}

void scoreIfLose()
{
  totalScore = timeScore - ((numberOfKittens * kittenScore) + (numberOfTreasures * treasureScore));
  println("You've lost! Final score = " + totalScore);
}
