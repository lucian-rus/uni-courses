#include "Carte.h"
#include "Autor.h"
#include<iostream>
#include "EBook.h"
#include "Publicatie.h"
#include "TextBuffer.h"

int main() {
	/*Autor autor(" George");
	Carte c("CarteTest", autor, 1998, 1);
std::cout << "" << c;
EBook e(2, "CarteTest2 ", autor, 1983, 4);
std::cout<<c.Descriere();
std::cout<<e.Descriere();*/

// La 3 si 4
	// TextBuffer a{ 20 }; TextBuffer b = a;
	// std::cout << "Adresa a" << static_cast<const void*>(a.getData());
	// std::cout << "Adresa b" << static_cast<const void*>(b.getData());
	//
	// if (a.getData() != b.getData())
	// {
	// 	std::cout << "S-a realizat deep copy";
	// }
	//
	// TextBuffer c{ 8 }; c = a;
	// if (c.getData() != a.getData()) {
	// 	std::cout << "S-a realizat copy assignment";
	// }

	TextBuffer a{64};
	const void* adresaInitiala = a.getData();
	TextBuffer b{std::move(a)};
	std::cout << "Resursa mutata: " << std::boolalpha << (b.getData() == adresaInitiala) << std::endl;
	std::cout << "Resursa goala: " << std::boolalpha << (a.getData() == nullptr) << std::endl;

	return 0;
}