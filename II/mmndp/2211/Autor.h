#pragma once
#include <string>


class Autor {
public:
	Autor();
	explicit Autor(const std::string& nume);

	const std::string& getNume() const noexcept;

private:
	std::string nume;


};

