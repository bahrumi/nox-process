#include <nox/process.hpp>
#include <iostream>

int main()
{
    nox::process::result result = nox::process::execute("gcc", {"--version"});

    std::cout << result.output_text << std::endl;
}