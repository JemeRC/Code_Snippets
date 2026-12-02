#include "Gadget.h"
#include <iostream>

Gadget::~Gadget(){
    std::cout << "Deconstructor Gadget\n";    
}

void Gadget::Afisare(){
    std::cout << "Producator: " << producator << std::endl
              << "Pret fara TVA: " << pret_fara_TVA << std::endl; 
}

void Gadget::pretNou(double pret){
    pret_fara_TVA = pret;
}