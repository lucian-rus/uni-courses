#include "Biblioteca.h"

void Biblioteca::adauga(const Carte &carte) {
    lista_carti.push_back(carte);
}

// const stanga -> nu modifica valori
// const din dreapta -> rezultatul nu poate fi modificat
// noexcept -> nu poate arunca exceptii
const std::vector<Carte> Biblioteca::get_lista_carti() const noexcept {
    return lista_carti;
}

const Carte *Biblioteca::cauta_carte_dupa_id(int id) const {
    const auto it = std::find_if(lista_carti.begin(), lista_carti.end(), [id](const Carte &carte) { carte.getId() == id; });
    
    // ret adresa de memorie la dereferentiere
    // operator tertiar
    return it == lista_carti.end() ? nullptr : &(*it);
}

int Biblioteca::numara_dupa_ani(int an_minim) const {
}

bool Biblioteca::exista_inainte_de(int an_limita) const {
}

void Biblioteca::sorteaza_dupa_titlu() {
}