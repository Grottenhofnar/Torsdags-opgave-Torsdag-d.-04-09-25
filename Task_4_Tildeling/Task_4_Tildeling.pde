String address;
int tal1;
int tal2;
int sumAfBeggeTal;
float divisionAfBeggeTal;

  //4.a tilføjet en setup metode
void setup() {
  //4.b Tildelt nogle værdier
  address = "Brovangen";
  tal1 = 15;
  tal2 = 5;

  //4.c printet vores variabler
  printVariabler();
  AdditionOgDivisionOgPrint();
  
  //4.d tildelt nye værdier, og printet dem
  address = "Ydunsvej";
  tal1 = 20;
  tal2 = 10;
  printVariabler();
  AdditionOgDivisionOgPrint();
  
  //4.e tildelt nye værdier uden at lave nye variabler.
  address = address + "en";
  tal1 = tal1 + 5;
  tal2 = tal2 + 10;
  printVariabler();
  //4.f lavet nye funktioner til at opdaterer værdierne, og printe dem. Se længere nede:-)
  opdaterNumeriskeVariabler(1);
  printNumeriskeVariabler();
  //4.g brugt de nye funktioner og ændret a værdien
  opdaterNumeriskeVariabler(3);
  printNumeriskeVariabler();
  //4.h brugt de nye funktioner og ændret a værdien
  opdaterNumeriskeVariabler(-1);
  printNumeriskeVariabler();
}


void printVariabler()
{
  println("Adresse = " + address + ": " + " tal 1 = " + tal1 + ": " + " tal 2 = " + tal2 + ": ");
}

void AdditionOgDivisionOgPrint() 
{
  sumAfBeggeTal = tal1 + tal2;
  divisionAfBeggeTal = (float)tal1 / tal2;
  
  println("Summen af begge tal = " + sumAfBeggeTal);
  println("Divisionen af begge tal = " + divisionAfBeggeTal);
}

void printNumeriskeVariabler() 
{
  println("tal 1: " + tal1);
  println("tal 2: " + tal2);
  println("Summen af begge tal " + sumAfBeggeTal);
  println("Division af begge tal " + divisionAfBeggeTal);
}

void opdaterNumeriskeVariabler(int a) 
{
  tal1 += a;
  tal2 += a;
  sumAfBeggeTal = tal1 + tal2;
  divisionAfBeggeTal = (float)tal1 / tal2;
}
