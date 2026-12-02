#ifndef SMARTWATCH_H
#define SMARTWATCH_H

#include "Gadget.h"
#include <string>

class Smartwatch: public Gadget{
    unsigned int autonomie;
public:
    Smartwatch(std::string producator, double pret, unsigned int auton): Gadget(producator, pret), autonomie{auton} {}

    void Afisare();

};

#endif