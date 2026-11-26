#include "Autor.h"

Autor::Autor():nume("necunoscut")
{
}
Autor::Autor(const std::string& nume): nume(nume){

}

const std::string& Autor::getNume() const noexcept
{
	return this->nume;
}
