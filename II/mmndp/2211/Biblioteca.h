#pragma once

#include "Carte.h"
#include <vector>

class Biblioteca {
  public:
    void adauga(const Carte &carte);
    // const stanga -> nu modifica valori
    // const din dreapta -> rezultatul nu poate fi modificat
    // noexcept -> nu poate arunca exceptii
    const std::vector<Carte> get_lista_carti() const noexcept;

    const Carte *cauta_carte_dupa_id(int id) const;

    int numara_dupa_ani(int an_minim) const;

    bool exista_inainte_de(int an_limita) const;

    void sorteaza_dupa_titlu();

  private:
    std::vector<Carte> lista_carti;
};