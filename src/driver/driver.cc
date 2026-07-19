#include "driver.hh"

#include <cstdio>
#include <iostream>

int Driver::parse(const std::string& filename)
{
    FILE* file = fopen(filename.c_str(), "r");
    if (!file)
    {
        std::cerr << "Could not open file: " << filename << std::endl;
        return 1;
    }

    extern FILE* yyin;
    yyin = file;

    // Initialize location tracking
    location.initialize(&filename);

    // Instantiate Bison's generated parser class
    yy::parser parser(*this);

    int result = parser.parse();

    fclose(file);
    return result;
}
