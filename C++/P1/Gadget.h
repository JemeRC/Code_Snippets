#ifndef GADGET_H
#define GADGET_H

#include <string>

class Gadget{
protected:
    std::string producator;
    double pret_fara_TVA;
public:
    Gadget(): producator{""}, pret_fara_TVA{0} {}
    Gadget(std::string pro, double pre): producator{pro}, pret_fara_TVA{pre} {}

    ~Gadget();

    void pretNou(double pret);

    void Afisare();
};

#endif