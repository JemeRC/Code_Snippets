#include "Smartwatch.h"
#include <iostream>

void Smartwatch::Afisare(){
    Gadget::Afisare();
    std::cout << "Autonomie: " << autonomie << std::endl;
}


