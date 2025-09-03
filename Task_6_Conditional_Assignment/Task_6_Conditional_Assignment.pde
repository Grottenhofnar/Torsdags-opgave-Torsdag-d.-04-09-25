/*
 The code in this sketch will not compile, as it referes to varables which have not yet been declared
 Please complete task 5 to get this to compile.
 */
 //6.a Erklæret red, green, og blue i det globale scope.
int red;
int green;
int blue;

int numberOfCircles;
int circleSize;

int x;
int y;

int counter = 0;
int rowCounter = 0;

void setup() {
  size(400, 400);

  //6.b tildelt værdier til vores variabler
  red = 255;
  green = 255;
  blue = 255;


  numberOfCircles = 30;
  circleSize = width/numberOfCircles;
  ellipseMode(CORNER);
}
void draw() {


  x = circleSize*counter;
  y = circleSize*rowCounter;
  
  //Har lavet en conditional assignment så farverne ændrer sig per række.
  red   = (counter == 0) ? (int)random(256) : red;
  green = (counter == 0) ? (int)random(256) : green;
  blue  = (counter == 0) ? (int)random(256) : blue;
  
  
  fill(red, green, blue);
  ellipse(x, y, circleSize, circleSize);

  // Explaining conditional assignments.
  // First part before the ?-mark, is a conditional.
  // If this is true, the value after the ?-mark will be assigned.
  // If not, the last value will.
  counter =  frameCount % numberOfCircles == 0 ? 0 : counter+1;
  rowCounter =  counter==0 ? rowCounter+1:rowCounter;
}


// Explaining the modulus operator
// Modulus is what is left when you divide one int with another int.
// 1 % 3 = 1 (3 people can't share 1 apple without cutting it, so 1 apple is left)
// 2 % 3 = 2
// 3 % 3 = 0
