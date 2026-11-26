#pragma once
#include <iostream>
#include "Autor.h"
#include "Carte.h"
class EBook : public Carte
{
public:
	EBook(int id, const std::string& titlu, const Autor& autor, int an, int dim);

	std::string Descriere() const override;

private:
	int dim;


};

