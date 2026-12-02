#include "Smartphone.h"
#include <iostream>


Smartphone::~Smartphone(){
    std::cout << "Deconstructor Smartphone\n";
}

void Smartphone::Afisare(){
    Gadget::Afisare();
    std::cout << "Diagonala: " << diagonala << std::endl;
}


bool operator==(Smartphone s1, Smartphone s2){
    return (s1.diagonala == s2.diagonala);
}