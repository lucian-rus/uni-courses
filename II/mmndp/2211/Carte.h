#pragma once
#include <iostream>
#include <string>
#include "Autor.h"
#include "Publicatie.h"
class Carte : public Publicatie
{
private:
	std::string titlu;
	Autor autor;
	int an;
	int id;
public:
	Carte();
	Carte(std::string titlu, Autor autor, int an, int id);
	~Carte() = default;
	std::string Descriere() const override;
	const int getId() const noexcept;
	const std::string getTitlu() const noexcept;
	const int getAn() const noexcept;
	const Autor getAutor() const noexcept;
	void setTitlu(const std::string& titlu);
	bool operator==(const Carte& other) const;

	friend std::ostream& operator<<(std::ostream& out, const Carte& carte);
};

