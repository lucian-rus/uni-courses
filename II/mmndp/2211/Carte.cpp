#include "Carte.h"

Carte::Carte()
{
	this->an = 0;
	this->id = 0;
	this->titlu = "necunoscut";
	this->autor = Autor();
}

Carte::Carte(std::string titlu, Autor autor, int an, int id)
{
	this->an = an;
	this->id = id;
	this->titlu = titlu;
	this->autor = autor;
}

std::string Carte::Descriere() const
{
	return "Descrire din carte";
}

const int Carte::getId() const noexcept
{
	return id;
}

const std::string Carte::getTitlu() const noexcept
{
	return titlu;
}

const int Carte::getAn() const noexcept
{
	return an;
}

const Autor Carte::getAutor() const noexcept
{
	return autor;
}

void Carte::setTitlu(const std::string& titlu)
{
	this->titlu = titlu;
}

bool Carte::operator==(const Carte& other) const
{
	return this->id == other.id;
}

std::ostream& operator<<(std::ostream& out, const Carte& carte)
{
	out << "ID carte: " << carte.id << "\n Titlu: " << carte.titlu << "\n Autor: " << carte.autor.getNume() << "\n An: " << carte.an << "\n";
		return out;
}
