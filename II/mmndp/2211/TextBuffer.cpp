#include "TextBuffer.h"
#include <algorithm>

TextBuffer::TextBuffer(std::size_t size)
{
    this->capacitate = size;
    this->data = new char[size]{};
}

TextBuffer::~TextBuffer()
{
    delete[] this->data;
}

TextBuffer::TextBuffer(const TextBuffer& other)
{
    this->capacitate = other.capacitate;
    this->data = new char[other.capacitate];

    for (std::size_t i = 0; i < other.capacitate; ++i) {
		this->data[i] = other.data[i];
    }
}

TextBuffer& TextBuffer::operator=(const TextBuffer& other)
{
    if (this != &other) {
        delete[] this->data;
        this->capacitate = other.capacitate;
        this->data = new char[other.capacitate];
        std::copy(other.data, other.data + other.capacitate, this->data);
    }
    return* this;
}

TextBuffer::TextBuffer(TextBuffer &&other) noexcept
: capacitate(other.capacitate), data(other.data) {
    other.capacitate = 0;
    other.data = nullptr;
}

TextBuffer & TextBuffer::operator=(TextBuffer &&other) noexcept {
    if (this == &other) {
        return *this;
    }
    delete[] this->data;
    this->capacitate = other.capacitate;
    this->data = other.data;
    other.capacitate = 0;
    other.data = nullptr;
    return *this;
}

char* TextBuffer::getData() noexcept
{
    return data;
}

const char* TextBuffer::afiseazaData() const noexcept
{
    return data;
}

std::size_t TextBuffer::getCapacitate() const noexcept
{
    return this->capacitate;
}
