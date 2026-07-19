#include <iostream>

#include "driver/driver.hh"

int main(int argc, char* argv[])
{
    if (argc < 2)
    {
        std::cerr << "Please provide input file" << std::endl;
        return 1;
    }

    Driver driver;
    return driver.parse(argv[1]);
}
