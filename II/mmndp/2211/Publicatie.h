#pragma once
#include <string>
class Publicatie {
public:
	virtual ~Publicatie() = default;
	virtual std::string Descriere() const = 0;
};