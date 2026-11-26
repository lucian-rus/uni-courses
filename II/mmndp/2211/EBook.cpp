#include "EBook.h"

EBook::EBook(int id, const std::string& titlu, const Autor& autor, int an, int dim):Carte(titlu, autor, an, id), dim(dim)
{
}

std::string EBook::Descriere() const
{
	return "Descriere din EBook";
}
