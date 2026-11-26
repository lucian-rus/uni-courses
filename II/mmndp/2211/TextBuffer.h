#pragma once
#include <cstddef>

class TextBuffer{
public:
	TextBuffer(std::size_t size);
	~TextBuffer();

	TextBuffer(const TextBuffer& other);
	TextBuffer& operator=(const TextBuffer& other);
	TextBuffer(TextBuffer&& other) noexcept;
	TextBuffer& operator=(TextBuffer&& other) noexcept;

	char* getData() noexcept;
	const char* afiseazaData() const noexcept;

	std::size_t getCapacitate() const noexcept;
private:
	char* data;
	std::size_t capacitate;
};

