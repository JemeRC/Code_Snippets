#include "Smartphone.h"
#include "Smartwatch.h"
#include <iostream>
#include <vector>
#include <algorithm>


int main(){
    Gadget g1{};
    Gadget g2{"Matei", 12};

    g1.Afisare();
    g2.Afisare();

    Smartphone s1{};
    Smartphone s2{"Matei", 10000, 34};

    s1.Afisare();
    s2.Afisare();

    Smartphone s3{};

    std::cout << "S1 == S2 ? " << int(s1 == s2) << std::endl
              << "S1 == S2 ? " << int(s1 == s3) << std::endl;


    g2.pretNou(19.99);

    std::vector<Smartwatch> W;
    for(unsigned int i = 0; i < 4; i++){
        std::string producator;
        double pret;
        unsigned int autonomie;

        std::cout << "Smartwatch Nr. " << i << std::endl;

        std::cout << "Producator: ";
        std::cin >> producator;

        std::cout << "Pret: ";
        std::cin >> pret;

        std::cout << "Autonomie: ";
        std::cin >> autonomie;

        Smartwatch S{producator, pret, autonomie};
        W.push_back(S);
    }

    std::sort(W.begin(), W.end());


    return 0;
}