boolean escaped;
int numberOfKittens;
int kittenScore = 2;
int treasureScore = 2;
int numberOfTreasures;
int timeScore;
int timeRemaining = 150;
int totalScore;




if (escaped) {
  timeScore = 100;
} else if (timeRemaining >= 90) {
  timeScore = 80;
} else if (timeRemaining >= 60) {
  timeScore = 50;
} else if (timeRemaining >= 30) {
  timeScore = 10;
} else {
  timeScore = 0;
}

if (timeRemaining >= 1) {
  totalScore = timeScore + (numberOfKittens * kittenScore) + (numberOfTreasures * treasureScore);
} else {
  totalScore = timeScore - (numberOfKittens * kittenScore) + (numberOfTreasures * treasureScore);

}
