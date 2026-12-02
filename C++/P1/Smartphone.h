#ifndef SMARTPHONE_H
#define SMARTPHONE_H

#include "Gadget.h"
#include <string>

class Smartphone : public Gadget {
    unsigned int diagonala;
public:
    Smartphone(): Gadget(), diagonala{0} {}
    Smartphone(std::string producator, double pret, unsigned int diag): Gadget(producator, pret), diagonala{diag} {}

    ~Smartphone();

    void Afisare();

    friend bool operator==(Smartphone s1, Smartphone s2);

};

bool operator==(Smartphone s1, Smartphone s2);

#endif